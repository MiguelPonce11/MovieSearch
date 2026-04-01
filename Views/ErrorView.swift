//
//  ErrorView.swift
//  MovieSearch
//
import SwiftUI

struct ErrorView: View {
    let message: String
    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "wifi.exclamationmark").font(.system(size: 50)).foregroundStyle(.secondary)
            Text(message).multilineTextAlignment(.center).padding(.horizontal)
            Button("Reintentar", action: retryAction)
                .buttonStyle(.borderedProminent)
        }
    }
}
//  Created by Miguel Ponce on 31/03/26.
//

