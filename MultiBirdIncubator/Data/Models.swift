import Foundation

struct IncubatorSettings: Codable, Equatable {
    var selectedBird: String = "Chicken"
    var targetTemp: Double = 37.5
    var targetHumidity: Double = 55.0
    var autoTurnover: Bool = true
    var turnoverInterval: Double = 4.0
    var notificationsOn: Bool = true
    var humidityReminderOn: Bool = true
    var currentDay: Int = 1
    
    var totalDays: Int {
        switch selectedBird {
        case "Chicken": return 21
        case "Duck":    return 28
        case "Goose":   return 30
        case "Quail":   return 17
        default:        return 21
        }
    }
    
    var progress: Double {
        guard totalDays > 0 else { return 0 }
        return Double(currentDay) / Double(totalDays)
    }
}

struct Batch: Identifiable, Codable {
    let id = UUID()
    let bird: String
    let startDate: Date
    let totalDays: Int
    let success: Bool
}

// MARK: - Storage Manager
class StorageManager {
    static let shared = StorageManager()
    private init() {}
    
    private let settingsKey = "IncubatorSettingsKey"
    private let batchesKey = "IncubatorBatchesKey"
    
    func saveSettings(_ settings: IncubatorSettings) {
        if let data = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(data, forKey: settingsKey)
        }
    }
    
    func loadSettings() -> IncubatorSettings {
        guard let data = UserDefaults.standard.data(forKey: settingsKey),
              let settings = try? JSONDecoder().decode(IncubatorSettings.self, from: data)
        else {
            return IncubatorSettings()
        }
        return settings
    }
    
    func saveBatches(_ batches: [Batch]) {
        if let data = try? JSONEncoder().encode(batches) {
            UserDefaults.standard.set(data, forKey: batchesKey)
        }
    }
    
    func loadBatches() -> [Batch] {
        guard let data = UserDefaults.standard.data(forKey: batchesKey),
              let batches = try? JSONDecoder().decode([Batch].self, from: data)
        else { return [] }
        return batches
    }
}

// MARK: - ViewModel
class IncubatorViewModel: ObservableObject {
    @Published var settings: IncubatorSettings {
        didSet { StorageManager.shared.saveSettings(settings) }
    }
    @Published var batches: [Batch] {
        didSet { StorageManager.shared.saveBatches(batches) }
    }
    
    init() {
        self.settings = StorageManager.shared.loadSettings()
        self.batches = StorageManager.shared.loadBatches()
    }
    
    func startNewBatch() {
        let new = Batch(bird: settings.selectedBird, startDate: Date(), totalDays: settings.totalDays, success: false)
        batches.insert(new, at: 0)
        settings.currentDay = 1
    }
}
