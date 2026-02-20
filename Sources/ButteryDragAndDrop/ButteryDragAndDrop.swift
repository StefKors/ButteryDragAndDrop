import SwiftUI

/// Represents the current state of a long-press-then-drag gesture.
public enum DragState: Sendable {
    case inactive
    case pressing
    case dragging(translation: CGSize)

    /// The current drag translation, or `.zero` if not actively dragging.
    public var translation: CGSize {
        switch self {
        case .inactive, .pressing:
            return .zero
        case .dragging(let translation):
            return translation
        }
    }

    /// Whether the gesture is active (pressing or dragging).
    public var isActive: Bool {
        switch self {
        case .inactive:
            return false
        case .pressing, .dragging:
            return true
        }
    }

    /// Whether the gesture is in the dragging phase specifically.
    public var isDragging: Bool {
        switch self {
        case .inactive, .pressing:
            return false
        case .dragging:
            return true
        }
    }
}

/// A view modifier that adds a long-press-then-drag gesture to any view.
///
/// The gesture requires a long press before dragging begins, providing a
/// "buttery" feel that prevents accidental drags. The modifier applies
/// translation offset, z-index elevation, and shadow effects during the drag.
public struct ButteryDragModifier: ViewModifier {
    public var minimumPressDuration: Double
    public var onDragChanged: ((DragState) -> Void)?
    public var onDragEnded: ((CGSize) -> Void)?

    @GestureState private var dragState = DragState.inactive
    @State private var viewState = CGSize.zero

    public init(
        minimumPressDuration: Double = 0.5,
        onDragChanged: ((DragState) -> Void)? = nil,
        onDragEnded: ((CGSize) -> Void)? = nil
    ) {
        self.minimumPressDuration = minimumPressDuration
        self.onDragChanged = onDragChanged
        self.onDragEnded = onDragEnded
    }

    public func body(content: Content) -> some View {
        let longPressDrag = LongPressGesture(minimumDuration: minimumPressDuration)
            .sequenced(before: DragGesture())
            .updating($dragState) { value, state, transaction in
                switch value {
                case .first(true):
                    state = .pressing
                case .second(true, let drag):
                    state = .dragging(translation: drag?.translation ?? .zero)
                default:
                    state = .inactive
                }
            }
            .onEnded { value in
                guard case .second(true, let drag?) = value else { return }
                self.viewState.width += drag.translation.width
                self.viewState.height += drag.translation.height
                self.onDragEnded?(drag.translation)
            }

        content
            .offset(
                x: viewState.width + dragState.translation.width,
                y: viewState.height + dragState.translation.height
            )
            .zIndex(dragState.isDragging ? 10 : 0)
            .shadow(radius: dragState.isActive ? 8 : 0)
            .gesture(longPressDrag)
            .onChange(of: dragState.isDragging) {
                onDragChanged?(dragState)
            }
    }
}

extension View {
    /// Adds a long-press-then-drag gesture to the view.
    ///
    /// - Parameters:
    ///   - minimumPressDuration: How long the user must press before dragging begins.
    ///   - onDragChanged: Called when the drag state changes.
    ///   - onDragEnded: Called with the final translation when the drag ends.
    public func butteryDrag(
        minimumPressDuration: Double = 0.5,
        onDragChanged: ((DragState) -> Void)? = nil,
        onDragEnded: ((CGSize) -> Void)? = nil
    ) -> some View {
        modifier(ButteryDragModifier(
            minimumPressDuration: minimumPressDuration,
            onDragChanged: onDragChanged,
            onDragEnded: onDragEnded
        ))
    }
}
