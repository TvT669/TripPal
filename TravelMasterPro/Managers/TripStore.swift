//
//  TripStore.swift
//  TravelMasterPro
//
//  Created by 珠穆朗玛小蜜蜂 on 2025/12/24.
//

import Foundation

class TripStore: ObservableObject {
    @Published var plans: [TripPlan] = []
    
    private let saveKey = "SavedTripPlans"
    
    init() {
        loadPlans()
    }
    
    func addPlan(_ plan: TripPlan) {
        plans.insert(plan, at: 0)
        savePlans()
    }
    
    func deletePlan(at offsets: IndexSet) {
        plans.remove(atOffsets: offsets)
        savePlans()
    }
    
    private func savePlans() {
        if let encoded = try? JSONEncoder().encode(plans) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func loadPlans() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([TripPlan].self, from: data) {
            plans = decoded
        }
    }
}
