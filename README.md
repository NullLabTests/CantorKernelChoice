# CantorKernelChoice

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Python 3.9+](https://img.shields.io/badge/python-3.9+-blue.svg)](https://www.python.org/)
[![RL - Stable Baselines3](https://img.shields.io/badge/RL-Stable%20Baselines3-green)](https://stable-baselines3.readthedocs.io/)

Reinforcement Learning simulator bridging
**Georg Cantor's set theory** (diagonalization, infinities, Axiom of Choice)
with **Linux kernel** dynamic group ID set allocation (`groups_alloc`).

## Features
- Custom Gymnasium environment
- PPO training (vectorized)
- Cantor's diagonalization demo
- Matplotlib visualizations

## Installation
```bash
git clone https://github.com/NullLabTests/CantorKernelChoice.git
cd CantorKernelChoice
pip install -r requirements.txt
```

## Usage
```bash
python main.py --train
python main.py --simulate
```

## Visuals
![Cantor Diagonal](https://upload.wikimedia.org/wikipedia/commons/thumb/6/69/Aplicaci%C3%B3n_2_inyectiva_sobreyectiva02.svg/250px-Aplicaci%C3%B3n_2_inyectiva_sobreyectiva02.svg.png)
![Axiom of Choice](https://upload.wikimedia.org/wikipedia/commons/c/cd/Axiome_du_choix.png)
![Kernel Buddy](https://syst3mfailure.io/linux-page-allocator/assets/images/buddy.png)
