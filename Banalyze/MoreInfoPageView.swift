//
//  MoreInfoPageView.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//


import SwiftUI

struct MoreInfoPageView: View {
    let fruitName: String
    let ripeness: String
    let fruitImage: String
    let backgroundColor: Color
    @Environment(\.dismiss) var dismiss

    var body: some View {
        GeometryReader { geometry in
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {
                    ZStack {
                        backgroundColor
                            .ignoresSafeArea(edges: .top)
                            .frame(height: 300)

                        Image(fruitImage)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 160, height: 160)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                            .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 4)
                    }
                    .frame(maxWidth: .infinity, maxHeight: 300)

                    Text(ripeness.uppercased())
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(.ultraThinMaterial)
                        .overlay(
                            Capsule()
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                        .clipShape(Capsule())
                        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                        .offset(y: -20)
                        .zIndex(1)

                    Text("Storage: \(shelfStorageLife(for: fruitName, ripeness: ripeness))")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Nutrition")
                            .font(.title.bold())
                            .foregroundColor(Color.primary)
                            .padding(.horizontal, 20)
                            .padding(.bottom, 4)

                        VStack(spacing: 16) {
                            let nutrition = getNutritionInfo(for: fruitName, ripeness: ripeness)

                            NutritionRow(icon: "flame", label: "Calories", value: nutrition["calories"] ?? "—", unit: "kcal")
                            NutritionRow(icon: "cube", label: "Sugar", value: nutrition["sugar"] ?? "—", unit: "g")
                            NutritionRow(icon: "takeoutbag.and.cup.and.straw", label: "Carbs", value: nutrition["carbs"] ?? "—", unit: "g")
                            NutritionRow(icon: "leaf", label: "Fibr", value: nutrition["fibr"] ?? "—", unit: "g")
                            NutritionRow(icon: "k.circle", label: "Potassium", value: nutrition["potassium"] ?? "—", unit: "mg")
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(16)
                        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
                        .padding(.horizontal)
                    }
                    .padding(.top, 30)
                    .frame(maxWidth: .infinity)
                }
                .frame(width: geometry.size.width)
            }
            .edgesIgnoringSafeArea(.top)
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }
}

struct NutritionRow: View {
    let icon: String
    let label: String
    let value: String
    let unit: String

    var body: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .frame(width: 24)
                Text(label)
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 4) {
                Text(value)
                    .font(.headline)
                Text(unit)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 20)
        .background(Color(.systemBackground))
    }
}
