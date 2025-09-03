//
//  JsonShowing.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import SwiftUI


struct JsonShowing: View {
    @State private var donut: Donut?
    @State private var showError = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [.white, .gray.opacity(0.05)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Donut Viewer")
                    .font(.largeTitle)
                    .bold()

                Button("Generate") {
                    parseJSON()
                }
                .padding()
                .frame(width: 150)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)

                if let donut = donut {
                    List {
                        Section(header: Text(" Donut Info").font(.headline)) {
                            Text("ID: \(donut.id)")
                            Text("Type: \(donut.type)")
                            Text("Name: \(donut.name)")
                        }

                        Section(header: Text(" Image")) {
                            Text("URL: \(donut.image.url)")
                            Text("Size: \(donut.image.width)x\(donut.image.height)")
                        }

                        Section(header: Text(" Thumbnail")) {
                            Text("URL: \(donut.thumbnail.url)")
                            Text("Size: \(donut.thumbnail.width)x\(donut.thumbnail.height)")
                        }
                    }
                    .listStyle(.insetGrouped)
                    .frame(maxHeight: 350)
                } else if showError {
                    Text(" Failed to parse JSON")
                        .foregroundColor(.red)
                } else {
                    Text("No Donut Created Yet")
                        .foregroundColor(.gray)
                }

                Spacer()
            }
            .padding()
        }
    }

    func parseJSON() {
        let jsonString = """
        {
            "id": "0001",
            "type": "donut",
            "name": "Cake",
            "image": {
                "url": "images/0001.jpg",
                "width": 200,
                "height": 200
            },
            "thumbnail": {
                "url": "images/thumbnails/0001.jpg",
                "width": 32,
                "height": 32
            }
        }
        """

        guard let jsonData = jsonString.data(using: .utf8) else {
            showError = true
            return
        }

        let decoder = JSONDecoder()
        do {
            let parsedDonut = try decoder.decode(Donut.self, from: jsonData)
            self.donut = parsedDonut
            self.showError = false
        } catch {
            print("Error decoding JSON: \(error)")
            self.donut = nil
            self.showError = true
        }
    }
}


#Preview {
    JsonShowing()
}




