#!/bin/bash

WMT=wmt14_fr_en
DATA=PFSMB
TEXT=$DATASETS/$DATA
DATA_BIN=$DATASETS/data-bin

cd $FAIRSEQ

# Preprocessing WMT'14 train, validation and test data

#fairseq-preprocess --source-lang fr --target-lang en \
#    --trainpref $TEXT/train --validpref $TEXT/valid --testpref $TEXT/test \
#    --destdir  $DATA_BIN/$DATA

# Preprocessing PSFSMB's Cr#pbank test (`dev`) and blind test (`test`) sets

fairseq-preprocess --source-lang fr --target-lang en \
    --testpref $TEXT/dev \
    --srcdict $DATA_BIN/$WMT/dict.fr.txt --tgtdict $DATA_BIN/wmt14_fr_en/dict.en.txt\
    --destdir  $DATA_BIN/$DATA/dev

fairseq-preprocess --source-lang fr --target-lang en \
    --testpref $TEXT/test \
    --srcdict $DATA_BIN/$WMT/dict.fr.txt --tgtdict $DATA_BIN/wmt14_fr_en/dict.en.txt\
    --destdir  $DATA_BIN/$DATA/test

# Preprocessing a subset of the validation data

#head -3003 $DATASETS/$WMT/valid.en > $DATASETS/$WMT/short-valid.en
#head -3003 $DATASETS/$WMT/valid.fr > $DATASETS/$WMT/short-valid.fr

#fairseq-preprocess --source-lang fr --target-lang en \
#    --testpref $DATASETS/$WMT/short-valid \
#    --srcdict $DATA_BIN/$WMT/dict.fr.txt --tgtdict $DATA_BIN/wmt14_fr_en/dict.en.txt\
#    --destdir  $DATA_BIN/$WMT/short_valid
