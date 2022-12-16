#!/bin/bash

DATA=wmt14_fr_en
MODEL=transformer_$DATA
TEXT=$DATASETS/$DATA
DATA_BIN=$DATASETS/data-bin
CHECKPOINTS=$MODELS/checkpoints
TENSORBOARD=$MODELS/tensorboard

cd $FAIRSEQ

mkdir -p $CHECKPOINTS/$MODEL

CUDA_VISIBLE_DEVICES=0 fairseq-train \
    $DATA_BIN/$DATA \
    --arch transformer --share-decoder-input-output-embed \
    --optimizer adam --adam-betas '(0.9, 0.98)' --clip-norm 0.0 \
    --lr 5e-4 --lr-scheduler inverse_sqrt --warmup-updates 4000 \
    --dropout 0.3 --weight-decay 0.0001 \
    --criterion label_smoothed_cross_entropy --label-smoothing 0.1 \
    --max-tokens 4096 \
    --eval-bleu \
    --eval-bleu-args '{"beam": 5, "max_len_a": 1.2, "max_len_b": 10}' \
    --eval-bleu-detok moses \
    --eval-bleu-remove-bpe \
    --best-checkpoint-metric bleu --maximize-best-checkpoint-metric \
    --tensorboard-logdir $TENSORBOARD/$MODEL --log-interval 10000 \
    --save-interval-updates 75000 --patience 5 \
    --save-dir $CHECKPOINTS/$MODEL


mkdir -p $HOME/models/$MODEL
cp $CHECKPOINTS/$MODEL/checkpoint_best.pt $HOME/models/$MODEL/
