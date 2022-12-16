#!/bin/bash

while getopts o: flag
do
    case ${flag} in
        o) OUTPUT_DIR=${OPTARG};;
    esac
done

TGT_LANG=en
DETOKENIZER=$DATASETS/mosesdecoder/scripts/tokenizer/detokenizer.perl

# When the output is already detokenized

#grep ^D $OUTPUT_DIR/gen.detok.out | cut -f3- > $OUTPUT_DIR/gen.detok.out.sys
#grep ^T $OUTPUT_DIR/gen.detok.out | cut -f2- > $OUTPUT_DIR/gen.detok.out.ref

# When the output is tokenized

# For Fairseq score

#grep ^H $OUTPUT_DIR/gen.tok.out | sort | cut -f3- > $OUTPUT_DIR/gen.tok.out.sys
#grep ^T $OUTPUT_DIR/gen.tok.out | cut -f2- > $OUTPUT_DIR/gen.tok.out.ref

#perl $DETOKENIZER -threads 8 -a -l $TGT_LANG < $OUTPUT_DIR/gen.tok.out.sys > $OUTPUT_DIR/gen.detok.out.sys
#perl $DETOKENIZER -threads 8 -a -l $TGT_LANG < $OUTPUT_DIR/gen.tok.out.ref > $OUTPUT_DIR/gen.detok.out.ref

# For sacrebleu

grep ^H $OUTPUT_DIR/gen.tok.out | sed "s/H-//" | sort -n | cut -f3- | tee $OUTPUT_DIR/gen.tok.out.sys
perl $DETOKENIZER -threads 8 -a -l $TGT_LANG < $OUTPUT_DIR/gen.tok.out.sys > $OUTPUT_DIR/gen.detok.out.sys
