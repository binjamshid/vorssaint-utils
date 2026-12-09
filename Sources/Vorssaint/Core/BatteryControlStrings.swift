// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

struct BatteryControlStrings {
    let authorize: String
    let systemCharging: String
    let chargeLimit: String
    let apply: String
    let unavailable: String
    let applyFailed: String

    static func forLanguage(_ language: AppLanguage) -> Self {
        switch language {
        case .enUS:
            return .init(authorize: "Allow battery control", systemCharging: "Use system charging",
                         chargeLimit: "Charge limit", apply: "Apply",
                         unavailable: "Vorssaint battery controls are unavailable.",
                         applyFailed: "Vorssaint could not confirm the change.")
        case .ptBR:
            return .init(authorize: "Permitir controle da bateria", systemCharging: "Usar carregamento do sistema",
                         chargeLimit: "Limite de carga", apply: "Aplicar",
                         unavailable: "Os controles de bateria do Vorssaint estão indisponíveis.",
                         applyFailed: "O Vorssaint não conseguiu confirmar a alteração.")
        case .tr:
            return .init(authorize: "Pil denetimine izin ver", systemCharging: "Sistem şarjını kullan",
                         chargeLimit: "Şarj sınırı", apply: "Uygula",
                         unavailable: "Vorssaint pil denetimleri kullanılamıyor.",
                         applyFailed: "Vorssaint değişikliği doğrulayamadı.")
        case .ru:
            return .init(authorize: "Разрешить управление аккумулятором", systemCharging: "Использовать системную зарядку",
                         chargeLimit: "Лимит зарядки", apply: "Применить",
                         unavailable: "Управление аккумулятором Vorssaint недоступно.",
                         applyFailed: "Vorssaint не удалось подтвердить изменение.")
        case .es:
            return .init(authorize: "Permitir el control de la batería", systemCharging: "Usar la carga del sistema",
                         chargeLimit: "Límite de carga", apply: "Aplicar",
                         unavailable: "Los controles de batería de Vorssaint no están disponibles.",
                         applyFailed: "Vorssaint no pudo confirmar el cambio.")
        case .sk:
            return .init(authorize: "Povoliť ovládanie batérie", systemCharging: "Použiť systémové nabíjanie",
                         chargeLimit: "Limit nabíjania", apply: "Použiť",
                         unavailable: "Ovládanie batérie vo Vorssaint nie je dostupné.",
                         applyFailed: "Vorssaint nedokázal potvrdiť zmenu.")
        case .de:
            return .init(authorize: "Batteriesteuerung erlauben", systemCharging: "System-Ladesteuerung verwenden",
                         chargeLimit: "Ladelimit", apply: "Anwenden",
                         unavailable: "Die Batteriesteuerung von Vorssaint ist nicht verfügbar.",
                         applyFailed: "Vorssaint konnte die Änderung nicht bestätigen.")
        case .fr:
            return .init(authorize: "Autoriser le contrôle de la batterie", systemCharging: "Utiliser la charge du système",
                         chargeLimit: "Limite de charge", apply: "Appliquer",
                         unavailable: "Les commandes de batterie de Vorssaint sont indisponibles.",
                         applyFailed: "Vorssaint n’a pas pu confirmer la modification.")
        case .it:
            return .init(authorize: "Consenti il controllo della batteria", systemCharging: "Usa la ricarica di sistema",
                         chargeLimit: "Limite di carica", apply: "Applica",
                         unavailable: "I controlli della batteria di Vorssaint non sono disponibili.",
                         applyFailed: "Vorssaint non ha potuto confermare la modifica.")
        case .ja:
            return .init(authorize: "バッテリー制御を許可", systemCharging: "システムの充電制御を使用",
                         chargeLimit: "充電上限", apply: "適用",
                         unavailable: "Vorssaintのバッテリー制御は利用できません。",
                         applyFailed: "Vorssaintで変更を確認できませんでした。")
        case .ko:
            return .init(authorize: "배터리 제어 허용", systemCharging: "시스템 충전 사용",
                         chargeLimit: "충전 한도", apply: "적용",
                         unavailable: "Vorssaint 배터리 제어를 사용할 수 없습니다.",
                         applyFailed: "Vorssaint에서 변경 사항을 확인하지 못했습니다.")
        case .zhHans:
            return .init(authorize: "允许电池控制", systemCharging: "使用系统充电",
                         chargeLimit: "充电上限", apply: "应用",
                         unavailable: "Vorssaint 电池控制不可用。",
                         applyFailed: "Vorssaint 无法确认更改。")
        case .zhTW:
            return .init(authorize: "允許電池控制", systemCharging: "使用系統充電",
                         chargeLimit: "充電上限", apply: "套用",
                         unavailable: "Vorssaint 電池控制目前無法使用。",
                         applyFailed: "Vorssaint 無法確認變更。")
        case .zhHK:
            return .init(authorize: "允許電池控制", systemCharging: "使用系統充電",
                         chargeLimit: "充電上限", apply: "套用",
                         unavailable: "Vorssaint 電池控制暫時未能使用。",
                         applyFailed: "Vorssaint 未能確認變更。")
        case .uk:
            return .init(authorize: "Дозволити керування акумулятором", systemCharging: "Використовувати системне заряджання",
                         chargeLimit: "Ліміт заряджання", apply: "Застосувати",
                         unavailable: "Керування акумулятором Vorssaint недоступне.",
                         applyFailed: "Vorssaint не вдалося підтвердити зміну.")
        }
    }
}

