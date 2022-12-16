#!/bin/bash

MODEL=wmt14.en-fr.joined-dict.transformer
MODEL_DIR=$FAIRSEQ/$MODEL
INPUT_FILE=$DATASETS/test_input_en.txt

cd $FAIRSEQ

if [ ! -d $MODEL_DIR ] 
then
    echo "Downloading $MODEL model..."
    curl https://dl.fbaipublicfiles.com/fairseq/models/$MODEL.tar.bz2 | tar xvjf -
fi

fairseq-interactive $MODEL_DIR \
    --path $MODEL_DIR/model.pt \
    --beam 5 --source-lang fr --target-lang en \
    --tokenizer moses --bpe subword_nmt \
    --bpe-codes $MODEL_DIR/bpecodes \
    --input $INPUT_FILE

