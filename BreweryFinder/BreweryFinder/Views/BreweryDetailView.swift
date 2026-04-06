//
//  BreweryDetailView.swift
//  BreweryFinder
//
//  Created by Chester Davidson on 4/5/26.
//

import SwiftUI

struct BreweryDetailView: View {
    var brewery: BreweryModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // Header Section
                VStack(alignment: .leading, spacing: 8) {
                    Text(brewery.brewery_type.capitalized)
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(.orange.opacity(0.2))
                        .foregroundStyle(.orange)
                        .clipShape(Capsule())
                    
                    Text(brewery.name)
                        .font(.system(.largeTitle, design: .rounded))
                        .fontWeight(.bold)
                }
                .padding(.top)

                // Location Card
                GroupBox(label: Label("Location", systemImage: "map.fill")) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(brewery.street ?? "No street address")
                            .font(.body)
                        Text("\(brewery.city), \(brewery.state) \(brewery.postal_code)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 4)
                }

                // Contact Section
                VStack(alignment: .leading, spacing: 16) {
                    Text("Contact Information")
                        .font(.headline)
                    
                    if let phone = brewery.phone {
                        ContactRow(icon: "phone.fill", label: "Phone", value: phone)
                    }
                    
                    if let website = brewery.website_url {
                        ContactRow(icon: "safari.fill", label: "Website", value: website, isLink: true)
                    }
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            }
            .padding()
        }
        .navigationTitle("Brewery Info")
        .navigationBarTitleDisplayMode(.inline)
    }
}


struct ContactRow: View {
    let icon: String
    let label: String
    let value: String
    var isLink: Bool = false
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.orange)
                .frame(width: 24)
            
            VStack(alignment: .leading) {
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                if isLink, let url = URL(string: value) {
                    Link(value, destination: url)
                        .font(.body)
                        .foregroundStyle(.blue)
                } else {
                    Text(value)
                        .font(.body)
                }
            }
        }
    }
}

struct BreweryDetailView_Previews: PreviewProvider {
    static var previews: some View {
        BreweryDetailView(brewery: BreweryModel(
            id: "b54b16e1-ac3b-4bff-a11f-f7ae9ddc27e0",
            name: "MadTree Brewing 2.0",
            brewery_type: "regional",
            street: "5164 Kennedy Ave",
            city: "Cincinnati",
            state: "Ohio",
            postal_code: "45213",
            phone: "5138368733",
            website_url: "http://www.madtreebrewing.com"))
    }
}
