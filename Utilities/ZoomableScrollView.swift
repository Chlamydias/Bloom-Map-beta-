//
//  ZoomableScrollView.swift
//  Bloom Map
//
//  Created by Vincent Gonska on 10/22/25.
//


import SwiftUI

// MARK: - Zoomable Scroll View
struct ZoomableScrollView<Content: View>: UIViewRepresentable {
    let content: Content
    @Binding var zoomScale: CGFloat
    @Binding var contentOffset: CGPoint
    let initialCenterX: CGFloat
    let initialCenterY: CGFloat
    
    init(zoomScale: Binding<CGFloat>, contentOffset: Binding<CGPoint>, initialCenterX: CGFloat, initialCenterY: CGFloat, @ViewBuilder content: () -> Content) {
        self.content = content()
        self._zoomScale = zoomScale
        self._contentOffset = contentOffset
        self.initialCenterX = initialCenterX
        self.initialCenterY = initialCenterY
    }
    
    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.delegate = context.coordinator
        scrollView.minimumZoomScale = 0.25
        scrollView.maximumZoomScale = 5.0
        scrollView.bouncesZoom = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.showsVerticalScrollIndicator = false
        scrollView.backgroundColor = .clear
        scrollView.clipsToBounds = true
        
        let hostedView = context.coordinator.hostingController.view!
        hostedView.translatesAutoresizingMaskIntoConstraints = false
        hostedView.backgroundColor = .clear
        scrollView.addSubview(hostedView)
        
        NSLayoutConstraint.activate([
            hostedView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            hostedView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            hostedView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            hostedView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor)
        ])
        
        return scrollView
    }
    
    func updateUIView(_ scrollView: UIScrollView, context: Context) {
        context.coordinator.hostingController.rootView = content
        context.coordinator.parent = self
        
        // Force layout update
        scrollView.setNeedsLayout()
        scrollView.layoutIfNeeded()
        
        // Apply saved zoom and offset after a brief delay to ensure layout is complete
        DispatchQueue.main.async {
            if zoomScale == 1.0 && contentOffset == .zero {
                // First time setup - center on specified coordinates
                let scrollViewSize = scrollView.bounds.size
                let offsetX = initialCenterX - (scrollViewSize.width / 2)
                let offsetY = initialCenterY - (scrollViewSize.height / 2)
                scrollView.contentOffset = CGPoint(x: max(0, offsetX), y: max(0, offsetY))
            } else {
                // Restore saved position
                scrollView.zoomScale = zoomScale
                scrollView.contentOffset = contentOffset
            }
        }
    }
    
    func makeCoordinator() -> Coordinator {
        let hostingController = UIHostingController(rootView: content)
        hostingController.view.backgroundColor = .clear
        return Coordinator(hostingController: hostingController, parent: self)
    }
    
    class Coordinator: NSObject, UIScrollViewDelegate {
        var hostingController: UIHostingController<Content>
        var parent: ZoomableScrollView
        
        init(hostingController: UIHostingController<Content>, parent: ZoomableScrollView) {
            self.hostingController = hostingController
            self.parent = parent
        }
        
        func viewForZooming(in scrollView: UIScrollView) -> UIView? {
            return hostingController.view
        }
        
        func scrollViewDidZoom(_ scrollView: UIScrollView) {
            parent.zoomScale = scrollView.zoomScale
        }
        
        func scrollViewDidScroll(_ scrollView: UIScrollView) {
            parent.contentOffset = scrollView.contentOffset
        }
    }
}