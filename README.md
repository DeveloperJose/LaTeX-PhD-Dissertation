# Physics-Guided Strategies for Enhancing Neural Networks Trained With Limited Data

> A Ph.D. Dissertation at The University of Texas at El Paso

[![Ph.D.](https://img.shields.io/badge/Ph.D.-UTEP-blue)](https://www.utep.edu/cs/)
[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat&logo=latex)](https://www.latex-project.org/)
[![PyTorch-Physics-LSTM](https://img.shields.io/badge/PyTorch-Physics--LSTM-EE4B2B?style=flat&logo=github)](https://github.com/DeveloperJose/Python-Physics-LSTM)
[![PyTorch-Glacier-Segmentation](https://img.shields.io/badge/PyTorch-Glacier--Segmentation-EE4B2B?style=flat&logo=github)](https://github.com/DeveloperJose/Python-Glacier-Mapping-by-Segmentation)
[![PyTorch-Lightning](https://img.shields.io/badge/PyTorch--Lightning-792EE5?style=flat&logo=python)](https://www.pytorchlightning.ai/)
[![MLflow](https://img.shields.io/badge/MLflow-0194E2?style=flat&logo=mlflow)](https://mlflow.org/)

This repository contains both my **dissertation proposal** and **final Ph.D. dissertation** exploring how to integrate physical laws into deep neural networks to improve performance when training data is limited.

## Abstract

Deep neural networks excel at a wide range of processing tasks across various disciplines. However, the quantity and quality of data significantly impact network performance. In specialized domains, high-quality datasets are often difficult to gather, interpret, and curate for effective learning. Few-shot learning techniques, including transfer learning, data augmentation, and meta-learning, have emerged to address these constraints.

We propose three **physics-guided strategies** for enhancing neural networks trained with limited data: (1) combining existing models like LSTMs with Physics-Informed Neural Networks through two-branch architectures that merge their outputs, (2) deriving custom physics-informed data augmentation algorithms to expand limited datasets, and (3) adding physics-informed terms to the loss functions of existing models like U-Nets. These strategies are applied to two challenging problems: Fluid Flow Velocity Prediction in mechanical engineering and Glacier Segmentation in geology.

For fluid flow prediction, we developed a novel **Physics-Informed LSTM** architecture that achieved **73.8%** improvement in U-velocity and **85.3%** improvement in V-velocity prediction compared to LSTM-only approaches. For glacier segmentation, our **physics-informed data augmentation** improved clean-ice IoU from 68.17 to 71.22 (a **4.5%** gain) and debris-covered ice IoU from 35.94 to 45.92 (a **27.8%** gain) over the baseline. We also developed a **physics-informed velocity loss** that fuses glacier velocity fields to promote physically consistent segmentations. The combination of all our glacier segmentation strategies achieved a state-of-the-art Debris-Covered Ice IoU of **46.07%**, representing a **28.2%** relative improvement over prior benchmarks. To enable our velocity physics experiments and open the door for future higher-resolution studies, we also built a production-ready, generalizable glacier-velocity dataset creation pipeline that fuses ITS\_LIVE dynamics with Landsat/ICIMOD data.

This research demonstrates that integrating domain knowledge of physics into neural networks provides a viable pathway for improving performance on data-limited problems where well-understood physical laws with mathematical representations can guide the learning process.

## Key Results

| Application | Metric | Improvement |
|------------|--------|-------------|
| Fluid Flow (U-Velocity) | RMSE | **+73.8%** |
| Fluid Flow (V-Velocity) | RMSE | **+85.3%** |
| Clean-Ice Segmentation | IoU | 71.22 (+4.5%) |
| Debris-Covered Ice Segmentation | IoU | **46.07%** (+28.2% relative) |

## Repository Structure

```
.
├── dissertation/                    # Final Ph.D. Dissertation
│   ├── 00_main.tex                 # Main document
│   ├── 00_abstract.tex             # Abstract
│   ├── 01_intro.tex                # Introduction & Background
│   ├── 02_fluid_flow_prediction.tex # Chapter 2: Physics-Informed LSTM
│   ├── 03_physics_informed_data_augmentation.tex  # Chapter 3
│   ├── 04_physics_informed_glacier_segmentation.tex # Chapter 4
│   ├── 05_conclusion.tex           # Conclusions & Future Work
│   ├── figures/                    # All figures
│   ├── library.bib                 # Bibliography
│   ├── compile.sh                  # Build script
│   └── utepcsthesis.sty            # UTEP thesis template
│
└── proposal/                       # Dissertation Proposal
    ├── chapter1_intro.tex
    ├── chapter3_fluid_flow_prediction.tex
    ├── chapter4_physics_informed_data_augmentation.tex
    └── ...
```

## Featured Figures

### Physics-Informed LSTM Architecture (Chapter 2)

![Physics-Informed LSTM](dissertation/figures/physics_lstm_architecture.png)

*Two-branch hybrid architecture combining LSTM for sequential data with PINN branch enforcing Navier-Stokes equations*

### Glacier Segmentation Results (Chapter 3-4)

![Glacier Segmentation](dissertation/figures/ci_good.png)

*Physics-informed segmentation results showing clean ice*

### Physics-Informed Data Augmentation (Chapter 3)

![Data Augmentation](dissertation/figures/data_augmentation_example.png)

*Flow accumulation derived from DEM as additional input channel*

## Building the Dissertation

```bash
cd dissertation
./compile.sh
```

## Author

**Jose Guadalupe Perez Zamora**  
Ph.D. in Computer Science  
The University of Texas at El Paso  
December 2025

### Committee

- **Olac Fuentes**, Chair, Ph.D.
- **Vinod Kumar**, Ph.D.
- **Aritran Piplai**, Ph.D.
