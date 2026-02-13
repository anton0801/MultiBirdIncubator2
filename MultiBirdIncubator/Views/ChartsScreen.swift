import SwiftUI

struct ChartsScreen: View {
    @EnvironmentObject var vm: IncubatorViewModel
    @State private var filter: String = "All"
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Text("Temperature Chart")
                    .font(.title2.bold())
                    .foregroundColor(.textBrown)
                
                Rectangle()
                    .fill(Color.cardCream)
                    .frame(height: 200)
                    .overlay(
                        Path { path in
                            path.move(to: CGPoint(x: 30, y: 150))
                            path.addCurve(to: CGPoint(x: 350, y: 80), control1: CGPoint(x: 150, y: 180), control2: CGPoint(x: 250, y: 50))
                        }
                        .stroke(Color.orangeBtn, lineWidth: 6)
                    )
                
                Text("Humidity Chart")
                    .font(.title2.bold())
                    .foregroundColor(.textBrown)
                
                Rectangle()
                    .fill(Color.cardCream)
                    .frame(height: 200)
                    .overlay(
                        Path { path in
                            path.move(to: CGPoint(x: 30, y: 100))
                            path.addCurve(to: CGPoint(x: 350, y: 120), control1: CGPoint(x: 120, y: 50), control2: CGPoint(x: 280, y: 180))
                        }
                        .stroke(Color.orangeBtn.opacity(0.7), lineWidth: 6)
                    )
                
                HStack(spacing: 12) {
                    FilterButton(title: "Day", active: filter == "Day") { filter = "Day" }
                    FilterButton(title: "Week", active: filter == "Week") { filter = "Week" }
                    FilterButton(title: "All", active: filter == "All") { filter = "All" }
                }
            }
            .padding()
            .background(Color.bg.ignoresSafeArea())
            .navigationTitle("Charts")
        }
    }
}

#Preview {
    ChartsScreen()
        .environmentObject(IncubatorViewModel())
}

struct FilterButton: View {
    let title: String
    let active: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .padding(.horizontal, 24)
                .padding(.vertical, 10)
                .background(active ? Color.orangeBtn : Color.cardCream)
                .foregroundColor(active ? .white : .textBrown)
                .cornerRadius(20)
        }
    }
}
