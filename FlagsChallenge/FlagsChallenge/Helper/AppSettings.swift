//
//  AppSettings.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import Foundation
import SwiftUI


struct AppSettings {
    struct Colors {
        static let appprimaryColor = Color("AppPrimaryColor")
        static let bgColor = Color("bgColor")
        static let titleColor = Color("titleColor")
    }
    
    struct Fonts {
        static func heading(_ size: CFloat) -> Font {
            Font.system(size: CGFloat(size), weight: .bold)
        }
        
        static func subTitle(_ size: CFloat) -> Font {
            Font.system(size: CGFloat(size), weight: .medium)
        }
        
        static func title(_ size: CFloat) -> Font {
            Font.system(size: CGFloat(size), weight: .regular)
        }
    }
}
