//
//  FoodItem.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import SwiftUI

struct FoodItem: Identifiable, Hashable {
    var id = UUID()
    let name: String
    let imageName: String
    let modelName: String
    let placeholderScanImageName: String
    let backgroundColorName: String?
    let cardImageName: String

    var backgroundColor: Color {
        switch name.lowercased() {
        case "banana":
            return .yellow
        case "avocado":
            return Color.custompink
        case "mango":
            return Color("custommango") // مطمئن شو توی assets تعریف کردی
        case "tomato":
            return Color("customtomato") // همینطور
        default:
            return .gray
        }
    }
}
