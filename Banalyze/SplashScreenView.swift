//
//  SplashScreenView.swift
//  Banalyze
//
//  Created by Shayan Ekramnia on 27/05/25.
//

import Foundation

import SwiftUI

struct SplashScreenView: View {
    var body: some View {
        ZStack {
            Color.green.opacity(0.3).ignoresSafeArea()
            VStack {
                Spacer()
                Image(systemName: "leaf.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .foregroundColor(.green)
                    .padding(.bottom, 20)
                Text("Banalyze")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.black.opacity(0.8))
                Text("Identify your food.")
                    .font(.headline)
                    .foregroundColor(.gray)
                Spacer()
                ProgressView()
                    .padding(.bottom, 50)
            }
        }
    }
}

// Add this at the end of SplashScreenView.swift

#if DEBUG
struct SplashScreenView_Previews: PreviewProvider {
    static var previews: some View {
        SplashScreenView()
    }
}
#endif
