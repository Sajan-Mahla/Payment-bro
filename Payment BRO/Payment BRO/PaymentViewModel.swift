//
//  PaymentViewModel.swift
//  Payment BRO
//
//  Created by SAJAN  on 18/03/26.
//




import Foundation
import Combine

class PaymentViewModel: ObservableObject {
    @Published var paymentStatus: String = "Not Paid"

    func payNow() {
        guard let url = URL(string: "http://127.0.0.1:3000/fake-payment") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = ["amount": 500]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { data, _, _ in
            guard let data = data else { return }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] {

                let status = json["status"] as? String ?? "failed"
                let id = json["payment_id"] as? String ?? "no_id"

                DispatchQueue.main.async {
                    if status == "success" {
                        self.paymentStatus = "✅ \(id)"
                    } else {
                        self.paymentStatus = "❌ Failed"
                    }
                }
            }
        }.resume()
    }
}
