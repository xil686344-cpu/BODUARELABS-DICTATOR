# Lingue e download (v0.1 → v1 finale)

| Lingua | v0.1 | Pacco | Nota |
|---|---|---|---|
| Italiano | ✅ usa/scarica | modello multilingue condiviso | pronto |
| Inglese | ✅ usa/scarica | modello multilingue condiviso | pronto |
| Francese | Prossimamente | dedicato (v1) | disabilitato in Impostazioni |
| Spagnolo | Prossimamente | dedicato (v1) | disabilitato in Impostazioni |
| Tedesco | Prossimamente | dedicato (v1) | disabilitato in Impostazioni |

**v0.1**: un solo file da scaricare (`ggml-tiny/base/small.bin`, 75/142/466 MB),
multilingue. Scaricando italiano o inglese arriva lo stesso file: la seconda
lingua risulta subito "Scaricata ✓". Onesto e senza sprechi.

**v1 finale**: slot già pronti nel codice (`ModelStore.packs`, flag `soon`):
ogni lingua avrà il suo pacco dedicato (es. modelli fine-tuned per lingua),
scaricabile singolarmente dalle Impostazioni. Basta aggiungere URL + nome file.

Qualità modello: tiny = veloce, base = consigliata, small = precisa (Mac potenti).
