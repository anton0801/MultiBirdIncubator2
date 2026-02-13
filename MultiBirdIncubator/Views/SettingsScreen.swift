import SwiftUI

struct SettingsScreen: View {
    @EnvironmentObject var vm: IncubatorViewModel
    let birds = ["Chicken", "Duck", "Goose", "Quail"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Select bird") {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(birds, id: \.self) { bird in
                            BirdButton(bird: bird, isSelected: vm.settings.selectedBird == bird) {
                                vm.settings.selectedBird = bird
                                let info = getBirdInfo(bird)
                                vm.settings.targetTemp = info.temp
                                vm.settings.targetHumidity = info.hum
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section("Parameters") {
                    SliderRow(title: "Temperature", value: $vm.settings.targetTemp, range: 35...40, suffix: "°C")
                    SliderRow(title: "Humidity", value: $vm.settings.targetHumidity, range: 40...85, suffix: "%")
                }
                
                Button("Save Mode") {
                    // Already saved via didSet
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.yellowBtn)
                .foregroundColor(.textBrown)
                .cornerRadius(16)
            }
            .background(Color.bg)
            .navigationTitle("Incubation Settings")
        }
    }
    
    func getBirdInfo(_ bird: String) -> (temp: Double, hum: Double) {
        switch bird {
        case "Chicken": return (37.5, 55)
        case "Duck":    return (37.0, 65)
        case "Goose":   return (37.2, 70)
        case "Quail":   return (37.8, 60)
        default:        return (37.5, 55)
        }
    }
}

#Preview {
    SettingsScreen()
        .environmentObject(IncubatorViewModel())
}

struct BirdButton: View {
    let bird: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack {
                Image(systemName: birdIcon)
                    .font(.system(size: 50))
                    .foregroundColor(isSelected ? .orangeBtn : .yellowBtn)
                Text(bird)
                    .foregroundColor(.textBrown)
            }
            .padding()
            .background(isSelected ? Color.orangeBtn.opacity(0.25) : Color.yellowBtn.opacity(0.15))
            .cornerRadius(20)
        }
    }
    
    var birdIcon: String {
        switch bird {
        case "Chicken": return "bird.fill"
        case "Duck": return "drop.fill"
        case "Goose": return "flame.fill"
        case "Quail": return "hare.fill"
        default: return "bird"
        }
    }
}

struct SliderRow: View {
    let title: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    let suffix: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .foregroundColor(.textBrown)
            HStack {
                Text("\(value, specifier: "%.1f")\(suffix)")
                Slider(value: $value, in: range)
                    .accentColor(.orangeBtn)
            }
        }
        .padding()
        .background(Color.cardCream)
        .cornerRadius(16)
    }
}
