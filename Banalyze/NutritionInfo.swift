
import Foundation

let nutritionDatabase: [String: [String: [String: String]]] = [
    "banana": [
        "unripe": [
            "calories": "81",
            "sugar": "10.8",
            "carbs": "20.2",
            "fibr": "2.4",
            "potassium": "320"
        ],
        "ripe": [
            "calories": "89",
            "sugar": "12.2",
            "carbs": "22.8",
            "fibr": "2.6",
            "potassium": "358"
        ],
        "overripe": [
            "calories": "91",
            "sugar": "13.1",
            "carbs": "23.5",
            "fibr": "2.3",
            "potassium": "360"
        ]
    ],
    "avocado": [
        "unripe": [
            "calories": "150",
            "sugar": "0.2",
            "carbs": "8.5",
            "fibr": "6.0",
            "potassium": "450"
        ],
        "ripe": [
            "calories": "160",
            "sugar": "0.2",
            "carbs": "9.0",
            "fibr": "7.0",
            "potassium": "485"
        ]
    ],
    "mango": [
        "unripe": [
            "calories": "60",
            "sugar": "10.0",
            "carbs": "15.0",
            "fibr": "1.6",
            "potassium": "168"
        ],
        "ripe": [
            "calories": "70",
            "sugar": "13.7",
            "carbs": "18.0",
            "fibr": "1.8",
            "potassium": "168"
        ]
    ],
    "tomato": [
        "green": [
            "calories": "18",
            "sugar": "2.5",
            "carbs": "3.9",
            "fibr": "1.2",
            "potassium": "237"
        ],
        "ripe": [
            "calories": "22",
            "sugar": "3.0",
            "carbs": "4.8",
            "fibr": "1.5",
            "potassium": "237"
        ]
    ]
]

func getNutritionInfo(for fruit: String, ripeness: String) -> [String: String] {
    let fruitKey = fruit.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
    let normalizedRipeness = ripeness.lowercased()
        .components(separatedBy: CharacterSet.alphanumerics.inverted)
        .joined(separator: " ")
        .replacingOccurrences(of: "  ", with: " ")
        .trimmingCharacters(in: .whitespacesAndNewlines)

    guard let fruitData = nutritionDatabase[fruitKey] else { return [:] }

    if let exact = fruitData[normalizedRipeness] {
        return exact
    }

    for (key, data) in fruitData {
        let normalizedKey = key.lowercased()
            .components(separatedBy: CharacterSet.alphanumerics.inverted)
            .joined(separator: " ")
            .replacingOccurrences(of: "  ", with: " ")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedKey.contains(normalizedRipeness) || normalizedRipeness.contains(normalizedKey) {
            return data
        }
    }

    return [:]
}
