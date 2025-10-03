import MapKit
import SwiftUI

struct MapView: View {
    @ObservedObject var locationManager: LocationManager

    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $cameraPosition) {
            UserAnnotation()

            ForEach(Cafe.mockData) { cafe in
                Annotation(cafe.name, coordinate: cafe.coordinate) {
                    VStack {
                        Image(systemName: "cup.and.saucer.fill")
                            .foregroundColor(.brown)
                            .font(.title2)
                            .padding(8)
                            .background(Color.white)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.brown, lineWidth: 2))
                    }
                }
                .tag(cafe)
            }
        }
        .mapControls {
            MapUserLocationButton()
            MapCompass()
            MapScaleView()
        }
    }
}

#Preview {
    MapView(locationManager: LocationManager())
}
