//
//  ContentView.swift
//  TableSwiftUI
//
//  Created by Everette, Erin on 3/25/26.
//  Coffee-themed redesign — all original functions preserved.
//

import SwiftUI
import MapKit

// MARK: - Coffee Theme Colors
extension Color {
    static let espresso     = Color(red: 0.180, green: 0.098, blue: 0.047)
    static let roast        = Color(red: 0.298, green: 0.180, blue: 0.094)
    static let caramel      = Color(red: 0.694, green: 0.451, blue: 0.224)
    static let latte        = Color(red: 0.898, green: 0.804, blue: 0.690)
    static let cream        = Color(red: 0.973, green: 0.941, blue: 0.894)
    static let coffeeFoam   = Color(red: 0.953, green: 0.918, blue: 0.859)
    static let darkRoast    = Color(red: 0.141, green: 0.075, blue: 0.035)
}

// MARK: - Data Model
let data = [
    Item(name: "Mochas & Java", address: "102 Wonder World Dr # 406", location: "On Campus", desc: "Enjoy a San Marcos treasure at Mochas & Javas. Located right on campus, this fairly sourced coffee shop offers a space for students and residents alike to enjoy their beverages.", lat: 29.8839, long: -97.9417, imageName: "mochas"),
    Item(name: "The Fairview", address: "817 Chestnut St Suite 221", location: "Near Campus", desc: "This family-run minimalistic coffee shop is right on campus. The owners are known for their exceptional customer service and heart they include in their beverages.", lat: 29.8836, long: -97.9414, imageName: "fairview"),
    Item(name: "Tantra", address: "217 W Hopkins St", location: "Near Campus", desc: "Tantra is not only known for their morning coffee; they also host many live events and alcoholic beverages at night. Whether you need a pick-me-up or are ready to socialize, Tantra is the San Marcos staple.", lat: 29.8830, long: -97.9407, imageName: "tantra", imageOffset: -12),
    Item(name: "The Coffee Bar", address: "142 N LBJ Dr", location: "On the Square", desc: "This locally sourced coffee shop is located in historical downtown San Marcos. Right on the Square, this shop is the perfect place to catch up with friends, people watching, or merely enjoying the atmosphere.", lat: 29.8842, long: -97.9399, imageName: "bar", imageOffset: -12),
    Item(name: "The Sweet Spot", address: "232 N LBJ Dr", location: "On the Square", desc: "This little coffee shop not only serves a variety of espresso and coffee drinks, but they also are known for serving their signature sweets. Enjoy a little treat with your morning pick-me-up!", lat: 29.8844, long: -97.9395, imageName: "sweet", imageOffset: 12)
]

struct Item: Identifiable {
    let id = UUID()
    let name: String
    let address: String
    let location: String
    let desc: String
    let lat: Double
    let long: Double
    let imageName: String
    var imageOffset: CGFloat = 0  // positive = shift image down, negative = shift image up
}

// MARK: - Location Badge
struct LocationBadge: View {
    let text: String

    var badgeColor: Color {
        switch text {
        case "On Campus":     return Color.caramel
        case "Near Campus":   return Color.roast
        case "On the Square": return Color.espresso
        default:              return Color.caramel
        }
    }

    var body: some View {
        Text(text.uppercased())
            .font(.system(size: 9, weight: .bold, design: .monospaced))
            .foregroundColor(.cream)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(badgeColor)
            .cornerRadius(4)
    }
}

// MARK: - Coffee List Row
struct CoffeeRowView: View {
    let item: Item

    var body: some View {
        HStack(spacing: 14) {
            // Thumbnail
            Image(item.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 62, height: 62)
                .offset(y: item.imageOffset)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.latte.opacity(0.5), lineWidth: 1)
                )

            // Text content
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.system(size: 16, weight: .semibold, design: .serif))
                    .foregroundColor(.espresso)

                Text(item.address)
                    .font(.system(size: 12, weight: .regular, design: .monospaced))
                    .foregroundColor(.roast.opacity(0.75))
                    .lineLimit(1)

                LocationBadge(text: item.location)
            }

            Spacer()

            // Arrow accent
            Image(systemName: "chevron.right")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.caramel)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 4)
    }
}

// MARK: - Map Pin Annotation
struct CoffeePinView: View {
    let name: String

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(Color.espresso)
                    .frame(width: 30, height: 30)
                Image(systemName: "cup.and.saucer.fill")
                    .foregroundColor(.cream)
                    .font(.system(size: 13))
            }
            Triangle()
                .fill(Color.espresso)
                .frame(width: 10, height: 6)

            Text(name)
                .font(.system(size: 9, weight: .semibold, design: .serif))
                .foregroundColor(.espresso)
                .padding(.horizontal, 5)
                .padding(.vertical, 2)
                .background(Color.cream.opacity(0.92))
                .cornerRadius(4)
                .fixedSize(horizontal: true, vertical: false)
                .offset(y: 2)
        }
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Section Divider
struct CoffeeDivider: View {
    var body: some View {
        HStack(spacing: 6) {
            Rectangle()
                .fill(Color.latte.opacity(0.4))
                .frame(height: 1)
            Image(systemName: "circle.fill")
                .font(.system(size: 4))
                .foregroundColor(.caramel.opacity(0.6))
            Rectangle()
                .fill(Color.latte.opacity(0.4))
                .frame(height: 1)
        }
        .padding(.horizontal, 16)
    }
}

