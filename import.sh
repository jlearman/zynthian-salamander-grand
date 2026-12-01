#!/bin/env bash

# Import audio (FLAC) files from Accurate Salamander Grand source

SRC=../../ASG-V6.2e/48khz24bit
DST=48khz16bit

cat $SRC/Accurate-SalamanderGrandPiano_flat.Recommended.sfz | sed 's:\.\.\\48khz24bit\\:48khz16bit/:' > new.sfz

rm -rf $DST
mkdir -p $DST
for F in $SRC/*.flac ; do
    BASE=`basename $F`
    echo + sox "$F" -b 16 "$DST/$BASE"
           sox "$F" -b 16 "$DST/$BASE"
done


