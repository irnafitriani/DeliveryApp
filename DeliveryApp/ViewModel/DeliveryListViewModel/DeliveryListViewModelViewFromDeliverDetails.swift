//
//  DeliveryListViewModelViewFromDeliverDetails.swift
//  DeliveryApp
//
//  Created by irna on 24/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation
import Reachability

class DeliveryListViewModelViewFromDeliverDetails:NSObject, DeliveryListViewModel {
    
    private var deliveryList : [DeliveryDetail] = []
    private var deliveryListDataSource : [DeliveryDetailCellSource] = []
    private var deliveryListApiOffset = 1
    private var deliveryListApiLimit = 20
    
    var isOffline: Dynamic<Bool>
    
    var noOffDeliveries: Dynamic<Int>
    
    var isDeliveryDataLoading: Dynamic<Bool>
    
    var error: Dynamic<String>
    
    override init() {
        isOffline = Dynamic(false)
        noOffDeliveries = Dynamic(0)
        isDeliveryDataLoading = Dynamic(false)
        error = Dynamic("")
        super.init()
    }
    
    func getCellDeliveryDetail(atIndex indexPath: IndexPath) -> DeliveryDetailCellSource {
        return deliveryListDataSource[indexPath.row]
    }
    
    func getSelectedDeliverDetail(atIndex indexpath: IndexPath) -> DeliveryDetail {
        return deliveryList[indexpath.row]
    }
    
    func fetchDeliveryList() {
        if ((Reachability()?.connection) == .none && deliveryList.count == 0){
            self.fetchDeliveryListFromCache()
            return
        }
        
        
    }
    
    func fetchMoreDeliveries() {
        <#code#>
    }
    
    func refreshDeliveryList() {
        <#code#>
    }
    
    private func fetchDeliveryListFromCache(){
        jsonArchiveCahce.fileName = DeliveryListConstant.FileName.DeliverList
        do {
            let deliveryList = try jsonArchiveCahce.retrive(objectType: [DeliveryDetail].self)
            processFetchedDelieryDetail(deliveryList: deliveryList, needCache:false)
        } catch {
            self.error.value = DeliveryListConstant.ErrorMessages.NoDataToShow
        }
    }
}

