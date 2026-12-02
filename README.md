# SmartFridge — Proiect SystemVerilog

Sistem digital proiectat și verificat în **SystemVerilog** pentru monitorizarea și controlul unui frigider inteligent (Smart Fridge).

## Funcționalități principale
* **Monitorizare temperatură:** Citirea și compararea temperaturii interne cu pragurile configurate (mod normal, eco, răcire rapidă).
* **Control compresor / răcire:** Activarea sau dezactivarea automată a sistemului de răcire pe bază de automat cu stări finite (FSM).
* **Detecție ușă deschisă & alarme:** Cronometrare la deschiderea ușii și declanșarea unei alarme sonore/vizuale dacă ușa rămâne deschisă peste limita admisă sau dacă temperatura crește critic.
* **Interfață utilizator:** Afișare stare curentă, temperatură țintă și avertizări (ex. LED-uri / afișaj 7-segmente).

## Structura proiectului
```text
Proiect_SystemVerilog_SmartFridge/
├── rtl/                  # Modulele synthesizable SystemVerilog (.sv)
│   ├── smart_fridge_top.sv
│   ├── temp_controller.sv
│   ├── door_alarm.sv
│   └── ...
├── tb/                   # Testbench-uri pentru simulare (.sv)
│   └── tb_smart_fridge.sv
├── docs/                 # Diagrame FSM, scheme bloc, capturi simulare
└── README.md