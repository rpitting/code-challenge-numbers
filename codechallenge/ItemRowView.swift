//
//  ItemRowView.swift
//  codechallenge
//  
//  Created by Reiner Pittinger on 19.12.25
//  Copyright © 2025 digital wave. All rights reserved.

import SwiftUI

struct ItemRowView: View {

    let model: ItemViewModel

    var body: some View {
        HStack {
            Text(model.title)
            if model.item.showResult {
                Spacer()
                Text("result=")
                if let result = model.result {
                    Text("\(result)")
                } else {
                    ProgressView()
                }
            }
        }
    }
}

#Preview {
    List {
        ItemRowView(model: ItemViewModel(item: Item(section: .section2, itemValue: .item3, showResult: false)))
        ItemRowView(model: ItemViewModel(item: Item(section: .section2, itemValue: .item3, showResult: true), result: 14))
        ItemRowView(model: ItemViewModel(item: Item(section: .section2, itemValue: .item3, showResult: true)))
    }
}
