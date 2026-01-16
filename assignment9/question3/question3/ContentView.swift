import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            OrderView()
        }
    }
}

struct OrderView: View {
    @State private var selectedPizza = "Supreme"
    @State private var selectedSize = 0
    @State private var quantity = 1
    @State private var deliveryAddress = ""
    @State private var showConfirmation = false
    
    let pizzaTypes = ["Supreme", "MeatLover", "Pepperoni", "Hawaiian", "Bacon Cheeseburger"]
    let sizes = ["Small", "Medium", "Large"]
    
    var body: some View {
        Form {
            Section(header: Text("Pizza Selection")) {
                Picker("Pizza Type", selection: $selectedPizza) {
                    ForEach(pizzaTypes, id: \.self) { pizza in
                        Text(pizza).tag(pizza)
                    }
                }
            }
            
            Section(header: Text("Size")) {
                Picker("Size", selection: $selectedSize) {
                    ForEach(0..<sizes.count, id: \.self) { index in
                        Text(sizes[index]).tag(index)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
            }
            
            Section(header: Text("Quantity")) {
                Stepper(value: $quantity, in: 0...5) {
                    Text("Quantity: \(quantity)")
                }
            }
            
            Section(header: Text("Delivery Information")) {
                TextField("Enter delivery address", text: $deliveryAddress)
            }
            
            Section {
                Button(action: {
                    if !deliveryAddress.isEmpty {
                        showConfirmation = true
                    }
                }) {
                    Text("Submit Order")
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                }
                .disabled(deliveryAddress.isEmpty)
            }
        }
        .navigationTitle("Pizza Order")
        .sheet(isPresented: $showConfirmation) {
            ConfirmationView(
                pizzaType: selectedPizza,
                size: sizes[selectedSize],
                quantity: quantity,
                address: deliveryAddress
            )
        }
    }
}

struct ConfirmationView: View {
    let pizzaType: String
    let size: String
    let quantity: Int
    let address: String
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.green)
                
                Text("Order Confirmed!")
                    .font(.title)
                    .fontWeight(.bold)
                
                VStack(alignment: .leading, spacing: 15) {
                    OrderDetailRow(label: "Pizza Type", value: pizzaType)
                    OrderDetailRow(label: "Size", value: size)
                    OrderDetailRow(label: "Quantity", value: "\(quantity)")
                    OrderDetailRow(label: "Delivery Address", value: address)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                Spacer()
                
                Button(action: {
                    dismiss()
                }) {
                    Text("Done")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }
            .padding()
            .navigationTitle("Order Confirmation")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct OrderDetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label + ":")
                .fontWeight(.semibold)
            Spacer()
            Text(value)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    ContentView()
}
