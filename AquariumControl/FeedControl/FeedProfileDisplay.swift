//
//  FeedProfileDisplay.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import SwiftUI
import Charts

enum FeedDevLabel: String {
    case MainPump1 = "Main pump 1"
    case MainPump2 = "Main pump 2"
    case AuxPump1 = "Aux. pump 1"
    case AuxPump2 = "Aux. pump 2"
    case Feeder = "Feeder"
    case Skimmer = "Skimmer"
    case On = "ON"
    case Off = "OFF"
    case Seconds = "s"
}

struct FeedProfileDisplayChartView: View {
    var displayData: FeedProfileDisplayData
    
    var body: some View {
        VStack {
            Text("Feed profile: \(displayData.profileName)").font(.headline).bold()
            Chart {
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.skimmerYVal),
                        series: .value(FeedDevLabel.Skimmer.rawValue, "A")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.mainPump1YVal),
                        series: .value(FeedDevLabel.MainPump1.rawValue, "B")
                    )
                    .foregroundStyle(.orange)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.mainPump2YVal),
                        series: .value(FeedDevLabel.MainPump2.rawValue, "C")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.auxPump1YVal),
                        series: .value(FeedDevLabel.AuxPump1.rawValue, "D")
                    )
                    .foregroundStyle(.cyan)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.auxPump2YVal),
                        series: .value(FeedDevLabel.AuxPump2.rawValue, "E")
                    )
                    .foregroundStyle(.black)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.feederYVal),
                        series: .value(FeedDevLabel.Feeder.rawValue, "F")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.stepCenter)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .second, count: 10)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.minute().second(), orientation: .verticalReversed)
                }
            }
            .chartYAxis {
                AxisMarks(values: .stride(by: 1)) { value in
                    AxisGridLine()
                    let intValue = value.as(Int.self)!
                    AxisValueLabel {
                        Text("\((intValue % 2) > 0 ? FeedDevLabel.On.rawValue : FeedDevLabel.Off.rawValue)")
                     }
                }
            }
            .chartYAxisLabel("Switch state")
            .chartForegroundStyleScale([FeedDevLabel.Skimmer.rawValue: Color.green, FeedDevLabel.MainPump1.rawValue: Color.orange, FeedDevLabel.MainPump2.rawValue: Color.blue, FeedDevLabel.AuxPump1.rawValue: Color.cyan, FeedDevLabel.AuxPump2.rawValue: Color.black, FeedDevLabel.Feeder.rawValue: Color.red])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
    }
}

struct SectionHeader: View {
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

// inspired by
enum Side: Equatable, Hashable {
    case left
    case right
}

extension View {
    func padding(sides: [Side], value: CGFloat = 12) -> some View {
        HStack(spacing: 0) {
            if sides.contains(.left) {
                Spacer().frame(width: value)
            }
            self
            if sides.contains(.right) {
                Spacer().frame(width: value)
            }
        }
    }
}

struct FeedProfileDisplayListView: View {
    var displayData: FeedProfileDisplayData
    @State var phase1ToggleSkimmer = Bool(true)
    @State var phase1ToggleMPump1 = Bool(true)
    @State var phase1ToggleMPump2 = Bool(true)
    @State var phase1ToggleAPump1 = Bool(true)
    @State var phase1ToggleAPump2 = Bool(true)
    @State var phase2ToggleSkimmer = Bool(true)
    @State var phase2ToggleMPump1 = Bool(true)
    
    @State var showingSection1 = false
    @State var showingSubSection1_1 = false
    @State var showingSubSection1_2 = false
    @State var showingSection2 = false

    var body: some View {
        DisclosureGroup("Phase 1", isExpanded: $showingSection1) {
            DisclosureGroup("Pause", isExpanded: $showingSubSection1_1) {
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $phase1ToggleSkimmer).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $phase1ToggleMPump1).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $phase1ToggleMPump2).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $phase1ToggleAPump1).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $phase1ToggleAPump2).padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $showingSubSection1_2) {
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $phase1ToggleSkimmer).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $phase1ToggleMPump1).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $phase1ToggleMPump2).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $phase1ToggleAPump1).padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $phase1ToggleAPump2).padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])
        DisclosureGroup("Phase 2", isExpanded: $showingSection2) {
            Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $phase2ToggleSkimmer).padding(sides: [.left, .right])
            Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $phase2ToggleMPump1).padding(sides: [.left, .right])
        }
        .padding(sides: [.left, .right])
    }
}