struct BatteryHeatStrings {
    let title: String
    let paused: String
    let lowBattery: String
    let usesBattery: String

    static func forLanguage(_ language: AppLanguage) -> Self {
        switch language {
        case .enUS:
            return .init(title: "Heat protection", paused: "Charging paused",
                         lowBattery: "Charging to protect battery reserve",
                         usesBattery: "Uses battery power while hot.")
        case .ptBR:
            return .init(title: "Proteção térmica", paused: "Carregamento em pausa",
                         lowBattery: "Carregando para preservar a reserva da bateria",
                         usesBattery: "Usa a bateria enquanto estiver quente.")
        case .tr:
            return .init(title: "Isı koruması", paused: "Şarj duraklatıldı",
                         lowBattery: "Pil rezervini korumak için şarj ediliyor",
                         usesBattery: "Sıcakken pil gücü kullanır.")
        case .ru:
            return .init(title: "Защита от перегрева", paused: "Зарядка приостановлена",
                         lowBattery: "Зарядка для сохранения резерва аккумулятора",
                         usesBattery: "При перегреве питание идёт от аккумулятора.")
        case .es:
            return .init(title: "Protección térmica", paused: "Carga en pausa",
                         lowBattery: "Cargando para preservar la reserva de la batería",
                         usesBattery: "Usa la batería mientras está caliente.")
        case .sk:
            return .init(title: "Ochrana pred prehriatím", paused: "Nabíjanie pozastavené",
                         lowBattery: "Nabíjanie na zachovanie rezervy batérie",
                         usesBattery: "Pri prehriatí používa batériu.")
        case .de:
            return .init(title: "Hitzeschutz", paused: "Laden pausiert",
                         lowBattery: "Lädt zum Schutz der Batteriereserve",
                         usesBattery: "Bei Hitze wird die Batterie verwendet.")
        case .fr:
            return .init(title: "Protection thermique", paused: "Charge en pause",
                         lowBattery: "Charge en cours pour préserver la réserve de la batterie",
                         usesBattery: "Utilise la batterie pendant la surchauffe.")
        case .it:
            return .init(title: "Protezione termica", paused: "Carica in pausa",
                         lowBattery: "Ricarica per preservare la riserva della batteria",
                         usesBattery: "Usa la batteria quando è calda.")
        case .ja:
            return .init(title: "過熱保護", paused: "充電を一時停止中",
                         lowBattery: "バッテリー残量を確保するため充電中",
                         usesBattery: "高温時はバッテリーで動作します。")
        case .ko:
            return .init(title: "과열 보호", paused: "충전 일시 정지",
                         lowBattery: "배터리 예비량을 유지하기 위해 충전 중",
                         usesBattery: "뜨거울 때 배터리 전원을 사용합니다.")
        case .zhHans:
            return .init(title: "过热保护", paused: "充电已暂停",
                         lowBattery: "正在充电以维持电池储备",
                         usesBattery: "电池过热时使用电池供电。")
        case .zhTW:
            return .init(title: "過熱保護", paused: "充電已暫停",
                         lowBattery: "正在充電以維持電池儲備",
                         usesBattery: "電池過熱時使用電池供電。")
        case .zhHK:
            return .init(title: "過熱保護", paused: "充電已暫停",
                         lowBattery: "正在充電以維持電池儲備",
                         usesBattery: "電池過熱時使用電池供電。")
        case .uk:
            return .init(title: "Захист від перегрівання", paused: "Заряджання призупинено",
                         lowBattery: "Заряджання для збереження резерву батареї",
                         usesBattery: "Під час перегрівання використовується живлення від батареї.")
        }
    }
}

