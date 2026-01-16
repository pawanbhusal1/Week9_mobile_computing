import SwiftUI
import UIKit

struct UnitPickerView: UIViewRepresentable {
    @Binding var selectedUnit: String
    
    let units = [
        "Mobile Apps Development",
        "Computer Graphics",
        "Technologies for Web Development",
        "Object Oriented Analysis",
        "Programming Techniques",
        "Computer Networking"
    ]
    
    func makeUIView(context: Context) -> UIPickerView {
        let picker = UIPickerView()
        picker.delegate = context.coordinator
        picker.dataSource = context.coordinator
        return picker
    }
    
    func updateUIView(_ uiView: UIPickerView, context: Context) {
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIPickerViewDelegate, UIPickerViewDataSource {
        var parent: UnitPickerView
        
        init(_ parent: UnitPickerView) {
            self.parent = parent
        }
        
        func numberOfComponents(in pickerView: UIPickerView) -> Int {
            return 1
        }
        
        func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
            return parent.units.count
        }
        
        func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
            return parent.units[row]
        }
        
        func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
            parent.selectedUnit = parent.units[row]
        }
    }
}

struct DatePickerView: UIViewRepresentable {
    @Binding var selectedDate: Date
    
    func makeUIView(context: Context) -> UIDatePicker {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .wheels
        datePicker.addTarget(context.coordinator, action: #selector(Coordinator.dateChanged(_:)), for: .valueChanged)
        return datePicker
    }
    
    func updateUIView(_ uiView: UIDatePicker, context: Context) {
        uiView.date = selectedDate
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject {
        var parent: DatePickerView
        
        init(_ parent: DatePickerView) {
            self.parent = parent
        }
        
        @objc func dateChanged(_ sender: UIDatePicker) {
            parent.selectedDate = sender.date
        }
    }
}

struct ContentView: View {
    @State private var selectedUnit: String = "Mobile Apps Development"
    @State private var selectedDate: Date = Date()
    @State private var displayedUnit: String = ""
    @State private var displayedDate: String = ""
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Select a Unit")
                .font(.title)
                .fontWeight(.bold)
                .padding(.top)
            
            UnitPickerView(selectedUnit: $selectedUnit)
                .frame(height: 150)
                .padding()
            
            Text("Select a Date")
                .font(.title)
                .fontWeight(.bold)
            
            DatePickerView(selectedDate: $selectedDate)
                .frame(height: 200)
                .padding()
            
            Button(action: {
                displayedUnit = selectedUnit
                let formatter = DateFormatter()
                formatter.dateStyle = .medium
                formatter.timeStyle = .none
                displayedDate = formatter.string(from: selectedDate)
            }) {
                Text("Submit")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            
            if !displayedUnit.isEmpty && !displayedDate.isEmpty {
                VStack(spacing: 15) {
                    VStack(spacing: 10) {
                        Text("Selected Unit:")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Text(displayedUnit)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.center)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                    }
                    
                    VStack(spacing: 10) {
                        Text("Selected Date:")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Text(displayedDate)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.center)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
