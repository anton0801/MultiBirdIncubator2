import SwiftUI

struct MainScreen: View {
    @EnvironmentObject var vm: IncubatorViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    VStack(spacing: 12) {
                        Text(vm.settings.selectedBird)
                            .font(.largeTitle.bold())
                            .foregroundColor(.textBrown)
                        
                        Text("Day \(vm.settings.currentDay) of \(vm.settings.totalDays)")
                            .font(.title2)
                            .foregroundColor(.textLight)
                        
                        ZStack {
                            Circle().stroke(Color.cardCream, lineWidth: 24)
                            Circle()
                                .trim(from: 0, to: vm.settings.progress)
                                .stroke(AngularGradient(colors: [.orangeBtn, .yellowBtn, .gloss], center: .center),
                                        style: StrokeStyle(lineWidth: 24, lineCap: .round))
                                .rotationEffect(.degrees(-90))
                            Text("\(Int(vm.settings.progress * 100))%")
                                .font(.system(size: 64, weight: .bold))
                                .foregroundColor(.textBrown)
                        }
                        .frame(width: 240, height: 240)
                    }
                    .padding(30)
                    .background(RoundedRectangle(cornerRadius: 28).fill(Color.yellowBtn).overlay(LinearGradient(colors: [.clear, .gloss], startPoint: .top, endPoint: .bottom).opacity(0.6)))
                    .shadow(radius: 10)
                    
                    InfoCard(title: "Temperature", value: "\(vm.settings.targetTemp.format(digits: 1))°C")
                    InfoCard(title: "Humidity", value: "\(vm.settings.targetHumidity.format(digits: 0))%")
                    InfoCard(title: "Turnover", value: vm.settings.autoTurnover ? "Automatic" : "Manual")
                    
                    HStack(spacing: 20) {
                        NavigationLink(destination: SettingsScreen()) {
                            GlossyButton(title: "Change Settings", color: .orangeBtn)
                        }
                        NavigationLink(destination: HistoryScreen()) {
                            GlossyButton(title: "Batch History", color: .yellowBtn)
                        }
                    }
                }
                .padding()
            }
            .background(Color.bg.ignoresSafeArea())
            .navigationTitle("Multi Bird Incubator")
        }
    }
}

#Preview {
    MainScreen()
        .environmentObject(IncubatorViewModel())
}

struct GlossyButton: View {
    let title: String
    let color: Color
    
    var body: some View {
        Text(title)
            .font(.headline)
            .foregroundColor(Color.textBrown)
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 22)
                    .fill(color)
                    .overlay(
                        LinearGradient(colors: [.clear, .gloss.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
            )
            .shadow(radius: 8)
    }
}

struct InfoCard: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.title3.bold())
                .foregroundColor(.textBrown)
            Spacer()
            Text(value)
                .font(.title2)
                .foregroundColor(.textLight)
        }
        .padding(20)
        .background(Color.cardSand)
        .cornerRadius(18)
        .shadow(radius: 4)
    }
}
