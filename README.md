# Physics-Guided Strategies for Enhancing Neural Networks With Limited Data

> A Ph.D. Dissertation at The University of Texas at El Paso

**Author:** Jose Guadalupe Perez Zamora  
**Degree:** Ph.D. in Computer Science  
**Institution:** The University of Texas at El Paso  
**Completion:** December 2025

**Committee:**
- Olac Fuentes, Chair, Ph.D.
- Vinod Kumar, Ph.D.
- Aritran Piplai, Ph.D.

---

[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat&logo=latex)](https://www.latex-project.org/)
[![Ph.D.](https://img.shields.io/badge/Ph.D.-UTEP-blue)](https://www.utep.edu/cs/)
[![PyTorch-Physics-LSTM](https://img.shields.io/badge/PyTorch-Physics--LSTM-EE4B2B?style=flat&logo=github)](https://github.com/DeveloperJose/Python-Physics-LSTM)
[![PyTorch-Glacier-Segmentation](https://img.shields.io/badge/PyTorch-Glacier--Segmentation-EE4B2B?style=flat&logo=github)](https://github.com/DeveloperJose/Python-Glacier-Mapping-by-Segmentation)

This repository contains both my **dissertation proposal** and **final Ph.D. dissertation** exploring how to integrate physical laws into deep neural networks to improve performance when training data is limited.

## Abstract

Deep neural networks excel at a wide range of processing tasks across various disciplines. However, the quantity and quality of data significantly impact network performance. In specialized domains, high-quality datasets are often difficult to gather, interpret, and curate for effective learning. Few-shot learning techniques, including transfer learning, data augmentation, and meta-learning, have emerged to address these constraints.

We propose three **physics-guided strategies** for enhancing neural networks trained with limited data: (1) combining existing models like LSTMs with Physics-Informed Neural Networks through two-branch architectures that merge their outputs, (2) deriving custom physics-informed data augmentation algorithms to expand limited datasets, and (3) adding physics-informed terms to the loss functions of existing models like U-Nets. These strategies are applied to two challenging problems: Fluid Flow Velocity Prediction in mechanical engineering and Glacier Segmentation in geology.

For fluid flow prediction, we developed a novel **Physics-Informed LSTM** architecture that achieved **73.8%** improvement in U-velocity and **85.3%** improvement in V-velocity prediction compared to LSTM-only approaches. For glacier segmentation, our **physics-informed data augmentation** improved clean-ice IoU from 68.17 to 71.22 (a **4.5%** gain) and debris-covered ice IoU from 35.94 to 45.92 (a **27.8%** gain) over the baseline. We also developed a **physics-informed velocity loss** that fuses glacier velocity fields to promote physically consistent segmentations. The combination of all our glacier segmentation strategies achieved a state-of-the-art Debris-Covered Ice IoU of **46.07%**, representing a **28.2%** relative improvement over prior benchmarks. To enable our velocity physics experiments and open the door for future higher-resolution studies, we also built a production-ready, generalizable glacier-velocity dataset creation pipeline that fuses ITS\_LIVE dynamics with Landsat/ICIMOD data.

This research demonstrates that integrating domain knowledge of physics into neural networks provides a viable pathway for improving performance on data-limited problems where well-understood physical laws with mathematical representations can guide the learning process.

## Key Results

| Application | Metric | Improvement over SOTA |
|------------|--------|----------------------|
| Clean-Ice Segmentation | IoU | 71.22 (+4.5%) |
| Debris-Covered Ice Segmentation | IoU | **46.07%** (+28.2%) |

## Repository Structure

```
.
├── dissertation/                           # Final Ph.D. Dissertation
│   ├── 00_main.tex                        # Main document
│   ├── 00_abstract.tex                    # Abstract
│   ├── 01_intro.tex                       # Introduction & Background
│   ├── 02_fluid_flow_prediction.tex       # Chapter 2: Physics-Informed LSTM
│   ├── 03_physics_informed_data_augmentation.tex  # Chapter 3
│   ├── 04_physics_informed_glacier_segmentation.tex  # Chapter 4
│   ├── 05_conclusion.tex                  # Conclusions & Future Work
│   ├── figures/                           # All figures
│   ├── library.bib                        # Bibliography
│   ├── compile.sh                         # Build script
│   └── utepcsthesis.sty                   # UTEP thesis template
│
└── proposal/                              # Dissertation Proposal
    ├── chapter1_intro.tex
    ├── chapter3_fluid_flow_prediction.tex
    ├── chapter4_physics_informed_data_augmentation.tex
    └── ...
```

## Featured Figures

### Physics-Informed LSTM Architecture (Chapter 2)

![Physics-Informed LSTM](dissertation/figures/physics_lstm_architecture.png)

*Two-branch hybrid architecture combining LSTM for sequential data with PINN branch enforcing Navier-Stokes equations*

### Figure 3.10: Topographic Flow Accumulation

![Flow Accumulation](dissertation/figures/image125_triptych_physics_flow_accumulation.png)

*Another example of the topographic flow accumulation result*

### Figure 3.17: Clean Ice Physics Loss

![Clean Ice Loss](dissertation/figures/ci_phys_loss_epoch.png)

*Loss plot for the best Clean Ice Physics model*

### Figure 3.18: Debris Ice Physics Loss

![Debris Ice Loss](dissertation/figures/dci_phys_loss_epoch.png)

*Loss plot for the best Debris Ice Physics model*

### Figure 3.19: Clean Ice Predictions

![Clean Ice Predictions](dissertation/figures/ci_good.png)

*Examples of good and medium quality predictions for Clean Ice (CI)*

### Figure 3.20: Debris-Covered Ice Predictions

![Debris Ice Predictions](dissertation/figures/dci_good.png)

*Examples of good and medium quality predictions for Debris-Covered Ice (DCI)*

### Figure 4.2: Velocity Magnitude

![Velocity Magnitude](dissertation/figures/rgb_velocity_magnitude_triptych.png)

*Example of the Velocity Magnitude (overall flow speed) of a satellite image. From left to right, the RGB satellite image, the velocity magnitude data, and the data overlaid on top of the satellite image*

### Table 4.2: Performance Comparison

| Model | Clean Ice IoU | Debris-Covered Ice IoU |
|-------|---------------|------------------------|
| Baseline U-Net | 68.17 | 35.94 |
| + Data Augmentation | 71.22 | 45.92 |
| + Velocity Physics | **71.22** | **46.07** |

*Comparative performance including velocity physics integration. All values are in percentages (%)*

## Building the Dissertation

```bash
cd dissertation
./compile.sh
```
