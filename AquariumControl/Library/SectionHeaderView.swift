//
//  SectionHeaderView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI

struct SectionHeaderView: View {
  // inspired by https://ondrej-kvasnovsky.medium.com/how-to-make-a-collapsable-and-expandable-list-in-swiftui-c968c479ee14
    
  @State var title: String
  @Binding var isOn: Bool
  
  var body: some View {
    Button(action: {
      withAnimation {
        isOn.toggle()
      }
    }, label: {
      if isOn {
        Text("Hide")
      } else {
        Text("Show")
      }
    })
    .font(Font.caption)
    .foregroundColor(.accentColor)
    .frame(maxWidth: .infinity, alignment: .trailing)
    .overlay(
      Text(title),
      alignment: .leading
    )
  }
}

struct SectionHeaderView_Previews: PreviewProvider {
    @State static var isOn = Bool(true)
    
    static var previews: some View {
        SectionHeaderView(title: "Title", isOn: $isOn)
    }
}

