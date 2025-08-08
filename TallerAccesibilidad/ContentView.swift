import SwiftUI

struct TaskItem: Identifiable{
    let id: UUID = UUID()
    var text: String
    var checked: Bool = false
}

struct ContentView: View {
    @State private var taskText: String = ""
    @State private var taskItems: [TaskItem] = [
        TaskItem(text: "Comprar Leche"),
        TaskItem(text: "Llamar al médico")
    ]

    var body: some View {
        VStack {
            Text("Lista")
                .font(.custom("Zapfino", size: 40))
                .foregroundColor(.black)
                .padding()

            HStack {
                TextField("Escribe aquí", text: $taskText)
                    .border(Color.black)
                    .frame(height: 44)
                    .background(Color.black)

                Button(action: {
                    if !taskText.isEmpty {
                        taskItems.append(TaskItem(text: taskText))
                        taskText = ""
                    }
                }) {
                    Text(" + ")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.gray)
                }
                .buttonStyle(PlainButtonStyle())
            }
            .padding()

            List {
                ForEach($taskItems) { $task in
                    Button {
                        task.checked.toggle()
                    } label: {
                        if task.checked {
                            Text(task.text)
                        } else{
                            Text(task.text).foregroundColor(Color.red)
                        }
                    }
                    
                }
            }
        }
        .background(Color.yellow.edgesIgnoringSafeArea(.all))
    }
}

#Preview {
    ContentView()
}
