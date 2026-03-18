//
//  ContentView.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 17.12.25
//  Copyright © 2025 digital wave. All rights reserved.
    

import SwiftUI

struct ContentView: View {

    @State var model: ContentViewModel
    @State private var computationDelay: TimeInterval = 0

    var body: some View {
        List {
            Section {
                Toggle("Use Mock Data", isOn: $model.useMockData)
                Stepper(value: $computationDelay, in: 0...3, step: 1) {
                    Text("Computation Delay: \(computationDelay)s")
                }
                if model.useMockData {
                    Toggle("Requests should fail", isOn: $model.requestsShouldFail)
                }
            } header: {
                Text("DEBUG")
            }
            if let error = model.fetchError {
                ContentUnavailableView {
                    Label("Operation failed", systemImage: "exclamationmark.circle")
                } description: {
                    Text(error.localizedDescription)
                }
            }
            ForEach(model.listData) { section in
                Section {
                    ForEach(section.items) { item in
                        ItemRowView(model: item)
                    }
                } header: {
                    Text(section.title)
                }

            }
        }
        .refreshable {
            await refreshList()
        }
        .onAppear {
            Task {
                await refreshList()
            }
        }
        .navigationTitle("Numbers & Values")
    }

    private func refreshList() async {
        await model.fetchData()

        try? await Task.sleep(for: .seconds(computationDelay))

        await model.startComputations()
    }
}

#Preview {
    ContentView(model: .init(factory: .default(), parser: DefaultNumberParser()))
}

