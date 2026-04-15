import os
import sys

BEST_WEIGHTS = {
    # trained on standard mn40 dataset
    'mn40': {
        1024: {
            'pointnet': 'pretrain/mn40/pointnet/best.pth',
            'pointnet2': 'pretrain/mn40/pointnet2/best.pth',
            'dgcnn': 'pretrain/mn40/dgcnn/best.pth',
        },

    },
    # trained on standard sonn dataset
    'sonn': {
        1024: {
            'pointnet': 'pretrain/sonn/pointnet/best.pth',
            'pointnet2': 'pretrain/sonn/pointnet2/best.pth',
            'dgcnn': 'pretrain/sonn/dgcnn/best.pth',
        },

    },
}
