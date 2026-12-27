//
// This source file is part of the NutriSight open-source project
//
// SPDX-FileCopyrightText: 2026 Stanford University and the project authors (see CONTRIBUTORS.md)
//
// SPDX-License-Identifier: MIT
//

import SwiftUI


/// The single presentation policy for both live glasses frames and the captured still shown in the viewfinder.
struct CameraViewfinderImage: View {
    let image: UIImage
    let accessibilityLabel: LocalizedStringResource

    var body: some View {
        // A filled image can be larger than the space it is offered. As an overlay, it does not affect the layout and
        // cannot move the camera controls off the screen.
        Color.clear
            .overlay {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .accessibilityLabel(accessibilityLabel)
            }
            .clipped()
    }
}
