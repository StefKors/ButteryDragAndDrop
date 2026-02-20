<p align="center">
<h1 align="center">ButteryDragAndDrop</h1>
</p>

#### Supported Platforms
<img src="https://stefkors.com/api/platform/index.svg?os=macos,ios" />

A SwiftUI long-press-then-drag gesture modifier. Requires a hold before dragging begins, preventing accidental drags and giving interactions a smooth, intentional feel.

## Install

Add to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/StefKors/ButteryDragAndDrop.git", from: "1.0.0")
]
```

## Usage

```swift
import ButteryDragAndDrop

struct DraggableCard: View {
    var body: some View {
        Text("Hold and drag me")
            .padding()
            .background(.blue, in: .rect(cornerRadius: 12))
            .butteryDrag(
                minimumPressDuration: 0.5,
                onDragEnded: { translation in
                    print("Dragged by \(translation)")
                }
            )
    }
}
```

### DragState

The `DragState` enum tracks the gesture lifecycle:

| Case | `isActive` | `isDragging` | `translation` |
|------|-----------|-------------|---------------|
| `.inactive` | `false` | `false` | `.zero` |
| `.pressing` | `true` | `false` | `.zero` |
| `.dragging(translation:)` | `true` | `true` | The current offset |

## License

MIT
