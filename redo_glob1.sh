set -e
cd keydoc
dir="dataglob"
if [ ! -d "$dir" ]
 then
  mkdir $dir
fi
glob1="$dir/keydoc_glob1.txt"
dictlist='../dictlist.txt'
echo "redo_glob1: Construct $glob1"
python3 keydoc_glob1.py "$dictlist" "$glob1"
if [ ! -s "$glob1" ]
 then
  echo "redo_glob1: no keys found in $glob1" >&2
  exit 1
fi
# 05-01-2021.  Create sqlite file with Python3
sqlite="keydoc_glob1.sqlite"
echo "redo_glob1: construct $sqlite"
# Keep the current index available until the replacement is complete.
tmpdir=$(mktemp -d "./$sqlite.XXXXXX")
trap 'rm -f "$tmpdir/$sqlite" "$tmpdir/$sqlite-journal"; rmdir "$tmpdir"' 0
python3 make_glob1_sqlite.py "$glob1" "$tmpdir/$sqlite"
chmod 0755 "$tmpdir/$sqlite"
mv "$tmpdir/$sqlite" "$sqlite"
# done!
#cp keydoc_glob1.sql $dir/
#cd $dir  # descend so keydoc.sql works
#if [ -f $sqlite ]
# then
#  rm $sqlite
# fi

#sqlite3 $sqlite < keydoc_glob1.sql
#echo "finished remaking $sqlite"
#chmod 0755 $sqlite
#mv $sqlite ../