struct FeedProfileDisplay: View {
    var displayData: FeedProfileDisplayData

    var body: some View {
        FeedProfileDisplayChartView(displayData: displayData)
        FeedProfileDisplayListView(displayData: displayData)
    }
}

struct FeedProfileDisplay_Previews: PreviewProvider {
    static var previews: some View {
        FeedProfileDisplay(displayData: FeedProfileDisplayData(feedProfile: FeedProfile(feedStringProfile: FeedStringProfile(ProfileID: "99", ProfileName: "Preview", Pause01Duration: "1", Pause01Skimmer: FeedDevLabel.On.rawValue, Pause01MPmp1: FeedDevLabel.Off.rawValue, Pause01MPmp2: FeedDevLabel.Off.rawValue, Pause01APmp1: FeedDevLabel.Off.rawValue, Pause01APmp2: FeedDevLabel.Off.rawValue, Feed01Duration: FeedDevLabel.Off.rawValue, Feed01Skimmer: FeedDevLabel.Off.rawValue, Feed01MPmp1: FeedDevLabel.Off.rawValue, Feed01MPmp2: FeedDevLabel.Off.rawValue, Feed01APmp1: FeedDevLabel.Off.rawValue, Feed01APmp2: FeedDevLabel.Off.rawValue, Pause02Duration: FeedDevLabel.Off.rawValue, Pause02Skimmer: FeedDevLabel.Off.rawValue, Pause02MPmp1: FeedDevLabel.Off.rawValue, Pause02MPmp2: FeedDevLabel.Off.rawValue, Pause02APmp1: FeedDevLabel.Off.rawValue, Pause02APmp2: FeedDevLabel.Off.rawValue, Feed02Duration: FeedDevLabel.Off.rawValue, Feed02Skimmer: FeedDevLabel.Off.rawValue, Feed02MPmp1: FeedDevLabel.Off.rawValue, Feed02MPmp2: FeedDevLabel.Off.rawValue, Feed02APmp1: FeedDevLabel.Off.rawValue, Feed02APmp2: FeedDevLabel.Off.rawValue, Pause03Duration: FeedDevLabel.Off.rawValue, Pause03Skimmer: FeedDevLabel.Off.rawValue, Pause03MPmp1: FeedDevLabel.Off.rawValue, Pause03MPmp2: FeedDevLabel.Off.rawValue, Pause03APmp1: FeedDevLabel.Off.rawValue, Pause03APmp2: FeedDevLabel.Off.rawValue, Feed03Duration: FeedDevLabel.Off.rawValue, Feed03Skimmer: FeedDevLabel.Off.rawValue, Feed03MPmp1: FeedDevLabel.Off.rawValue, Feed03MPmp2: FeedDevLabel.Off.rawValue, Feed03APmp1: FeedDevLabel.Off.rawValue, Feed03APmp2: FeedDevLabel.Off.rawValue, Pause04Duration: FeedDevLabel.Off.rawValue, Pause04Skimmer: FeedDevLabel.Off.rawValue, Pause04MPmp1: FeedDevLabel.Off.rawValue, Pause04MPmp2: FeedDevLabel.Off.rawValue, Pause04APmp1: FeedDevLabel.Off.rawValue, Pause04APmp2: FeedDevLabel.Off.rawValue, Feed04Duration: FeedDevLabel.Off.rawValue, Feed04Skimmer: FeedDevLabel.Off.rawValue, Feed04MPmp1: FeedDevLabel.Off.rawValue, Feed04MPmp2: FeedDevLabel.Off.rawValue, Feed04APmp1: FeedDevLabel.Off.rawValue, Feed04APmp2: FeedDevLabel.Off.rawValue, Pause05Duration: FeedDevLabel.Off.rawValue, Pause05Skimmer: FeedDevLabel.Off.rawValue, Pause05MPmp1: FeedDevLabel.Off.rawValue, Pause05MPmp2: FeedDevLabel.Off.rawValue, Pause05APmp1: FeedDevLabel.Off.rawValue, Pause05APmp2: FeedDevLabel.Off.rawValue, Feed05Duration: FeedDevLabel.Off.rawValue, Feed05Skimmer: FeedDevLabel.Off.rawValue, Feed05MPmp1: FeedDevLabel.Off.rawValue, Feed05MPmp2: FeedDevLabel.Off.rawValue, Feed05APmp1: FeedDevLabel.Off.rawValue, Feed05APmp2: FeedDevLabel.Off.rawValue, Pause06Duration: FeedDevLabel.Off.rawValue, Pause06Skimmer: FeedDevLabel.Off.rawValue, Pause06MPmp1: FeedDevLabel.Off.rawValue, Pause06MPmp2: FeedDevLabel.Off.rawValue, Pause06APmp1: FeedDevLabel.Off.rawValue, Pause06APmp2: FeedDevLabel.Off.rawValue, Feed06Duration: FeedDevLabel.Off.rawValue, Feed06Skimmer: FeedDevLabel.Off.rawValue, Feed06MPmp1: FeedDevLabel.Off.rawValue, Feed06MPmp2: FeedDevLabel.Off.rawValue, Feed06APmp1: FeedDevLabel.Off.rawValue, Feed06APmp2: FeedDevLabel.Off.rawValue, Pause07Duration: FeedDevLabel.Off.rawValue, Pause07Skimmer: FeedDevLabel.Off.rawValue, Pause07MPmp1: FeedDevLabel.Off.rawValue, Pause07MPmp2: FeedDevLabel.Off.rawValue, Pause07APmp1: FeedDevLabel.Off.rawValue, Pause07APmp2: FeedDevLabel.Off.rawValue, Feed07Duration: FeedDevLabel.Off.rawValue, Feed07Skimmer: FeedDevLabel.Off.rawValue, Feed07MPmp1: FeedDevLabel.Off.rawValue, Feed07MPmp2: FeedDevLabel.Off.rawValue, Feed07APmp1: FeedDevLabel.Off.rawValue, Feed07APmp2: FeedDevLabel.Off.rawValue, Pause08Duration: FeedDevLabel.Off.rawValue, Pause08Skimmer: FeedDevLabel.Off.rawValue, Pause08MPmp1: FeedDevLabel.Off.rawValue, Pause08MPmp2: FeedDevLabel.Off.rawValue, Pause08APmp1: FeedDevLabel.Off.rawValue, Pause08APmp2: FeedDevLabel.Off.rawValue, Feed08Duration: FeedDevLabel.Off.rawValue, Feed08Skimmer: FeedDevLabel.Off.rawValue, Feed08MPmp1: FeedDevLabel.Off.rawValue, Feed08MPmp2: FeedDevLabel.Off.rawValue, Feed08APmp1: FeedDevLabel.Off.rawValue, Feed08APmp2: FeedDevLabel.Off.rawValue, Pause09Duration: FeedDevLabel.Off.rawValue, Pause09Skimmer: FeedDevLabel.Off.rawValue, Pause09MPmp1: FeedDevLabel.Off.rawValue, Pause09MPmp2: FeedDevLabel.Off.rawValue, Pause09APmp1: FeedDevLabel.Off.rawValue, Pause09APmp2: FeedDevLabel.Off.rawValue, Feed09Duration: FeedDevLabel.Off.rawValue, Feed09Skimmer: FeedDevLabel.Off.rawValue, Feed09MPmp1: FeedDevLabel.Off.rawValue, Feed09MPmp2: FeedDevLabel.Off.rawValue, Feed09APmp1: FeedDevLabel.Off.rawValue, Feed09APmp2: FeedDevLabel.Off.rawValue, Pause10Duration: FeedDevLabel.Off.rawValue, Pause10Skimmer: FeedDevLabel.Off.rawValue, Pause10MPmp1: FeedDevLabel.Off.rawValue, Pause10MPmp2: FeedDevLabel.Off.rawValue, Pause10APmp1: FeedDevLabel.Off.rawValue, Pause10APmp2: FeedDevLabel.Off.rawValue, Feed10Duration: FeedDevLabel.Off.rawValue, Feed10Skimmer: FeedDevLabel.Off.rawValue, Feed10MPmp1: FeedDevLabel.Off.rawValue, Feed10MPmp2: FeedDevLabel.Off.rawValue, Feed10APmp1: FeedDevLabel.Off.rawValue, Feed10APmp2: FeedDevLabel.Off.rawValue))))
    }
}
