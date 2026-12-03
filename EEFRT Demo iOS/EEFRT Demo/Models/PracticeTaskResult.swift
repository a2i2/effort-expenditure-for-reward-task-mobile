import Foundation
import SwiftData

@Model
class PracticeTaskResult: Codable {
    var createdAt: Date?
    var pracTrialNo: Int
    var trialReward: Int
    var trialEffort: Int
    var pressCount: Int
    var pressTimes: [Int]
    var trialSuccess: Int
    var maxPressCount: Int
    var powerCountdown: Int
    // 'route 1', 'route 2' or 'timeout'; nil for the first two practice rounds, which offer no route choice.
    // Optional so that SwiftData can migrate stores saved before this field existed (existing rows get nil).
    var choice: String?

    init(pracTrialNo: Int, trialReward: Int, trialEffort: Int, pressCount: Int, pressTimes: [Int], trialSuccess: Int, maxPressCount: Int, powerCountdown: Int, choice: String? = nil) {
        self.createdAt = Date()
        self.pracTrialNo = pracTrialNo
        self.trialReward = trialReward
        self.trialEffort = trialEffort
        self.pressCount = pressCount
        self.pressTimes = pressTimes
        self.trialSuccess = trialSuccess
        self.maxPressCount = maxPressCount
        self.powerCountdown = powerCountdown
        self.choice = choice
    }

    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.pracTrialNo = try container.decode(Int.self, forKey: .pracTrialNo)
        self.trialReward = try container.decode(Int.self, forKey: .trialReward)
        self.trialEffort = try container.decode(Int.self, forKey: .trialEffort)
        self.pressCount = try container.decode(Int.self, forKey: .pressCount)
        self.pressTimes = try container.decode([Int].self, forKey: .pressTimes)
        self.trialSuccess = try container.decode(Int.self, forKey: .trialSuccess)
        self.maxPressCount = try container.decode(Int.self, forKey: .maxPressCount)
        self.powerCountdown = try container.decode(Int.self, forKey: .powerCountdown)
        self.choice = try container.decodeIfPresent(String.self, forKey: .choice)
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(pracTrialNo, forKey: .pracTrialNo)
        try container.encode(trialReward, forKey: .trialReward)
        try container.encode(trialEffort, forKey: .trialEffort)
        try container.encode(pressCount, forKey: .pressCount)
        try container.encode(pressTimes, forKey: .pressTimes)
        try container.encode(trialSuccess, forKey: .trialSuccess)
        try container.encode(maxPressCount, forKey: .maxPressCount)
        try container.encode(powerCountdown, forKey: .powerCountdown)
        try container.encode(choice, forKey: .choice)
    }

    enum CodingKeys: String, CodingKey {
        case createdAt, pracTrialNo, trialReward, trialEffort, pressCount, pressTimes, trialSuccess, maxPressCount, powerCountdown, choice
    }
}
