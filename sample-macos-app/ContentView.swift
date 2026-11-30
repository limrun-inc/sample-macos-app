import SwiftUI

struct ContentView: View {
    @State private var name = ""
    @State private var greeting = Greeter.greeting(for: "")
    @FocusState private var nameFocused: Bool

    var body: some View {
        VStack(spacing: 28) {
            Image("Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 220)
                .padding(.bottom, 12)
                .accessibilityLabel("Limrun")

            VStack(spacing: 8) {
                Text(greeting)
                    .font(.largeTitle.bold())
                    .accessibilityIdentifier("greeting")
                Text("Type your name and click Say hello.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .multilineTextAlignment(.center)

            VStack(spacing: 12) {
                TextField("Your name", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .controlSize(.large)
                    .focused($nameFocused)
                    .autocorrectionDisabled()
                    .onSubmit(greet)
                    .accessibilityIdentifier("nameField")
                Button(action: greet) {
                    Text("Say hello")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .keyboardShortcut(.defaultAction)
                .accessibilityIdentifier("greetButton")
            }
        }
        .padding(32)
        .frame(minWidth: 420, maxWidth: 480, minHeight: 460)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .animation(.snappy, value: greeting)
    }

    // The log line lets the docs show that app output is readable from the
    // Mac, next to the change on screen.
    private func greet() {
        greeting = Greeter.greeting(for: name)
        nameFocused = false
        print("[sample] greeted \(Greeter.recipient(for: name))")
    }
}

#Preview {
    ContentView()
}
