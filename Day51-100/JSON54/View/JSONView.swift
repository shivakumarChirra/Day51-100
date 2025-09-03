//
//  ContentView.swift
//  json
//
//  Created by Netaxis on 21/08/25.
//



import SwiftUI
import CoreData


struct JSONView: View {
    @Environment(\.managedObjectContext) private var viewContext

    @FetchRequest(sortDescriptors: [],animation: .default)
    private var users: FetchedResults<Entity>

    @State private var name = ""
    @State private var age = ""
    @State private var jobRole = ""

    @State private var jsonOutput: String = ""
    @State private var showJSON = false

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                TextField("Enter name", text: $name)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                TextField("Enter age", text: $age)
                    .keyboardType(.numberPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                TextField("Enter job role", text: $jobRole)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                Button("Submit") {
                    if let ageInt = Int16(age) {
                        addUser(name: name, age: ageInt, jobRole: jobRole)
                        name = ""
                        age = ""
                        jobRole = ""
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)

                Button("Show JSON Output") {
                    jsonOutput = generateJSONOutput()
                    showJSON.toggle()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)

                Divider()

                List {
                    ForEach(users) { user in
                        VStack(alignment: .leading) {
                            Text(user.name ?? "Unknown").font(.headline)
                            Text("Age: \(user.age)")
                            Text("Role: \(user.jobRole ?? "")")
                        }
                    }
                }

                if showJSON {
                    ScrollView {
                        Text(jsonOutput)
                            .font(.system(.body, design: .monospaced))
                            .padding()
                            .background(Color(white: 0.95))
                            .cornerRadius(8)
                            .frame(maxHeight: 300)
                    }
                    .transition(.slide)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Core Data Form")
            .animation(.default, value: showJSON)
        }
    }

    private func addUser(name: String, age: Int16, jobRole: String) {
        let newUser = Entity(context: viewContext)
        newUser.name = name
        newUser.age = age
        newUser.jobRole = jobRole

        do {
            try viewContext.save()
        } catch {
            print("Error saving: \(error.localizedDescription)")
        }
    }

    private func generateJSONOutput() -> String {
        let allUsersArray = users.map { user -> [String: Any] in
            [
                "name": user.name ?? "",
                "age": user.age,
                "jobRole": user.jobRole ?? ""
            ]
        }

        guard
            let jsonData = try? JSONSerialization.data(withJSONObject: allUsersArray, options: .prettyPrinted),
            let jsonString = String(data: jsonData, encoding: .utf8)
        else {
            return "Failed to generate JSON"
        }
        return jsonString
    }
}
