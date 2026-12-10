#!/usr/bin/env bash
# Barcha hisoblarni qayta bajaradi / Reproduces all results.
# Natijalar: results/*.json, rasmlar: figures/*.png. Taxminiy vaqt: 10-15 daqiqa (bitta yadro).
set -e
cd "$(dirname "$0")/code"
mkdir -p ../results ../figures
run () { echo ">> $1"; python3 "$1.py" > "../results/$1.log" 2>&1; }

run calib2        # k_ref, T_set kalibrlash (BASE dagi qiymatlarni tekshiradi)
run exp22         # bazaviy rejim (M1), energiya balansi, to'r/qadam yaqinlashuvi
run exp22b        # M2 variantlari (1-4 zona): aniqlik va hisoblash narxi
run exp23         # Monte-Karlo: partiyalararo xomashyo noaniqligi
run exp24         # rangli g'alayonlar (Gauss-Markov)
run exp25         # identifikatsiyalanuvchanlik: FIM, Brun indeksi (D1, D3)
run exp26         # Sobol global sezgirlik (N = 384) + hold-out validatsiya
run exp_rev       # fontanlanish mezoni, radial halqalar, 1-chanoq, r_A, T_g muqobil faraz
run exp_rev2      # radial halqalar: eps_r ssenariylari
run exp_mismatch  # tuzilmaviy nomuvofiqlik bilan virtual tajriba
run gci           # to'r yaqinlashuvi: Richardson / GCI
python3 replot210.py
python3 figs_schema.py
run summary

if [ "${FULL:-0}" = "1" ]; then
  run bench_m2                                   # CPU vaqti, 50 takror
  echo ">> exp26 (N = 1024)"; SOBOL_N=1024 python3 exp26.py > ../results/exp26_N1024.log 2>&1
fi
echo "Tayyor / Done."
