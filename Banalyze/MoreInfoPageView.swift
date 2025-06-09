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
                    
                    // بکگراند رنگی + عکس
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

                    
                    // لیبل ripeness (وسط و چسبیده بین دوتا سکشن)
                    Text(ripeness.uppercased())
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(.ultraThinMaterial) // یا Color.secondary.opacity(0.2) برای بک‌آپ
                        .overlay(
                            Capsule()
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                        .clipShape(Capsule())
                        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                        .offset(y: -20)
                        .zIndex(1)

                    // اطلاعات تغذیه‌ای
                    // اطلاعات تغذیه‌ای
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Nutrition")
                            .font(.title.bold())
                            .foregroundColor(Color.primary) // خودکار تغییر می‌کنه در دارک مود
                            .padding(.horizontal, 20)
                            .padding(.bottom, 4)

                        VStack(spacing: 16) {
                            NutritionRow(icon: "flame", label: "Calories", value: "89", unit: "kcal")
                            NutritionRow(icon: "cube", label: "Sugar", value: "12.2", unit: "g")
                            NutritionRow(icon: "takeoutbag.and.cup.and.straw", label: "Carbs", value: "22.8", unit: "g")
                            NutritionRow(icon: "leaf", label: "Fibr", value: "2.6", unit: "g")
                            NutritionRow(icon: "k.circle", label: "Potassium", value: "358", unit: "mg")
                        }
                        .padding()
                        .background(Color(.systemBackground)) // این رنگ در دارک مود تیره میشه خودکار
                        .cornerRadius(16)
                        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
                        .padding(.horizontal)
                    }
                    .padding(.top, 30)


                    .frame(maxWidth: .infinity)

                    .frame(maxWidth: .infinity)
                }
                .frame(width: geometry.size.width)
            }
            .edgesIgnoringSafeArea(.top)
        }
//        .navigationTitle("Details")
//        .navigationBarTitleDisplayMode(.inline)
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
            // 1. آیکن و لیبل - تراز چپ
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .frame(width: 24)
                Text(label)
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // 2. مقدار - وسط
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

// MARK: - Corner Radius Extension

import UIKit

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

    


// Add this at the end of MoreInfoPageView.swift

#if DEBUG
struct MoreInfoPageView_Previews: PreviewProvider {
    static let sampleResult = ScannedFoodResult(
        foodName: "Avocado",
        categoryName: "Perfectly Ripe Avocado (Preview)",
        shortDescription: "This avocado is at its peak ripeness, ideal for a preview.",
        detailedInfo: "Avocados are rich in healthy fats, fiber, and various vitamins.\n\nNutritional Value (Preview):\n- Calories: ~160\n- Fat: ~15g\n- Fiber: ~7g\n\nHealth Benefits (Preview):\n- Heart-healthy.\n- Good for digestion.",
        imageName: "leaf.fill" // Use an actual SF Symbol
    )

    static var previews: some View {
        // MoreInfoPageView is designed to be presented, often in a NavigationView.
        MoreInfoPageView(
            fruitName: sampleResult.categoryName,
            ripeness: "Ripe",
            fruitImage: sampleResult.imageName,
            backgroundColor: .pink
        )

            .previewDisplayName("More Info Page")
    }
}
#endif
