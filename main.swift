import SwiftUI
import Collections
import DequeModule



struct LIFO {
    var Stack = Deque<String>()
    
    mutating func insert(_ value: String){
        Stack.append(value)
    }
    mutating func undo(){
        if let undoneValue = Stack.popLast() {
            print("Popped value: \(undoneValue)")
        }
    }
}


struct ContentView: View {
    @State private var cmdZ = LIFO()
    @State private var input = ""
    
    var body: some View {
        VStack {
            Text("\(cmdZ.Stack.joined(separator: "\n" ))")
                .lineLimit(nil)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .maximum(300, 300), alignment: .leading)
            ZStack(alignment:  .topLeading){
                Text("Add text input:")
                    .padding(.leading)
                    .padding(.bottom)
                TextEditor(text: $input)
                    .frame(height: 100)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                    .scrollContentBackground(.hidden)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    .padding()
            }
            HStack{
            Button("Enter") {
                    cmdZ.insert(input)
                    input = ""
                }
            Button("Undo") {
                    cmdZ.undo()
                }
            }
        }
        .padding()
        
        
    }
}

#Preview {
    ContentView()
}
