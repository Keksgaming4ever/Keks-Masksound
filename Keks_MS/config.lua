Config = {}

-- Debug-Modus: Gibt im Chat/F8-Console die aktuelle Masken-ID aus
Config.Debug = false 

Config.MaskEffects = {
    -- [Masken-ID] = { volume = Lautstärke (1.0 ist normal), hasFilter = Radio/Lowpass Effekt }
    
    -- Beispiel: Gasmaske (ID 46) - Stark gedämpft mit Filter
    [11] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [36] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [38] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [46] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [129] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [130] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [166] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [175] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [248] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },
    [249] = { volume = 0.6, hasFilter = true, label = "Gasmaske" },

    -- Beispiel: Stoffmaske/Sturmhaube (ID 52) - Leicht gedämpft, kein Filter
    [52] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [35] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [47] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [48] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [49] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [53] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [54] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [55] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },
    [56] = { volume = 0.8, hasFilter = false, label = "Stoffmaske" },


    -- Beispiel: Schweißerhelm (ID 41) - Sehr dumpf
    [41] = { volume = 0.3, hasFilter = true, label = "Schwerer Helm" }
}

-- Wie oft soll geprüft werden, ob die Maske noch getragen wird? (in Millisekunden)
-- 1000ms (1 Sekunde) ist sehr performance-schonend.
Config.CheckInterval = 1000