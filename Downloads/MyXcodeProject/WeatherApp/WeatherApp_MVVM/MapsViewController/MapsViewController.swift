//
//  MapsViewController.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 15.10.25.
//

import UIKit
import MapKit
final class MapsViewController: UIViewController {
    
    private let mapsView: MKMapView = MKMapView()
    
    var location: WeatherModel.Location? = nil
    var query: String? = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(mapsView)
        mapsView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        if let location {
            let cordinate = CLLocationCoordinate2D(
                latitude: location.latitude.asDouble(),
                longitude: location.latitude.asDouble()
            )
            let region = MKCoordinateRegion(
                center: cordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
            )
            mapsView.setRegion(region, animated: true)
           
            let annotation = MKPointAnnotation()
            annotation.coordinate = cordinate
            annotation.title = "Baku"
            annotation.subtitle = "Azerbaijan"
            mapsView.addAnnotation(annotation)
                
        }
     
    }
}
