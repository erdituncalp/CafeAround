import MapKit
import SwiftUI

struct MapView: View {
    @ObservedObject var locationManager: LocationManager

    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $cameraPosition) {
            UserAnnotation()

            ForEach(Cafe.mockData) { cafe in
                Marker(cafe.name, systemImage: "cup.and.saucer.fill", coordinate: cafe.coordinate)
                    .tint(.brown)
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
