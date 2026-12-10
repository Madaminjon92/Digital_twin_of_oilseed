# Control-oriented heat and mass transfer model of a multi-stage oilseed roasting kettle

Code and numerical results for the paper

> M. M. Yuldashev, N. A. Kabulov. *A control-oriented heat and mass transfer model of a multi-stage
> oilseed roasting kettle: two-zone reduction and global sensitivity analysis.* EULiST Global
> Conference 2027 (submitted).

The repository contains a hierarchy of physics-based models of a seven-pan steam-heated roasting
kettle (conditioner) for oilseed meal, intended as the core of a digital twin and model predictive
control (MPC):

* **M1** – distributed 1D model (bed height) coupling heat, dry-basis moisture and free gossypol;
  GAB isotherm with a gas-phase balance, Schlünder–Mollekopf penetration theory for wall contact,
  bimolecular gossypol binding. Finite volumes, fully implicit, Picard iterations, vectorised over
  parameter samples (Monte Carlo, Sobol).
* **M2** – reduced lumped model with *K* temperature zones per pan (*K* + 2 states); the two-zone
  version (4 states) gives a virtual sensor of the bottom-layer hot spot.
* Radial (three-ring quasi-2D) extension, identifiability (Fisher information, Brun collinearity
  index), Sobol global sensitivity, Monte Carlo and coloured-noise disturbance analyses.

Computations are an *in silico* proof of concept: geometry and operating regime are taken from a
castor-bean kettle (Sorokova et al., 2022, *Agriculture* 12, 1356) used as a surrogate object;
gossypol kinetics follow the cottonseed literature.

## Quick start

```bash
python -m pip install -r requirements.txt
./run_all.sh            # ~10 min, writes results/*.json and figures/*.png
FULL=1 ./run_all.sh     # also CPU benchmark (50 repeats) and Sobol with N = 1024
```

Python ≥ 3.10. Tested with Python 3.13, NumPy 2.5, SciPy 1.18, Matplotlib 3.11 on Linux.
All stochastic parts use fixed seeds, so results are bit-for-bit reproducible
(CPU times excepted).

## Layout

| Path | Content |
|---|---|
| `code/dtcore.py` | Model core: `run_M1`, `run_M2`, `run_M2z`, GAB, IAPWS-IF97 saturation, base parameters `BASE` |
| `code/exp*.py`, `gci.py`, `bench_m2.py` | Numerical experiments (one script per group of results, see below) |
| `results/` | JSON outputs (and `mc.npz`, `thhat.npy`, `truth.npy` used by later scripts) |
| `figures/` | Figures produced by the scripts |
| `docs/PAPER_MAP.md` | Where every number, table and figure of the paper comes from |

| Script | Paper section | Output |
|---|---|---|
| `calib2.py` | 2.4 calibration of `k_ref`, `T_set` | `calib.json` |
| `exp22.py` | 3.1 base regime, energy balance; 2.4 grid/time-step study | `exp22.json` |
| `exp22b.py` | 3.2, Table 2 – M2 variants (1–4 zones) | `exp22b.json`, `r2_4_kaskad.png` |
| `exp23.py` | 3.5 Monte Carlo (batch-to-batch uncertainty) | `exp23.json`, `mc.npz` |
| `exp24.py` | 3.5 coloured disturbances | `exp24.json` |
| `exp25.py` | 3.4, Table 3 – FIM, Brun index, designs D1/D3 | `exp25.json` |
| `exp26.py` | 3.5, Table 4, Fig. 5 – Sobol indices (`SOBOL_N`, default 384) | `exp26.json` |
| `exp_rev.py`, `exp_rev2.py` | 2.1 spouting criterion; 3.3 radial rings; *r*<sub>A</sub>; gas-phase hypothesis | `exp_rev.json` |
| `exp_mismatch.py` | structural-mismatch virtual experiment (dissertation, ch. 2) | `exp_mismatch.json` |
| `gci.py` | grid convergence (Richardson, GCI) | `gci.json` |
| `bench_m2.py` | repeated CPU timing of M1/M2 | `bench_m2.json` |

Code comments and figure labels are in Uzbek (the language of the underlying dissertation).

## Qisqacha (o‘zbekcha)

Ko‘p chanoqli moyli urug‘ qovurish qozonining issiqlik-massa almashinuvi modellari (M1 – taqsimlangan,
M2 – reduksiyalangan) va maqoladagi barcha sonli natijalarni qayta hosil qiluvchi skriptlar.
Ishga tushirish: `./run_all.sh`. Har bir natijaning manbai `docs/PAPER_MAP.md` da.

## Citation

See `CITATION.cff`. If you use the code, please cite the paper.

## License

MIT (see `LICENSE`).
