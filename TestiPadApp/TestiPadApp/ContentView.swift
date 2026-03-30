import SwiftUI

struct ContentView: View {
    @State private var tapCount = 0
    @State private var backgroundColor = Color.blue.opacity(0.1)

    var body: some View {
        NavigationStack {
            VStack(spacing: 40) {
                Spacer()

                Image(systemName: "ipad.landscape")
                    .font(.system(size: 100))
                    .foregroundStyle(.blue)

                Text("Hello, iPad!")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("You've tapped \(tapCount) times")
                    .font(.title2)
                    .foregroundStyle(.secondary)

                Button(action: {
                    tapCount += 1
                    backgroundColor = [
                        Color.blue.opacity(0.1),
                        Color.green.opacity(0.1),
                        Color.orange.opacity(0.1),
                        Color.purple.opacity(0.1),
                        Color.pink.opacity(0.1)
                    ][tapCount % 5]
                }) {
                    Text("Tap Me!")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .frame(width: 200, height: 60)
                        .background(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(backgroundColor.animation(.easeInOut))
            .navigationTitle("Test iPad App")
        }
    }
}

#Preview {
    ContentView()
}
