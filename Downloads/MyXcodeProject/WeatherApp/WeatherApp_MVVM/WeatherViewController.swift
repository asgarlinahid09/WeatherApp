//
//  WeatherViewController.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 14.09.25.
//


// 2347ec002bbbacb517b30c9b06169126
import UIKit
import SnapKit


final class WeatherViewController: UIViewController {
    
    private let viewModel = WeatherViewModel()
    
    private let searchBar = UISearchBar()
    private let tempLabel = UILabel()
    private let iconView = UIImageView()
    private lazy var cityCountryButton: UIButton = {
        let button = UIButton(type: .system)
        button
            .addTarget(
                self,
                action: #selector(didTapButton),
                for: .touchUpInside
            )
        return button
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.hidesWhenStopped = true
        return indicator
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        viewModel.subscribe(self)
    }
   
    private func setupUI(){
        view.addSubview(searchBar)
        view.addSubview(iconView)
        view.addSubview(tempLabel)
        view.addSubview(activityIndicator)
        view.addSubview(cityCountryButton)
        
        searchBar.delegate  = self
        searchBar.placeholder = "Search City"
        
        tempLabel.font = .systemFont(ofSize: 32,weight: .bold)
        tempLabel.textAlignment = .center
        
        iconView.contentMode = .scaleAspectFit
        
        searchBar.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.horizontalEdges.equalToSuperview().inset(10)
        }
        
        tempLabel.snp.makeConstraints { make in
            make.top.equalTo(searchBar.snp.bottom).offset(24)
            make.centerX.equalToSuperview()
        }
        
        iconView.snp.makeConstraints { make in
            make.top.equalTo(tempLabel.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
            make.size.equalTo(100)
        }
        cityCountryButton.snp.makeConstraints { make in
            make.top.equalTo(iconView.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
        }
        
        activityIndicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        
        iconView.layer.cornerRadius = 50
        iconView.clipsToBounds = true
    }
    
    @objc
    private func didTapButton(){
        viewModel.showMap()
    }

}

extension WeatherViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.fetch(city: searchText)
    }
}

extension WeatherViewController: WeatherViewModelDelegate {
    func render(state: WeatherViewModel.State) {
        DispatchQueue.main.async{
            switch state{case .loading:
                self.activityIndicator.startAnimating()
            case .result(let weatherModel):
                self.tempLabel.text = "\(weatherModel.current.temperature) selsi"
                self.iconView
                    .downloadImage(with: weatherModel.current.weather_icons.first ?? "")
                self.cityCountryButton
                    .setTitle(weatherModel.request.query, for: .normal)
                self.activityIndicator.stopAnimating()
            case .error(let networkError):
                self.activityIndicator.stopAnimating()
                
            case .reset:
                self.tempLabel.text = nil
                self.iconView.image = nil
            case .openMap(let location):
                let mapsViewController = MapsViewController()
                mapsViewController.location = location
                self.navigationController?
                    .pushViewController(mapsViewController, animated: true)
            }
        }
    }
}