// MARK: - Content View
struct ContentView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 29.88, longitude: -97.94),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    let locations = ["All", "On Campus", "Near Campus", "On the Square"]
    @State private var selectedLocation = "All"

    var filteredData: [Item] {
        if selectedLocation == "All" {
            return data
        } else {
            return data.filter { $0.location == selectedLocation }
        }
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.coffeeFoam.ignoresSafeArea()

                VStack(spacing: 0) {

                    // MARK: Filter Picker
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(locations, id: \.self) { category in
                                Button(action: { selectedLocation = category }) {
                                    Text(category)
                                        .font(.system(size: 13, weight: .semibold, design: .monospaced))
                                        .foregroundColor(selectedLocation == category ? .cream : .roast)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 8)
                                        .background(
                                            selectedLocation == category
                                                ? Color.espresso
                                                : Color.latte.opacity(0.5)
                                        )
                                        .cornerRadius(20)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                    .background(Color.cream)

                    CoffeeDivider()
                        .padding(.bottom, 4)

                    // MARK: List
                    List(filteredData, id: \.name) { item in
                        NavigationLink(destination: DetailView(item: item)) {
                            CoffeeRowView(item: item)
                        }
                        .listRowBackground(Color.coffeeFoam)
                        .listRowSeparatorTint(Color.latte)
                    }
                    .listStyle(PlainListStyle())
                    .background(Color.coffeeFoam)
                    .scrollContentBackground(.hidden)

                    // MARK: Map Section Header
                    HStack {
                        Image(systemName: "map.fill")
                            .foregroundColor(.caramel)
                            .font(.system(size: 12))
                        Text("Nearby Cafés".uppercased())
                            .font(.system(size: 11, weight: .bold, design: .monospaced))
                            .foregroundColor(.roast)
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.cream)

                    // MARK: Map
                    Map(coordinateRegion: $region, annotationItems: data) { item in
                        MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
                            CoffeePinView(name: item.name)
                        }
                    }
                    .frame(height: 240)
                    .overlay(
                        RoundedRectangle(cornerRadius: 0)
                            .stroke(Color.latte, lineWidth: 1)
                    )

                } // end VStack
            } // end ZStack
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 6) {
                        Image(systemName: "cup.and.saucer.fill")
                            .foregroundColor(.caramel)
                        Text("Roastr")
                            .font(.system(size: 20, weight: .bold, design: .serif))
                            .foregroundColor(.espresso)
                    }
                }
            }
            .toolbarBackground(Color.cream, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        } // end NavigationView
    } // end var body
} // end ContentView

// MARK: - Detail View
struct DetailView: View {
    @State private var region: MKCoordinateRegion

    init(item: Item) {
        self.item = item
        _region = State(initialValue: MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long),
            span: MKCoordinateSpan(latitudeDelta: 0.20, longitudeDelta: 0.20)
        ))
    }

    let item: Item

    var body: some View {
        ZStack {
            Color.coffeeFoam.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {

                    // MARK: Hero Image
                    Image(item.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity)
                        .frame(height: 220)
                        .clipped()
                        .overlay(
                            LinearGradient(
                                colors: [.clear, Color.espresso.opacity(0.65)],
                                startPoint: .center,
                                endPoint: .bottom
                            )
                        )

                    // MARK: Info Card
                    VStack(alignment: .leading, spacing: 0) {

                        // Location badge + name
                        HStack {
                            LocationBadge(text: item.location)
                            Spacer()
                        }
                        .padding(.top, 20)
                        .padding(.horizontal, 20)

                        Text(item.name)
                            .font(.system(size: 26, weight: .bold, design: .serif))
                            .foregroundColor(.espresso)
                            .padding(.horizontal, 20)
                            .padding(.top, 6)

                        // Decorative rule
                        HStack {
                            Rectangle()
                                .fill(Color.caramel)
                                .frame(width: 40, height: 2)
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 8)

                        // Address row
                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: "mappin.and.ellipse")
                                .foregroundColor(.caramel)
                                .font(.system(size: 14))
                                .padding(.top, 1)
                            Text(item.address)
                                .font(.system(size: 14, weight: .medium, design: .monospaced))
                                .foregroundColor(.roast)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)

                        // Description
                        VStack(alignment: .leading, spacing: 8) {
                            Text("About".uppercased())
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundColor(.caramel)
                                .tracking(2)

                            Text(item.desc)
                                .font(.system(size: 15, weight: .regular, design: .serif))
                                .foregroundColor(.roast)
                                .lineSpacing(5)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(20)
                        .background(Color.cream)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.latte, lineWidth: 1)
                        )
                        .padding(.horizontal, 20)
                        .padding(.top, 16)

                        // Map section label
                        HStack {
                            Image(systemName: "map.fill")
                                .foregroundColor(.caramel)
                                .font(.system(size: 12))
                            Text("Find Us".uppercased())
                                .font(.system(size: 11, weight: .bold, design: .monospaced))
                                .foregroundColor(.roast)
                                .tracking(1.5)
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 24)
                        .padding(.bottom, 8)

                        // Map
                        Map(coordinateRegion: $region, annotationItems: [item]) { item in
                            MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
                                CoffeePinView(name: item.name)
                            }
                        }
                        .frame(height: 260)
                        .cornerRadius(14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.latte, lineWidth: 1)
                        )
                        .padding(.horizontal, 20)

                        Spacer(minLength: 40)
                    }
                    .background(Color.coffeeFoam)
                } // end inner VStack
            } // end ScrollView
        } // end ZStack
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.cream, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    } // end body
} // end DetailView

#Preview {
    ContentView()
}
