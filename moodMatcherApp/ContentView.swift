import SwiftUI

struct ContentView: View {
    @State private var mood = "😊 Happy"
    
    let moods = ["😊 Happy", "😐 Meh", "😢 Sad", "😡 Angry"]
    
    var moodMessage: String {
        if mood.contains("Happy") {
            return "That's great! Keep spreading the joy. 🌈"
        } else if mood.contains("Meh") {
            return "It's okay to have off days. Take it easy. 🌤️"
        } else if mood.contains("Sad") {
            return "Sending you good vibes. You're not alone. 💛"
        } else if mood.contains("Angry") {
            return "Take a deep breath. You’ve got this. 🧘"
        } else {
            return "How are you really feeling?"
        }
    }

    var body: some View {
        VStack(spacing: 25) {
            Text("🧠 Mood Matcher")
                .font(.title)
                .bold()
            
            Picker("Your Mood", selection: $mood) {
                ForEach(moods, id: \.self) { mood in
                    Text(mood)
                }
            }
            .pickerStyle(SegmentedPickerStyle())

            Text(moodMessage)
                .font(.title2)
                .padding()
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
