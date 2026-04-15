#!/bin/bash

GPU=$1

MODEL=$2
DATASET=$3
SONN_TYPE=$4

NCLN=0.3
NADV=0.3

DIST_FUNC=cham

LR=1e-4
FEAT_LOSS_WEIGHT=5
DIST_LOSS_WEIGHT=5


if [ ${MODEL} = 'pointnet' ]
then
    BATCH_SIZE=256
else
    BATCH_SIZE=128
    if [ ${DATASET} = 'mn40' ]
    then
        LR=1e-5
    fi
fi

if [ ${DATASET} = 'mn40' ]
then
  CUDA_VISIBLE_DEVICES=${GPU} python main.py \
    --batch_size ${BATCH_SIZE} \
    --model ${MODEL} \
    --dataset ${DATASET} \
    --attack_type knn hit drop \
    --epochs 200 \
    --lr ${LR} \
    --ncln ${NCLN} --nadv ${NADV} \
    --dist_func ${DIST_FUNC} \
    --feat_loss_weight ${FEAT_LOSS_WEIGHT} --dist_loss_weight ${DIST_LOSS_WEIGHT} \
    --wandb
else
  CUDA_VISIBLE_DEVICES=${GPU} python main.py \
    --batch_size ${BATCH_SIZE} \
    --model ${MODEL} \
    --dataset ${DATASET} --sonn_type ${SONN_TYPE} \
    --attack_type perturb pgd drop \
    --epochs 100 \
    --lr ${LR} \
    --ncln ${NCLN} --nadv ${NADV} \
    --dist_func ${DIST_FUNC} \
    --feat_loss_weight ${FEAT_LOSS_WEIGHT} --dist_loss_weight ${DIST_LOSS_WEIGHT} \
    --wandb
fi
