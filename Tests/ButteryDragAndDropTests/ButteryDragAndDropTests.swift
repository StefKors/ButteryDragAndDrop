import Testing
import SwiftUI
@testable import ButteryDragAndDrop

@Test func dragStateInactiveProperties() {
    let state = DragState.inactive
    #expect(state.translation == .zero)
    #expect(state.isActive == false)
    #expect(state.isDragging == false)
}

@Test func dragStatePressingProperties() {
    let state = DragState.pressing
    #expect(state.translation == .zero)
    #expect(state.isActive == true)
    #expect(state.isDragging == false)
}

@Test func dragStateDraggingProperties() {
    let translation = CGSize(width: 100, height: 50)
    let state = DragState.dragging(translation: translation)
    #expect(state.translation == translation)
    #expect(state.isActive == true)
    #expect(state.isDragging == true)
}

@Test func dragStateDraggingZeroTranslation() {
    let state = DragState.dragging(translation: .zero)
    #expect(state.translation == .zero)
    #expect(state.isDragging == true)
}

@Test func butteryDragModifierCanBeCreated() {
    let modifier = ButteryDragModifier()
    #expect(modifier.minimumPressDuration == 0.5)
}

@Test func butteryDragModifierCustomDuration() {
    let modifier = ButteryDragModifier(minimumPressDuration: 1.0)
    #expect(modifier.minimumPressDuration == 1.0)
}
