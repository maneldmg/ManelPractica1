//
//  MapasExample.swift
//  ManelPractica1
//
//  Created by MANEL Domínguez on 15/10/25.
//

import SwiftUI
import MapKit
struct MapasExample: View {
    
   @State var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude:41.80926201352013, longitude: 2.740446208728674),
            span: MKCoordinateSpan(latitudeDelta: 0.001, longitudeDelta: 0.001)
        )
    )
    var body: some View {
        ZStack{
            MapReader{ proxy in
                Map(position: $position){
                    Marker ("Campo", coordinate: CLLocationCoordinate2D(latitude:41.6731198, longitude: 2.7395681))
                    Annotation ("Casa", coordinate: CLLocationCoordinate2D(latitude: 41.8094021737152, longitude: 2.740446208728674)){
                        Circle().frame(height: 30)
                    }
                }
                    .mapStyle(.hybrid(elevation: .realistic, showsTraffic: true))
                    .onMapCameraChange(frequency: .continuous) { context in
                        print("Estamos en: \(context.region)")
                    }
                    .onTapGesture { coor in
                        if let coordinate = proxy.convert(coor, from: .local){
                            withAnimation{
                                position = MapCameraPosition.region(
                                     MKCoordinateRegion(
                                         center: CLLocationCoordinate2D(
                                            latitude:coordinate.latitude,
                                            longitude: coordinate.longitude),
                                         span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
                                     )
                                )
                            }
                        }
                    }
            }
            
            VStack{
                Spacer()
                HStack{
                    Button("Sils"){
                        withAnimation{
                            position = MapCameraPosition.region(
                                 MKCoordinateRegion(
                                     center: CLLocationCoordinate2D(
                                        latitude:41.8114418,
                                        longitude: 2.7254457),
                                     span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
                                 )
                            )
                        }
                        
                    }
                    .padding(16)
                    .foregroundColor(.green)
                    .background(.white)
                    .padding()
                    Button("Palafolls"){
                        withAnimation{
                            position = MapCameraPosition.region(
                                 MKCoordinateRegion(
                                     center: CLLocationCoordinate2D(
                                        latitude:41.6731198,
                                        longitude: 2.7395681),
                                     span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
                                 )
                            )
                        }
                        
                    }
                    .padding(16)
                    .foregroundColor(.green)
                    .background(.white)
                    .padding()
                }
            }
        }
        
    }
}

#Preview {
    MapasExample()
}
