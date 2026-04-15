# APC: Transferable and Efficient Adversarial Point Counterattack for Robust 3D Point Cloud Recognition
<p align="center">
<img src="figs/framework.jpg" alt= "" width="" height="250">
</p>

This repository provides the official implementation of  
"APC: Transferable and Efficient Adversarial Point Counterattack for Robust 3D Point Cloud Recognition"
> [Geunyoung Jung](https://gyjung975.github.io/), Soohong Kim, Inseok Kong, and Jiyoung Jung  
> CVPR 2026 Findings

## Abstract
> The advent of deep neural networks has led to remarkable progress in 3D point cloud recognition, but they remain vulnerable to adversarial attacks. Although various defense methods have been studied, they suffer from a trade-off between robustness and transferability. We propose Adversarial Point Counterattack (APC) to achieve both simultaneously. APC is a lightweight input-level purification module that generates instance-specific counter-perturbations for each point, effectively neutralizing attacks. Leveraging clean–adversarial pairs, APC enforces geometric consistency in data space and semantic consistency in feature space. To improve generalizability across diverse attacks, we adopt a hybrid training strategy using adversarial point clouds from multiple attack types. Since APC operates purely on input point clouds, it directly transfers to unseen models and defends against attacks targeting them without retraining. At inference, a single APC forward pass provides purified point clouds with negligible time and parameter overhead. Extensive experiments on two 3D recognition benchmarks demonstrate that the APC achieves state-of-the-art defense performance. Furthermore, cross-model evaluations validate its superior transferability.

## Setup
```shell
git clone https://github.com/gyjung975/APC.git
cd APC

conda create -n apc python=3.8.16
conda activate apc

conda install pytorch==1.12.1 torchvision==0.13.1 torchaudio==0.12.1 cudatoolkit=11.3 -c pytorch
pip install Cython==0.29.21 tqdm==4.47.0 tensorboardX ipdb open3d seaborn wandb h5py torch-scatter trimesh

pip install --upgrade https://github.com/unlimblue/KNN_CUDA/releases/download/0.2/KNN_CUDA-0.2-py3-none-any.whl
pip install "git+https://github.com/facebookresearch/pytorch3d.git"
```

## Dataset
* Download datasets under `data/`.
```shell
data
 |── modelnet40_normal_resampled
 |── ScanObjectNN
```

## Train victim models
```shell
# ModelNet40
python train.py --model pointnet --dataset mn40

# ScanObjectNN
python train.py --model pointnet --dataset sonn --sonn_type obj_only
```
* `--model`: `pointnet`, `pointnet2`, `dgcnn`
* `--sonn_type`: `obj_only`, `obj_bg`, `hardest`


## Generate adversarial point clouds
```shell
python attack_scripts/knn.py --model pointnet --dataset mn40 --split test
```
* For ScanObjectNN, use `--dataset sonn --sonn_type obj_only`. 
* `knn`, `hit`, `SIA`, and `GAO` support ModelNet40 only.
* `--split test` is required for every attack to be evaluated. The attacks used to train APC additionally require `--split train`:

| Dataset | Attacks for training APC |
|:---|:---|
| ModelNet40 | `knn`, `hit`, `drop` |
| ScanObjectNN | `perturb`, `pgd`, `drop` |

## Train APC
```shell
# bash scripts/main.sh {GPU} {MODEL} {DATASET} {SONN_TYPE}
bash scripts/main.sh 0 pointnet mn40
```
* WandB logging is enabled by default. Remove `--wandb` in `scripts/main.sh` to disable it.


## Evaluate APC
```shell
# bash scripts/eval.sh {GPU} {APC_MODEL} {MODEL} {DATASET} {SONN_TYPE} {EVAL_ATTACK}
bash scripts/eval.sh 0 pointnet pointnet mn40 "" pgd
```
* `APC_MODEL`: victim model used to train APC
* `MODEL`: victim model to defend
* `SONN_TYPE`: used for ScanObjectNN only. Set to `""` for ModelNet40.
* `EVAL_ATTACK`: attack to defend against. Use `all` to evaluate on all attacks.

For cross-model evaluation, set `MODEL` to a model different from `APC_MODEL`. No retraining is required.
```shell
bash scripts/eval.sh 0 pointnet dgcnn mn40 "" pgd
```

## Citation
```bibtex
@InProceedings{Jung_2026_CVPR,
    author    = {Jung, Geunyoung and Kim, Soohong and Kong, Inseok and Jung, Jiyoung},
    title     = {APC: Transferable and Efficient Adversarial Point Counterattack for Robust 3D Point Cloud Recognition},
    booktitle = {Proceedings of the IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) Findings},
    month     = {June},
    year      = {2026},
    pages     = {789-798}
}
```

## Acknowledgements
Our codes are built upon [Benchmark](https://github.com/qiufan319/benchmark_pc_attack). Thanks for their efforts.
