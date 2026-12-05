#!/bin/env bash

# Import audio (FLAC) files from Accurate Salamander Grand source

SRC=../../ASG-V6.3
DST=48khz16bit

cp $SRC/README.txt README.cyamauch.txt
cat $SRC/sfz_live/Accurate-SalamanderGrandPiano_flat.Recommended.sfz | sed 's:\.\.\\48khz24bit\\:$SAMPLES/:' > new.sfz

rm -rf $DST
mkdir -p $DST
for F in $SRC/48khz24bit/*.flac ; do
    BASE=`basename $F`
    echo + sox "$F" -b 16 "$DST/$BASE"
           sox "$F" -b 16 "$DST/$BASE"
done
git add -A $DST
