import SwiftUI

struct TimersScreen: View {
    @EnvironmentObject var vm: IncubatorViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 30) {
                    RoundedRectangle(cornerRadius: 30)
                        .fill(Color.cardSand)
                        .frame(height: 160)
                        .overlay(
                            Image(systemName: "arkit")
                                .font(.system(size: 100))
                                .foregroundColor(.orangeBtn)
                        )
                    
                    ZStack {
                        Circle().stroke(Color.cardCream, lineWidth: 20)
                        Circle()
                            .trim(from: 0, to: 0.75)
                            .stroke(Color.orangeBtn, lineWidth: 20)
                            .rotationEffect(.degrees(-90))
                        Text("\(Int(vm.settings.turnoverInterval)) hrs")
                            .font(.system(size: 60, weight: .bold))
                            .foregroundColor(.textBrown)
                    }
                    .frame(width: 200)
                    
                    Toggle("Auto Notifications", isOn: $vm.settings.notificationsOn)
                        .toggleStyle(SwitchToggleStyle(tint: .orangeBtn))
                        .padding()
                        .background(Color.cardCream)
                        .cornerRadius(16)
                    
                    Toggle("Humidity Reminders", isOn: $vm.settings.humidityReminderOn)
                        .toggleStyle(SwitchToggleStyle(tint: .orangeBtn))
                        .padding()
                        .background(Color.cardCream)
                        .cornerRadius(16)
                    
                    VStack(alignment: .leading) {
                        Text("Turnover Frequency (hours)")
                            .font(.headline)
                            .foregroundColor(.textBrown)
                        Slider(value: $vm.settings.turnoverInterval, in: 1...24, step: 1)
                            .accentColor(.orangeBtn)
                    }
                    .padding()
                    .background(Color.cardCream)
                    .cornerRadius(16)
                    
                    GlossyButton(title: "Add Reminder", color: .orangeBtn)
                }
                .padding()
            }
            .background(Color.bg.ignoresSafeArea())
            .navigationTitle("Timers & Reminders")
        }
    }
}

#Preview {
    TimersScreen()
        .environmentObject(IncubatorViewModel())
}
