//
//  ContentView.swift
//  Payment BRO
//
//  Created by SAJAN  on 18/03/26.
//

import SwiftUI

struct ContentView: View {
     @StateObject var vm = PaymentViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Payment BRO")
                .font(.title)

            Text(vm.paymentStatus)
                .font(.headline)

            Button("Pay ₹500") {
                vm.payNow()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
