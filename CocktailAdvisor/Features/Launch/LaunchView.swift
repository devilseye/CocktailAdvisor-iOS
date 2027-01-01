import SwiftUI

struct LaunchView: View {
    let model: LaunchViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("launch.title")
                .font(.largeTitle)
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("launch-title")
            if model.status == .ready {
                Text("launch.ready")
                    .accessibilityIdentifier("launch-ready")
            } else {
                Text("launch.configuration-error")
                    .accessibilityIdentifier("launch-configuration-error")
            }
        }
        .multilineTextAlignment(.center)
        .padding()
    }
}
