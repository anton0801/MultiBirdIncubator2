import SwiftUI

struct HistoryScreen: View {
    @EnvironmentObject var vm: IncubatorViewModel
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.batches) { batch in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(batch.bird)
                                .font(.headline)
                                .foregroundColor(.textBrown)
                            Spacer()
                            Image(systemName: batch.success ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundColor(batch.success ? .success : .warning)
                        }
                        Text("Started: \(batch.startDate, format: .dateTime.day().month().year())")
                            .font(.subheadline)
                            .foregroundColor(.textLight)
                        Text("Result: \(batch.success ? "Success" : "Failed")")
                            .font(.subheadline)
                            .foregroundColor(.textLight)
                    }
                    .padding()
                    .background(Color.cardCream)
                    .cornerRadius(16)
                }
            }
            .navigationTitle("Batch History")
            .toolbar {
                Button("New Batch") {
                    vm.startNewBatch()
                }
                .foregroundColor(.textBrown)
                .padding(12)
                .background(Color.yellowBtn)
                .cornerRadius(16)
            }
        }
    }
}

#Preview {
    HistoryScreen()
        .environmentObject(IncubatorViewModel())
}
