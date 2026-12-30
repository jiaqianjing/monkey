import Foundation

public enum PinyinScheme: String, CaseIterable, Sendable {
    case full = "monkey_pinyin"
    case flypy = "monkey_flypy"
    case ziranma = "monkey_ziranma"
    case microsoft = "monkey_mspy"
    case sogou = "monkey_sogou"

    public var title: String {
        switch self {
        case .full: "全拼（含简拼）"
        case .flypy: "小鹤双拼"
        case .ziranma: "自然码双拼"
        case .microsoft: "微软双拼"
        case .sogou: "搜狗双拼"
        }
    }
}

/// Shared by the input-method service and its settings window. An unset value
/// defaults to enabled, while an explicitly saved false value stays disabled.
public enum TypingPreferences {
    public static let defaults = UserDefaults(suiteName: "org.monkey.inputmethod.shared")!

    public static let schemeKey = "typing.pinyinScheme"
    public static var pinyinScheme: PinyinScheme {
        defaults.string(forKey: schemeKey).flatMap(PinyinScheme.init(rawValue:)) ?? .full
    }

    public static var automaticEnglish: Bool {
        get { enabledByDefault("typing.automaticEnglish") }
        set { defaults.set(newValue, forKey: "typing.automaticEnglish") }
    }

    public static var horizontalCandidates: Bool {
        get { enabledByDefault("typing.horizontalCandidates") }
        set { defaults.set(newValue, forKey: "typing.horizontalCandidates") }
    }

    public static var englishSpaceInsertsSpace: Bool {
        get { enabledByDefault("typing.englishSpaceInsertsSpace") }
        set { defaults.set(newValue, forKey: "typing.englishSpaceInsertsSpace") }
    }

    private static func enabledByDefault(_ key: String) -> Bool {
        defaults.object(forKey: key) == nil || defaults.bool(forKey: key)
    }
}
