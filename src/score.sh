#!/bin/bash

while getopts o: flag
do
    case ${flag} in
        o) OUTPUT_DIR=${OPTARG};;
    esac
done

WMT_NEWSTEST=$DATASETS/orig/test-full/newstest2014-fren-ref.en.sgm
PFSMB=$DATASETS/PFSMB/tmp/dev.en
MODEL=transformer_$WMT
DATA_BIN=$DATASETS/data-bin
CHECKPOINTS=$MODELS/checkpoints

cd $FAIRSEQ

#fairseq-score --sys $OUTPUT_DIR/gen.detok.out.sys \
#    --ref $OUTPUT_DIR/gen.detok.out.ref | tee -a $OUTPUT_DIR/score.txt

sacrebleu $PFSMB -i $OUTPUT_DIR/gen.detok.out.sys | tee -a $OUTPUT_DIR/score.txt
