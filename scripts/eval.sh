#!/bin/bash

GPU=$1

APC_MODEL=$2
MODEL=$3

DATASET=$4
SONN_TYPE=$5

EVAL_ATTACK=$6

NCLN=0.3
NADV=0.3

DIST_FUNC=cham
FEAT_LOSS_WEIGHT=5.
DIST_LOSS_WEIGHT=5.

if [ ${APC_MODEL} != 'pointnet' ] && [ ${DATASET} = 'mn40' ]
then
  LR=1e-5
else
  LR=1e-4
fi

if [ ${DATASET} = 'mn40' ]
then
  CUDA_VISIBLE_DEVICES=${GPU} python eval.py \
    --apc_model ${APC_MODEL} --model ${MODEL} \
    --dataset ${DATASET} \
    --ncln ${NCLN} --nadv ${NADV} \
    --dist_func ${DIST_FUNC} --feat_loss_weight ${FEAT_LOSS_WEIGHT} --dist_loss_weight ${DIST_LOSS_WEIGHT} \
    --lr ${LR} \
    --sor \
    --attack_type knn hit drop \
    --attack_type_eval ${EVAL_ATTACK}
else
    CUDA_VISIBLE_DEVICES=${GPU} python eval.py \
    --apc_model ${APC_MODEL} --model ${MODEL} \
    --dataset ${DATASET} --sonn_type ${SONN_TYPE} \
    --ncln ${NCLN} --nadv ${NADV} \
    --dist_func ${DIST_FUNC} --feat_loss_weight ${FEAT_LOSS_WEIGHT} --dist_loss_weight ${DIST_LOSS_WEIGHT} \
    --lr ${LR} \
    --sor \
    --attack_type perturb pgd drop \
    --attack_type_eval ${EVAL_ATTACK}
fi