struct BatteryDischargeStrings {
    let start: String
    let active: String
    let stop: String
    let confirmFormat: String

    static func forLanguage(_ language: AppLanguage) -> Self {
        switch language {
        case .enUS:
            return .init(start: "Discharge", active: "Discharge in progress",
                         stop: "Stop discharge", confirmFormat: "Vorssaint will discharge to %@ while the charger stays connected.")
        case .ptBR:
            return .init(start: "Descarregar", active: "Descarga em andamento",
                         stop: "Parar descarga", confirmFormat: "O Vorssaint descarregará até %@ com o carregador conectado.")
        case .tr:
            return .init(start: "Deşarj et", active: "Deşarj ediliyor",
                         stop: "Deşarjı durdur", confirmFormat: "Şarj cihazı bağlı kalırken Vorssaint pili %@ düzeyine kadar deşarj edecek.")
        case .ru:
            return .init(start: "Разрядить", active: "Идёт разрядка",
                         stop: "Остановить разрядку", confirmFormat: "Vorssaint разрядит аккумулятор до %@ при подключённом адаптере.")
        case .es:
            return .init(start: "Descargar", active: "Descarga en curso",
                         stop: "Detener descarga", confirmFormat: "Vorssaint descargará la batería hasta %@ con el cargador conectado.")
        case .sk:
            return .init(start: "Vybiť", active: "Prebieha vybíjanie",
                         stop: "Zastaviť vybíjanie", confirmFormat: "Vorssaint vybije batériu na %@ s pripojenou nabíjačkou.")
        case .de:
            return .init(start: "Entladen", active: "Entladung läuft",
                         stop: "Entladung stoppen", confirmFormat: "Vorssaint entlädt die Batterie auf %@, während das Netzteil verbunden bleibt.")
        case .fr:
            return .init(start: "Décharger", active: "Décharge en cours",
                         stop: "Arrêter la décharge", confirmFormat: "Vorssaint déchargera la batterie jusqu’à %@ en laissant le chargeur branché.")
        case .it:
            return .init(start: "Scarica", active: "Scarica in corso",
                         stop: "Interrompi scarica", confirmFormat: "Vorssaint scaricherà la batteria fino al %@ con il caricatore collegato.")
        case .ja:
            return .init(start: "放電", active: "放電中",
                         stop: "放電を停止", confirmFormat: "充電器を接続したまま、Vorssaintで%@まで放電します。")
        case .ko:
            return .init(start: "방전", active: "방전 중",
                         stop: "방전 중지", confirmFormat: "충전기를 연결한 상태에서 Vorssaint이 %@까지 방전합니다.")
        case .zhHans:
            return .init(start: "放电", active: "正在放电",
                         stop: "停止放电", confirmFormat: "充电器保持连接时，Vorssaint 将放电至 %@。")
        case .zhTW:
            return .init(start: "放電", active: "正在放電",
                         stop: "停止放電", confirmFormat: "充電器保持連接時，Vorssaint 會放電至 %@。")
        case .zhHK:
            return .init(start: "放電", active: "正在放電",
                         stop: "停止放電", confirmFormat: "充電器保持連接時，Vorssaint 會放電至 %@。")
        case .uk:
            return .init(start: "Розрядити", active: "Триває розряджання",
                         stop: "Зупинити розряджання", confirmFormat: "Vorssaint розрядить батарею до %@ з підключеним зарядним пристроєм.")
        }
    }
}
