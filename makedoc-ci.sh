#!/bin/sh
# Build the Elmer manuals (LaTeX -> PDF) and package them.
#
# Works from any directory, locally or in a CI job (e.g. GitHub Actions):
#   sh makedoc-ci.sh                       build all manuals, output in ./doc
#   sh makedoc-ci.sh -o out elmersolver    build only the listed manuals into ./out
#   sh makedoc-ci.sh -c pdf,docs-tgz       choose what to create (comma list, default: all)
#                                            pdf        the PDFs, loose in the output directory
#                                            docs-tgz   ElmerDocumentation.tar.gz (all PDFs)
#                                            docs-zip   ElmerDocumentation.zip   (needs zip)
#                                            files-tgz  tutorials-*-files.tar.gz (example files)
#                                            files-zip  tutorials-*-files.zip    (needs zip)
#   sh makedoc-ci.sh -n                    same as -c pdf
#   sh makedoc-ci.sh -l                    list the available manuals
#
# May be run with sh, ./ or "source" (it runs in a subshell, so your shell is
# left untouched). Exit status is
# non-zero if any manual fails to build, and a summary is printed at the end.
# Requires: pdflatex, bibtex, makeindex (e.g. texlive-latex-extra,
# texlive-science, texlive-fonts-recommended), plus tar/gzip/zip for packaging.

SCRIPT=${BASH_SOURCE:-$0}   # $0 would be the shell itself when sourced
ALL_MODULES="latex-elmergui latex-tutorials-CL latex-tutorials-GUI latex-elmer-getstart latex-tex-start latex-tex-template elmergrid matc elmersolver overview"

main() {
OPTIND=1
SRC=$(cd "$(dirname "$SCRIPT")" && pwd) || exit 1
OUT=$SRC/doc
CREATE=pdf,docs-tgz,docs-zip,files-tgz,files-zip

usage() { sed -n '2,21p' "$SCRIPT" | sed 's/^# \{0,1\}//'; }

while getopts "o:c:nlh" opt; do
  case $opt in
    o) mkdir -p "$OPTARG" && OUT=$(cd "$OPTARG" && pwd) ;;
    c) CREATE=$OPTARG ;;
    n) CREATE=pdf ;;
    l) echo $ALL_MODULES | tr ' ' '\n'; exit 0 ;;
    h) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
MODULES=${*:-$ALL_MODULES}
want() { case ",$CREATE," in *",$1,"*) return 0 ;; esac; return 1; }
for c in $(echo "$CREATE" | tr ',' ' '); do
  case $c in pdf|docs-tgz|docs-zip|files-tgz|files-zip) ;; *) echo "unknown -c item: $c (see -h)" >&2; exit 2 ;; esac
done

# GitHub Actions log grouping; harmless plain text elsewhere
group()    { [ -n "$GITHUB_ACTIONS" ] && echo "::group::$1" || echo "=== $1"; }
endgroup() { [ -n "$GITHUB_ACTIONS" ] && echo "::endgroup::"; }
annot()    { [ -n "$GITHUB_ACTIONS" ] && echo "::$1::$2" || echo "$1: $2"; }

for tool in pdflatex bibtex makeindex; do
  command -v $tool >/dev/null 2>&1 || { annot error "$tool not found; install LaTeX (see header of makedoc-ci.sh)"; exit 127; }
done

cd "$SRC" || exit 1
STAGE=$(mktemp -d) || exit 1          # fresh per run: only PDFs built now get published
trap 'rm -rf "$STAGE"' EXIT
PDFDIR=$STAGE/ElmerDocumentation
mkdir -p "$PDFDIR" "$OUT"
FAILED=""

for m in $MODULES; do
  if [ ! -d "$SRC/$m" ]; then
    annot error "unknown manual directory: $m"; FAILED="$FAILED $m"; continue
  fi
  # The solver manual shares the bibliography through a symlink; a dangling
  # link makes bibtex fail with "couldn't open database file".
  for b in "$SRC/$m"/*.bib; do
    [ -e "$b" ] || [ ! -L "$b" ] || { annot error "$m: dangling bibliography link $(basename "$b") -> $(readlink "$b")"; FAILED="$FAILED $m"; continue 2; }
  done

  group "build $m"
  # stdin from /dev/null makes (pdf)latex stop at the first error instead of prompting.
  # The per-manual Makefiles are used as is; 'install' moves the PDF to $SRC.
  if ( cd "$SRC/$m" && make manual </dev/null && make install ); then
    echo "built $m"
  else
    annot error "building $m failed (see log above and $m/*.log)"
    FAILED="$FAILED $m"
  fi
  ( cd "$SRC/$m" && make clean >/dev/null 2>&1 )
  endgroup
done

# Collect PDFs; the Makefiles leave them in $SRC (a stale ./ElmerDocumentation from older runs is ignored)
set -- "$SRC"/*.pdf
[ -e "$1" ] && /bin/mv -f "$SRC"/*.pdf "$PDFDIR"/
want pdf && cp -f "$PDFDIR"/*.pdf "$OUT"/ 2>/dev/null

group "package"
for f in CL GUI; do
  [ -d "tutorials-$f-files" ] || continue
  want files-tgz && { tar cf - "tutorials-$f-files" | gzip > "$OUT/tutorials-$f-files.tar.gz" || FAILED="$FAILED files-tgz-$f"; }
  want files-zip && { zip -qr "$OUT/tutorials-$f-files.zip" "tutorials-$f-files" || FAILED="$FAILED files-zip-$f"; }
done
want docs-tgz && { tar cf - -C "$STAGE" ElmerDocumentation | gzip > "$OUT/ElmerDocumentation.tar.gz" || FAILED="$FAILED docs-tgz"; }
want docs-zip && { ( cd "$STAGE" && zip -qr "$OUT/ElmerDocumentation.zip" ElmerDocumentation ) || FAILED="$FAILED docs-zip"; }
endgroup

echo "PDFs in $OUT:"; ls -1 "$OUT"/*.pdf 2>/dev/null
if [ -n "$FAILED" ]; then
  annot error "failed:$FAILED"
  exit 1
fi
echo "All requested manuals built."
}

(main "$@")
rc=$?
# "return" works when sourced; when executed it fails and "exit" is used
return $rc 2>/dev/null || exit $rc
