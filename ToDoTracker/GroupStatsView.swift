

import SwiftUI

struct GroupStatsView: View {
    var tasks: [TaskItem]
    var completedCount: Int { tasks.filter {$0.isCompleted}.count}
    var progress: Double { tasks.isEmpty ? 0 : Double(completedCount) / Double(tasks.count)} //Percentage
    
    var body: some View {
        HStack{
            ZStack{
                Circle()
                    .stroke(lineWidth: 10)
                    .opacity(0.3)
                    .foregroundColor(.blue)
                    .accessibilityIdentifier("circle_groupStats")
                    .accessibilityIdentifier("Localization3")
                
                Circle()
                    .trim(from: 0.0, to: progress)
                    .stroke(style: StrokeStyle(lineWidth: 10))
                    .foregroundColor(.blue)
                    .rotationEffect(.degrees(-90))
                
                Text("\(Int(progress * 100))%")
                    .font(.caption)
                    .bold()
                    .accessibilityIdentifier("progress_text")
                
//                .accessibilityIdentifier("Localization")
        }
            .frame(width: 60, height: 60)
            .padding()
            
            VStack(alignment: .leading){
                Text("Task Progress")
                    .accessibilityIdentifier("TaskGroupTitle")
                Text("\(completedCount) / \(tasks.count) Completed")
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
    }
}
