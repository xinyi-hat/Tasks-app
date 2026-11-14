import UIKit

enum ProfileItems: String, CaseIterable, Identifiable {
    case name
    case role
    case goodAt
    case badAt
    case like
    case dislike
    var id: String { self.rawValue }
    var ProfileItemsName: String {
        switch self {
        case .name:
            "名前"
        case .role:
            "肩書き"
        case .goodAt:
            "得意分野"
        case .badAt:
            "苦手分野"
        case .like:
            "好きなこと"
        case .dislike:
            "嫌いなこと"
        }
    }
}
