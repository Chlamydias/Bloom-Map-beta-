//
//  ZoomableScrollView.swift
//  Bloom Map
//
//  Zoomable and scrollable container for map content
//

import SwiftUI

// MARK: - Zoomable Scroll View
struct ZoomableScrollView<Content: View>: UIViewRepresentable {
    let content: Content
    @Binding var zoomScale: CGFloat
    @Binding var contentOffset: CGPoint
    let initialCenterX: CGFloat
    let initialCenterY: CGFloat
    
    init(
        zoomScale: Binding<CGFloat>,
        contentOffset: Binding<CGPoint>,
        initialCenterX: CGFloat,
        initialCenterY: CGFloat,
        @ViewBuilder content: () -> Content
    ) {
        self.content = content()
        self._zoomScale = zoomScale
        self._contentOffset = contentOffset
        self.initialCenterX = initialCenterX
        self.initialCenterY = initialCenterY
    }
    
    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.delegate = context.coordinator
        scrollView.minimumZoomScale = Constants.Zoom.minimum
        scrollView.maximumZoomScale = Constants.Zoom.maximum
        scrollView.bouncesZoom = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.showsVerticalScrollIndicator = false
        scrollView.backgroundColor = .clear
        scrollView.clipsToBounds = true
        
        let hostedView = context.coordinator.hostingController.view
        hostedView?.translatesAutoresizingMaskIntoConstraints = false
        hostedView?.backgroundColor = .clear
        
        if let hostedView = hostedView {
            scrollView.addSubview(hostedView)
            
            NSLayoutConstraint.activate([
                hostedView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
                hostedView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
                hostedView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
                hostedView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor)
            ])
        }
        
        return scrollView
    }
    
    func updateUIView(_ scrollView: UIScrollView, context: Context) {
        context.coordinator.hostingController.rootView = content

        // Update parent reference
        context.coordinator.updateParent(self)

        // Only perform initial setup once to avoid redundant layout passes
        guard !context.coordinator.hasCompletedInitialSetup else { return }

        // Force layout update only on first setup
        scrollView.setNeedsLayout()
        scrollView.layoutIfNeeded()

        // Apply initial position after layout is complete
        DispatchQueue.main.async {
            guard !context.coordinator.hasCompletedInitialSetup else { return }

            // First time setup - center on specified coordinates
            let scrollViewSize = scrollView.bounds.size
            guard scrollViewSize.width > 0, scrollViewSize.height > 0 else { return }

            let offsetX = self.initialCenterX - (scrollViewSize.width / 2)
            let offsetY = self.initialCenterY - (scrollViewSize.height / 2)
            scrollView.contentOffset = CGPoint(x: max(0, offsetX), y: max(0, offsetY))

            context.coordinator.hasCompletedInitialSetup = true
        }
    }
    
    func makeCoordinator() -> Coordinator {
        let hostingController = UIHostingController(rootView: content)
        hostingController.view.backgroundColor = .clear
        return Coordinator(hostingController: hostingController, parent: self)
    }
    
    // MARK: - Coordinator
    class Coordinator: NSObject, UIScrollViewDelegate {
        let hostingController: UIHostingController<Content>
        private var parent: ZoomableScrollView?
        var hasCompletedInitialSetup = false  // Track initial setup to avoid redundant layout

        init(hostingController: UIHostingController<Content>, parent: ZoomableScrollView) {
            self.hostingController = hostingController
            self.parent = parent
            super.init()
        }

        func updateParent(_ parent: ZoomableScrollView) {
            self.parent = parent
        }

        func viewForZooming(in scrollView: UIScrollView) -> UIView? {
            return hostingController.view
        }

        func scrollViewDidZoom(_ scrollView: UIScrollView) {
            parent?.zoomScale = scrollView.zoomScale
        }

        func scrollViewDidScroll(_ scrollView: UIScrollView) {
            parent?.contentOffset = scrollView.contentOffset
        }
    }
}

// MARK: - Preview
#Preview {
    struct PreviewContent: View {
        @State private var zoomScale: CGFloat = 1.0
        @State private var contentOffset: CGPoint = .zero
        
        var body: some View {
            ZoomableScrollView(
                zoomScale: $zoomScale,
                contentOffset: $contentOffset,
                initialCenterX: 500,
                initialCenterY: 500
            ) {
                Rectangle()
                    .fill(Color.blue.opacity(0.3))
                    .frame(width: 1000, height: 1000)
                    .overlay(
                        Text("Pinch to Zoom\nDrag to Pan")
                            .font(.title)
                            .multilineTextAlignment(.center)
                    )
            }
        }
    }
    
    return PreviewContent()
}
