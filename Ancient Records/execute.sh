mkdir -p out
set -- src/*
name=${1##*/}
gzip -c "$1" > "out/${name%.*}.gz"