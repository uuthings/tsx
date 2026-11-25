import SwiftUI

/// Apply to clickable controls only. Native text, resize and scroll cursors keep
/// their own semantics; SwiftUI owns cursor lifetime across dismissal/disable.
struct TranslateXControlCursor: ViewModifier {
    @Environment(\.translateXTheme) private var theme
    @Environment(\.isEnabled) private var enabled

    func body(content: Content) -> some View {
        content.pointerStyle(enabled && theme.hoverCursor == .pointingHand ? .link : .default)
    }
}

extension View {
    func translateXControlCursor() -> some View { modifier(TranslateXControlCursor()) }
}

/// Shared icon treatment: strong available actions, quiet disabled actions,
/// and a small rounded square that never appears on a disabled control.
struct TranslateXIconButtonStyle: ButtonStyle {
    var overlaysEditorText = false
    @Environment(\.translateXTheme) private var theme
    @Environment(\.isEnabled) private var enabled
    @Environment(\.isFocused) private var focused
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var hovered = false

    func makeBody(configuration: Configuration) -> some View {
        let shape = RoundedRectangle(cornerRadius: 6, style: .continuous)
        let emphasized = hovered || focused || configuration.isPressed || theme.increaseContrast || theme.reduceTransparency
        configuration.label
            .foregroundStyle(enabled ? theme.ink : theme.disabledInk)
            .background {
                shape
                    .fill(theme.ink.opacity(enabled && (hovered || configuration.isPressed)
                                           ? (configuration.isPressed ? 0.12 : 0.06) : 0))
            }
            .background { if overlaysEditorText { shape.fill(theme.card) } }
            .overlay { if overlaysEditorText { shape.strokeBorder(theme.divider, lineWidth: 0.75).allowsHitTesting(false) } }
            .opacity(overlaysEditorText && !emphasized ? 0.35 : 1)
            .contentShape(shape)
            .onHover { hovered = $0 }
            .animation(reduceMotion ? nil : .easeOut(duration: 0.12), value: hovered && enabled)
            .translateXControlCursor()
    }
}

/// Lightweight feedback for controls whose label already defines its geometry.
/// It never scales the label, so pointer and keyboard interaction cannot move it.
struct TranslateXHoverButtonStyle: ButtonStyle {
    var radius: CGFloat = 7
    @Environment(\.translateXTheme) private var theme
    @Environment(\.isEnabled) private var enabled
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var hovered = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .overlay {
                RoundedRectangle(cornerRadius: radius)
                    .fill(theme.accent.opacity(enabled && (hovered || configuration.isPressed)
                                               ? (configuration.isPressed ? 0.16 : 0.08) : 0))
                    .allowsHitTesting(false)
            }
            .contentShape(RoundedRectangle(cornerRadius: radius))
            .onHover { hovered = $0 }
            .animation(reduceMotion ? nil : .easeOut(duration: 0.12), value: hovered && enabled)
            .translateXControlCursor()
    }
}

/// Fixed geometry from the approved settings design, with native toggle semantics.
struct TranslateXSwitchStyle: ToggleStyle {
    @Environment(\.translateXTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var enabled

    func makeBody(configuration: Configuration) -> some View {
        Button { configuration.isOn.toggle() } label: {
            Capsule()
                .fill(configuration.isOn ? theme.accent : theme.muted.opacity(0.30))
                .overlay(alignment: configuration.isOn ? .trailing : .leading) {
                    Circle().fill(.white)
                        .shadow(color: .black.opacity(0.20), radius: 1, y: 1)
                        .frame(width: 17, height: 17)
                        .padding(2)
                }
                .frame(width: 36, height: 21)
                .frame(height: 30)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .opacity(enabled ? 1 : 0.45)
        .translateXControlCursor()
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.15), value: configuration.isOn)
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }.toggleStyle(.switch)
        }
    }
}

/// Text actions keep a transparent surface in every interaction state.
struct TranslateXTextButtonStyle: ButtonStyle {
    var destructive = false
    @Environment(\.translateXTheme) private var theme
    @Environment(\.isEnabled) private var enabled
    @State private var hovered = false
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(destructive ? Color.red.opacity(hovered ? 0.75 : 1) : (hovered ? theme.accent.opacity(0.75) : theme.accent))
            .opacity(enabled ? (configuration.isPressed ? 0.6 : 1) : 0.4)
            .contentShape(Rectangle())
            .onHover { hovered = $0 }
            .translateXControlCursor()
    }
}
