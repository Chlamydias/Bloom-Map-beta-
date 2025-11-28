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
        scrollView.contentInsetAdjustmentBehavior = .never
        
        let hostedView = context.coordinator.hostingController.view
        hostedView?.translatesAutoresizingMaskIntoConstraints = false
        hostedView?.backgroundColor = .clear
        hostedView?.layer.masksToBounds = false  // Allow sublayers to render outside bounds
        
        if let hostedView = hostedView {
            scrollView.addSubview(hostedView)
            
            // Set up constraints to properly size the content
            NSLayoutConstraint.activate([
                hostedView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
                hostedView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
                hostedView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
                hostedView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
                // Add width and height constraints to ensure content size is properly set
                hostedView.widthAnchor.constraint(equalToConstant: Constants.Layout.mapWidth),
                hostedView.heightAnchor.constraint(equalToConstant: Constants.Layout.mapHeight)
            ])
        }
        
        return scrollView
    }
    
    func updateUIView(_ scrollView: UIScrollView, context: Context) {
        // Update hosting controller root view
        context.coordinator.hostingController.rootView = content

        // Update parent reference
        context.coordinator.updateParent(self)
<<<<<<< Updated upstream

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
=======
        
        // Clean up old constraints if needed to prevent memory leaks
        if let hostedView = context.coordinator.hostingController.view {
            // Ensure view is still in the hierarchy
            if hostedView.superview == nil {
                scrollView.addSubview(hostedView)
                hostedView.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    hostedView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
                    hostedView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
                    hostedView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
                    hostedView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
                    hostedView.widthAnchor.constraint(equalToConstant: Constants.Layout.mapWidth),
                    hostedView.heightAnchor.constraint(equalToConstant: Constants.Layout.mapHeight)
                ])
            }
            
            // Force the hosting controller to update its size
            hostedView.setNeedsLayout()
            hostedView.layoutIfNeeded()
        }
        
        // Force layout update
        scrollView.setNeedsLayout()
        scrollView.layoutIfNeeded()
        
        // Ensure content size is correct
        scrollView.contentSize = CGSize(
            width: Constants.Layout.mapWidth,
            height: Constants.Layout.mapHeight
        )
        
        // Apply saved zoom and offset
        // Use asyncAfter to prevent crashes during rapid zoom changes
        DispatchQueue.main.async {
            // Clamp values to prevent invalid states
            let clampedZoom = max(scrollView.minimumZoomScale, min(scrollView.maximumZoomScale, self.zoomScale))
            
            if self.zoomScale == Constants.Zoom.default && self.contentOffset == .zero {
                // First time setup - center on specified coordinates
                let scrollViewSize = scrollView.bounds.size
                let offsetX = self.initialCenterX - (scrollViewSize.width / 2)
                let offsetY = self.initialCenterY - (scrollViewSize.height / 2)
                scrollView.contentOffset = CGPoint(x: max(0, offsetX), y: max(0, offsetY))
            } else if abs(scrollView.zoomScale - clampedZoom) > 0.01 {
                // Only update if zoom changed significantly
                scrollView.setZoomScale(clampedZoom, animated: false)
            }
>>>>>>> Stashed changes
        }
    }
    
    func makeCoordinator() -> Coordinator {
        let hostingController = UIHostingController(rootView: content)
        hostingController.view.backgroundColor = .clear
        return Coordinator(hostingController: hostingController, parent: self)
    }
    
    static func dismantleUIView(_ scrollView: UIScrollView, coordinator: Coordinator) {
        // Clean up to prevent memory leaks
        coordinator.hostingController.view.removeFromSuperview()
        coordinator.hostingController.willMove(toParent: nil)
        coordinator.hostingController.removeFromParent()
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
            
            // Ensure content is properly centered when zoomed out smaller than viewport
            centerContentIfNeeded(in: scrollView)
        }

        func scrollViewDidScroll(_ scrollView: UIScrollView) {
            parent?.contentOffset = scrollView.contentOffset
            
            // DEBUG: Log scroll view state to help diagnose clipping issues
            #if DEBUG
            if let view = hostingController.view {
                let offset = scrollView.contentOffset
                // Only log at specific intervals to avoid spam
                if Int(offset.x) % 100 == 0 || Int(offset.y) % 100 == 0 {
                    print("📊 ScrollView State:")
                    print("  contentSize: \(scrollView.contentSize)")
                    print("  contentOffset: \(scrollView.contentOffset)")
                    print("  bounds.size: \(scrollView.bounds.size)")
                    print("  hostedView.frame: \(view.frame)")
                    print("  zoomScale: \(scrollView.zoomScale)")
                }
            }
            #endif
        }
        
        /// Centers the content if it's smaller than the scroll view bounds
        private func centerContentIfNeeded(in scrollView: UIScrollView) {
            guard let view = hostingController.view else { return }
            
            let boundsSize = scrollView.bounds.size
            var contentsFrame = view.frame
            
            if contentsFrame.size.width < boundsSize.width {
                contentsFrame.origin.x = (boundsSize.width - contentsFrame.size.width) / 2
            } else {
                contentsFrame.origin.x = 0
            }
            
            if contentsFrame.size.height < boundsSize.height {
                contentsFrame.origin.y = (boundsSize.height - contentsFrame.size.height) / 2
            } else {
                contentsFrame.origin.y = 0
            }
            
            view.frame = contentsFrame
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
