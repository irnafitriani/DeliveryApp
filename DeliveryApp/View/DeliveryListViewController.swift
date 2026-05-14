//
//  DeliveryListViewController.swift
//  DeliveryApp
//
//  Created by irna on 24/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import UIKit
import SnapKit
import Kingfisher

class DeliveryListViewController: UIViewController {
    
    var deliveryListTableView = UITableView()
    var activityIndicator = UIActivityIndicatorView(style: .gray)
    var viewModel : DeliveryListViewModel = DeliveryListViewModelViewFromDeliveryDetails()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
