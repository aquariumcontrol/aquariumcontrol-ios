//
//  InfoScreen.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.09.23.
//

import SwiftUI

struct InfoScreen: View {
    var body: some View {
        Text("Aquarium Controller").font(.headline)
        Text("Version: pre-alpha")
        Text("This software comes with no warranty. Usage at your own risk.")
    }
}

struct InfoScreen_Previews: PreviewProvider {
    static var previews: some View {
        InfoScreen()
    }
}
