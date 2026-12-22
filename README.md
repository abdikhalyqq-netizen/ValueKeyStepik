# ValueKey in Flutter

Three small screens that show how `ValueKey` works in Flutter.
I made it for the lesson about Keys in the Flutter course on Stepik.

I followed the lesson, changed the colors, and used AI to understand how keys work and to fix errors.

## Screens

1. **ValueKey 1:** two animated texts. When you press the button, the counter grows.
   The text **with a key** (`ValueKey(counter)`) plays the animation again, because Flutter sees a new widget.
   The text **without a key** keeps its old state, so nothing happens.
2. **ValueKey 2:** two text fields. When you delete the e-mail field, the username field keeps its text,
   because each field has its own key (`ValueKey(MyObject('email'))`). `MyObject` overrides `==` and `hashCode`,
   so two objects with the same string count as the same key.
3. **ValueKey 3:** a list of 100 items that you can reorder by dragging (`ReorderableListView`).
   Each card has a `ValueKey`, so the text you typed moves together with its card.

## What I learned

- Flutter matches widgets by type and position, and a key changes that
- When a new key makes Flutter rebuild a widget and its state
- Why a custom key object needs `==` and `hashCode`
- `AnimationController`, `ScaleTransition` and `dispose()`
- `Navigator.push` and `Navigator.pop`
- `ReorderableListView.builder` and `onReorder`
