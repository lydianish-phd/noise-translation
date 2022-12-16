#!/bin/bash

while getopts o: flag
do
    case ${flag} in
        o) OUTPUT_DIR=${OPTARG};;
    esac
done

WMT=wmt14_fr_en
DATA=PFSMB
MODEL=transformer_$WMT
DATA_BIN=$DATASETS/data-bin
CHECKPOINTS=$MODELS/checkpoints

cd $FAIRSEQ

# For tokenized output

#fairseq-generate $DATA_BIN/$WMT \
fairseq-generate $DATA_BIN/$DATA/dev \
    --path $CHECKPOINTS/$MODEL/checkpoint_best.pt \
    --batch-size 128 --beam 5 --remove-bpe | tee $OUTPUT_DIR/gen.tok.out


# For detokenized output
#fairseq-generate $DATA_BIN/$DATA/dev \
#    --path $CHECKPOINTS/$MODEL/checkpoint_best.pt \
#   --batch-size 128 --beam 5 --remove-bpe \
#    --tokenizer moses --source-lang fr --target-lang en | tee $OUTPUT_DIR/gen.detok.out
