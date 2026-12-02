# Permessi macOS (obbligatori)

1. **Microfono** — al primo click sulla pallina macOS chiede il permesso.
   Se negato: Preferenze di Sistema → Sicurezza e Privacy → Microfono → spunta Dictator.
   (Il pulsante "Microfono…" nelle Impostazioni apre direttamente il pannello.)
2. **Accessibilità** — serve per scrivere nel campo di testo selezionato (Cmd+V simulato).
   Preferenze di Sistema → Sicurezza e Privacy → Privacy → Accessibilità → spunta Dictator.
   Senza, la trascrizione appare ma non viene digitata.
3. **Primo avvio** — app non notarizzata: click destro su Dictator.app → Apri → Apri.
   Firma ad-hoc via `codesign -s -` (vedi `Build/crea-app.sh`).
