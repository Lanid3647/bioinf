# Протеомика (PXD022836)

Статус на calc (без тяжёлого compute на login):
- В `proteomics/raw` доступен seminar culture **GBM3821** (12 RAW: K/A/B ×4).
- Homework cultures (4446/6138/5410/6067) на сервере в доступных путях не найдены / PRIDE API пустой.
- `proteomics/hw` — Permission denied.

Что сдаём:
- `experimental_design.md` / `.json` — полный design по условиям ДЗ (все культуры + сравнения A/K, B/K).
- Notebook skeleton под MSFragger → Scavager → QRePS → STRING / DRG.

Что не гонялось: MSFragger/Scavager на RAW (нужен отдельный sbatch + доступ к homework RAW).
Не запускать proteomics pipeline на login-ноде.
