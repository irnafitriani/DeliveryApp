//
//  Dynamic.swift
//  DeliveryApp
//
//  Created by irna on 24/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation

class Dynamic<T> {
    typealias Listener = (T) -> ()
    
    var listeners: [Listener] = []
    var value : T {
        didSet{
            listeners.forEach{
                $0(value)
            }
        }
    }
    
    init(_ value: T) {
        self.value = value
    }
    
    func bind(_ listener: @escaping Listener) {
        self.listeners.append(listener)
    }
    
}
