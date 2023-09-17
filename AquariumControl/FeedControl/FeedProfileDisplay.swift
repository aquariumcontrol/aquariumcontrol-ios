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
    @ObservedObject var displayData: FeedProfileDisplayData
    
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
                    .foregroundStyle(.gray)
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
            .chartForegroundStyleScale([FeedDevLabel.Skimmer.rawValue: Color.green, FeedDevLabel.MainPump1.rawValue: Color.orange, FeedDevLabel.MainPump2.rawValue: Color.blue, FeedDevLabel.AuxPump1.rawValue: Color.cyan, FeedDevLabel.AuxPump2.rawValue: Color.gray, FeedDevLabel.Feeder.rawValue: Color.red])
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

struct PhaseVisibility {
    var section = Bool(false)
    var subsection1 = Bool(false)
    var subsection2 = Bool(false)
}

struct DecNumTextField: View {
    @Binding var duration: Double
    private let formatter: NumberFormatter
    
    init(duration: Binding<Double>, formatter: NumberFormatter) {
        self._duration = duration
        self.formatter = formatter
    }
    
    var body: some View {
        HStack {
            Text("Duration")
            TextField("seconds", value: $duration, formatter: formatter)
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
        }
        .padding()
    }
}

struct FeedProfileDisplayListView: View {
    @ObservedObject var feedProfile: FeedProfile
    @ObservedObject var feedProfileDisplayData: FeedProfileDisplayData
    
    @State var phaseVisibility = Array(repeating: PhaseVisibility(), count: 10)
    @State var pauseDurationStrings: [String]
    @State var feedDurationStrings: [String]
    
    @State var pauseDurationString: String
    
    private let formatter = NumberFormatter()

    init(feedProfile: FeedProfile, feedProfileDisplayData: FeedProfileDisplayData) {
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        pauseDurationString = String(feedProfile.phases[0].pauseDuration)
        self.feedProfile = feedProfile
        self.feedProfileDisplayData = feedProfileDisplayData

        // initialize array with strings calculated from duration of feed profile phases
        pauseDurationStrings = Array(repeating: String(), count: 10)
        feedDurationStrings = Array(repeating: String(), count: 10)
        for idx in 0...9 {
            //print("FeedProfileDisplayListView: feedProfile.phases[\(idx)].pauseDuration=\(feedProfile.phases[idx].pauseDuration) feedProfile.phases[\(idx)].feedDuration=\(feedProfile.phases[idx].feedDuration)")
            pauseDurationStrings[idx] = String(feedProfile.phases[idx].pauseDuration)
            feedDurationStrings[idx] = String(feedProfile.phases[idx].feedDuration)
        }
    }

    var body: some View {
        DisclosureGroup("Phase 1", isExpanded: $phaseVisibility[0].section) {
            
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[0].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[0].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[0].pauseSkimmer)
                    .onChange(of: feedProfile.phases[0].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[0].pauseMPmp1)
                    .onChange(of: feedProfile.phases[0].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[0].pauseMPmp2)
                    .onChange(of: feedProfile.phases[0].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[0].pauseAPmp1)
                    .onChange(of: feedProfile.phases[0].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[0].pauseAPmp2)
                    .onChange(of: feedProfile.phases[0].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[0].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[0].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[0].feedSkimmer)
                    .onChange(of: feedProfile.phases[0].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[0].feedMPmp1)
                    .onChange(of: feedProfile.phases[0].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[0].feedMPmp2)
                    .onChange(of: feedProfile.phases[0].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[0].feedAPmp1)
                    .onChange(of: feedProfile.phases[0].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[0].feedAPmp2)
                    .onChange(of: feedProfile.phases[0].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 2", isExpanded: $phaseVisibility[1].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[1].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[1].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[1].pauseSkimmer)
                    .onChange(of: feedProfile.phases[1].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[1].pauseMPmp1)
                    .onChange(of: feedProfile.phases[1].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[1].pauseMPmp2)
                    .onChange(of: feedProfile.phases[1].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[1].pauseAPmp1)
                    .onChange(of: feedProfile.phases[1].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[1].pauseAPmp2)
                    .onChange(of: feedProfile.phases[1].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[1].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[1].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[1].feedSkimmer)
                    .onChange(of: feedProfile.phases[1].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[1].feedMPmp1)
                    .onChange(of: feedProfile.phases[1].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[1].feedMPmp2)
                    .onChange(of: feedProfile.phases[1].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[1].feedAPmp1)
                    .onChange(of: feedProfile.phases[1].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[1].feedAPmp2)
                    .onChange(of: feedProfile.phases[1].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 3", isExpanded: $phaseVisibility[2].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[2].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[2].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[2].pauseSkimmer)
                    .onChange(of: feedProfile.phases[2].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].pauseMPmp2)
                    .onChange(of: feedProfile.phases[2].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].pauseMPmp2)
                    .onChange(of: feedProfile.phases[2].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].pauseAPmp2)
                    .onChange(of: feedProfile.phases[2].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].pauseAPmp2)
                    .onChange(of: feedProfile.phases[2].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[2].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[2].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[2].feedSkimmer)
                    .onChange(of: feedProfile.phases[2].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].feedMPmp2)
                    .onChange(of: feedProfile.phases[2].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].feedMPmp2)
                    .onChange(of: feedProfile.phases[2].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].feedAPmp2)
                    .onChange(of: feedProfile.phases[2].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].feedAPmp2)
                    .onChange(of: feedProfile.phases[2].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 4", isExpanded: $phaseVisibility[3].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[3].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[3].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[3].pauseSkimmer)
                    .onChange(of: feedProfile.phases[3].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[3].pauseMPmp1)
                    .onChange(of: feedProfile.phases[3].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[3].pauseMPmp2)
                    .onChange(of: feedProfile.phases[3].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[3].pauseAPmp1)
                    .onChange(of: feedProfile.phases[3].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[3].pauseAPmp2)
                    .onChange(of: feedProfile.phases[3].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[3].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[3].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[3].feedSkimmer)
                    .onChange(of: feedProfile.phases[3].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[3].feedMPmp1)
                    .onChange(of: feedProfile.phases[3].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[3].feedMPmp2)
                    .onChange(of: feedProfile.phases[3].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[3].feedAPmp1)
                    .onChange(of: feedProfile.phases[3].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[3].feedAPmp2)
                    .onChange(of: feedProfile.phases[3].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 5", isExpanded: $phaseVisibility[4].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[4].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[4].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[4].pauseSkimmer)
                    .onChange(of: feedProfile.phases[4].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[4].pauseMPmp1)
                    .onChange(of: feedProfile.phases[4].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[4].pauseMPmp2)
                    .onChange(of: feedProfile.phases[4].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[4].pauseAPmp1)
                    .onChange(of: feedProfile.phases[4].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[4].pauseAPmp2)
                    .onChange(of: feedProfile.phases[4].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[4].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[4].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[4].feedSkimmer)
                    .onChange(of: feedProfile.phases[4].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[4].feedMPmp1)
                    .onChange(of: feedProfile.phases[4].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[4].feedMPmp2)
                    .onChange(of: feedProfile.phases[4].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[4].feedAPmp1)
                    .onChange(of: feedProfile.phases[4].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[4].feedAPmp2)
                    .onChange(of: feedProfile.phases[4].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 6", isExpanded: $phaseVisibility[5].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[5].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[5].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[5].pauseSkimmer)
                    .onChange(of: feedProfile.phases[5].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[5].pauseMPmp1)
                    .onChange(of: feedProfile.phases[5].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[5].pauseMPmp2)
                    .onChange(of: feedProfile.phases[5].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[5].pauseAPmp1)
                    .onChange(of: feedProfile.phases[5].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[5].pauseAPmp2)
                    .onChange(of: feedProfile.phases[5].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[5].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[5].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[5].feedSkimmer)
                    .onChange(of: feedProfile.phases[5].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[5].feedMPmp1)
                    .onChange(of: feedProfile.phases[5].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[5].feedMPmp2)
                    .onChange(of: feedProfile.phases[5].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[5].feedAPmp1)
                    .onChange(of: feedProfile.phases[5].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[5].feedAPmp2)
                    .onChange(of: feedProfile.phases[5].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 7", isExpanded: $phaseVisibility[6].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[6].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[6].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[6].pauseSkimmer)
                    .onChange(of: feedProfile.phases[6].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[6].pauseMPmp1)
                    .onChange(of: feedProfile.phases[6].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[6].pauseMPmp2)
                    .onChange(of: feedProfile.phases[6].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[6].pauseAPmp1)
                    .onChange(of: feedProfile.phases[6].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[6].pauseAPmp2)
                    .onChange(of: feedProfile.phases[6].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[6].subsection2) {
               DecNumTextField(duration: $feedProfile.phases[6].feedDuration, formatter: formatter)
               Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[6].feedSkimmer)
                    .onChange(of: feedProfile.phases[6].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[6].feedMPmp1)
                    .onChange(of: feedProfile.phases[6].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[6].feedMPmp2)
                    .onChange(of: feedProfile.phases[6].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[6].feedAPmp1)
                    .onChange(of: feedProfile.phases[6].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[6].feedAPmp2)
                    .onChange(of: feedProfile.phases[6].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 8", isExpanded: $phaseVisibility[7].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[7].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[7].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[7].pauseSkimmer)
                    .onChange(of: feedProfile.phases[7].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[7].pauseMPmp1)
                    .onChange(of: feedProfile.phases[7].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[7].pauseMPmp2)
                    .onChange(of: feedProfile.phases[7].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[7].pauseAPmp1)
                    .onChange(of: feedProfile.phases[7].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[7].pauseAPmp2)
                    .onChange(of: feedProfile.phases[7].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[7].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[7].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[7].feedSkimmer)
                    .onChange(of: feedProfile.phases[7].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[7].feedMPmp1)
                    .onChange(of: feedProfile.phases[7].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[7].feedMPmp2)
                    .onChange(of: feedProfile.phases[7].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[7].feedAPmp1)
                    .onChange(of: feedProfile.phases[7].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[7].feedAPmp2)
                    .onChange(of: feedProfile.phases[7].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 9", isExpanded: $phaseVisibility[8].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[8].subsection1) {
                DecNumTextField(duration: $feedProfile.phases[8].pauseDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[8].pauseSkimmer)
                    .onChange(of: feedProfile.phases[8].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[8].pauseMPmp1)
                    .onChange(of: feedProfile.phases[8].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[8].pauseMPmp2)
                    .onChange(of: feedProfile.phases[8].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[8].pauseAPmp1)
                    .onChange(of: feedProfile.phases[8].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[8].pauseAPmp2)
                    .onChange(of: feedProfile.phases[8].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[8].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[8].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[8].feedSkimmer)
                    .onChange(of: feedProfile.phases[8].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[8].feedMPmp1)
                    .onChange(of: feedProfile.phases[8].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[8].feedMPmp2)
                    .onChange(of: feedProfile.phases[8].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[8].feedAPmp1)
                    .onChange(of: feedProfile.phases[8].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[8].feedAPmp2)
                    .onChange(of: feedProfile.phases[8].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 10", isExpanded: $phaseVisibility[9].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[9].subsection1) {
               DecNumTextField(duration: $feedProfile.phases[9].pauseDuration, formatter: formatter)
               Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[9].pauseSkimmer)
                    .onChange(of: feedProfile.phases[9].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[9].pauseMPmp1)
                    .onChange(of: feedProfile.phases[9].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[9].pauseMPmp2)
                    .onChange(of: feedProfile.phases[9].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[9].pauseAPmp1)
                    .onChange(of: feedProfile.phases[9].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[9].pauseAPmp2)
                    .onChange(of: feedProfile.phases[9].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[9].subsection2) {
                DecNumTextField(duration: $feedProfile.phases[9].feedDuration, formatter: formatter)
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[9].feedSkimmer)
                    .onChange(of: feedProfile.phases[9].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump1.rawValue, isOn: $feedProfile.phases[9].feedMPmp1)
                    .onChange(of: feedProfile.phases[9].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[9].feedMPmp2)
                    .onChange(of: feedProfile.phases[9].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump1.rawValue, isOn: $feedProfile.phases[9].feedAPmp1)
                    .onChange(of: feedProfile.phases[9].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[9].feedAPmp2)
                    .onChange(of: feedProfile.phases[9].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

    }
}

struct FeedProfileDisplay: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var feedProfile: FeedProfile
    private var feedProfileGetData: FeedProfileGetData
    private var serverProfile: ServerProfile?
    @StateObject var displayData: FeedProfileDisplayData
    @State private var showExecutionAlertNotification = Bool(false)
    
    init(feedProfile: FeedProfile, serverProfile: ServerProfile?, feedProfileGetData: FeedProfileGetData) {
        self.feedProfile = feedProfile
        self.serverProfile = serverProfile
        self.feedProfileGetData = feedProfileGetData
        self._displayData = StateObject(wrappedValue: FeedProfileDisplayData(feedProfile: feedProfile))
    }

    var body: some View {
        ScrollView(.vertical) {
            FeedProfileDisplayChartView(displayData: displayData)
            if (serverProfile != nil) {
                Button("Update feed profile") {
                    _ = FeedProfilePostData(serverProfile: serverProfile, feedProfile: feedProfile)
                }
                .buttonStyle(.bordered)
            }
            FeedProfileDisplayListView(feedProfile: feedProfile, feedProfileDisplayData: displayData)
            if (serverProfile != nil) {
                Button("Execute feed profile") {
                    _ = FeedProfilePostExecute(serverProfile: serverProfile, profileIdToBeExecuted: feedProfile.profileId)
                    showExecutionAlertNotification = true
                }
                .buttonStyle(.bordered)
                .alert("Sent execution request to controller", isPresented: $showExecutionAlertNotification) {
                    Button("OK", role: .cancel) { }
                }
                Button("Delete feed profile") {
                    _ = FeedProfilePostRemove(serverProfile: serverProfile, nameToBeRemoved: feedProfile.profileName, feedProfileGetData: feedProfileGetData)
                    dismiss()
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

struct FeedProfileDisplay_Previews: PreviewProvider {
    static var previews: some View {
        let feedProfile = FeedProfile(feedStringProfile: FeedStringProfile(ProfileID: "99", ProfileName: "Preview", Pause01Duration: "1", Pause01Skimmer: FeedDevLabel.On.rawValue, Pause01MPmp1: FeedDevLabel.Off.rawValue, Pause01MPmp2: FeedDevLabel.Off.rawValue, Pause01APmp1: FeedDevLabel.Off.rawValue, Pause01APmp2: FeedDevLabel.Off.rawValue, Feed01Duration: FeedDevLabel.Off.rawValue, Feed01Skimmer: FeedDevLabel.Off.rawValue, Feed01MPmp1: FeedDevLabel.Off.rawValue, Feed01MPmp2: FeedDevLabel.Off.rawValue, Feed01APmp1: FeedDevLabel.Off.rawValue, Feed01APmp2: FeedDevLabel.Off.rawValue, Pause02Duration: FeedDevLabel.Off.rawValue, Pause02Skimmer: FeedDevLabel.Off.rawValue, Pause02MPmp1: FeedDevLabel.Off.rawValue, Pause02MPmp2: FeedDevLabel.Off.rawValue, Pause02APmp1: FeedDevLabel.Off.rawValue, Pause02APmp2: FeedDevLabel.Off.rawValue, Feed02Duration: FeedDevLabel.Off.rawValue, Feed02Skimmer: FeedDevLabel.Off.rawValue, Feed02MPmp1: FeedDevLabel.Off.rawValue, Feed02MPmp2: FeedDevLabel.Off.rawValue, Feed02APmp1: FeedDevLabel.Off.rawValue, Feed02APmp2: FeedDevLabel.Off.rawValue, Pause03Duration: FeedDevLabel.Off.rawValue, Pause03Skimmer: FeedDevLabel.Off.rawValue, Pause03MPmp1: FeedDevLabel.Off.rawValue, Pause03MPmp2: FeedDevLabel.Off.rawValue, Pause03APmp1: FeedDevLabel.Off.rawValue, Pause03APmp2: FeedDevLabel.Off.rawValue, Feed03Duration: FeedDevLabel.Off.rawValue, Feed03Skimmer: FeedDevLabel.Off.rawValue, Feed03MPmp1: FeedDevLabel.Off.rawValue, Feed03MPmp2: FeedDevLabel.Off.rawValue, Feed03APmp1: FeedDevLabel.Off.rawValue, Feed03APmp2: FeedDevLabel.Off.rawValue, Pause04Duration: FeedDevLabel.Off.rawValue, Pause04Skimmer: FeedDevLabel.Off.rawValue, Pause04MPmp1: FeedDevLabel.Off.rawValue, Pause04MPmp2: FeedDevLabel.Off.rawValue, Pause04APmp1: FeedDevLabel.Off.rawValue, Pause04APmp2: FeedDevLabel.Off.rawValue, Feed04Duration: FeedDevLabel.Off.rawValue, Feed04Skimmer: FeedDevLabel.Off.rawValue, Feed04MPmp1: FeedDevLabel.Off.rawValue, Feed04MPmp2: FeedDevLabel.Off.rawValue, Feed04APmp1: FeedDevLabel.Off.rawValue, Feed04APmp2: FeedDevLabel.Off.rawValue, Pause05Duration: FeedDevLabel.Off.rawValue, Pause05Skimmer: FeedDevLabel.Off.rawValue, Pause05MPmp1: FeedDevLabel.Off.rawValue, Pause05MPmp2: FeedDevLabel.Off.rawValue, Pause05APmp1: FeedDevLabel.Off.rawValue, Pause05APmp2: FeedDevLabel.Off.rawValue, Feed05Duration: FeedDevLabel.Off.rawValue, Feed05Skimmer: FeedDevLabel.Off.rawValue, Feed05MPmp1: FeedDevLabel.Off.rawValue, Feed05MPmp2: FeedDevLabel.Off.rawValue, Feed05APmp1: FeedDevLabel.Off.rawValue, Feed05APmp2: FeedDevLabel.Off.rawValue, Pause06Duration: FeedDevLabel.Off.rawValue, Pause06Skimmer: FeedDevLabel.Off.rawValue, Pause06MPmp1: FeedDevLabel.Off.rawValue, Pause06MPmp2: FeedDevLabel.Off.rawValue, Pause06APmp1: FeedDevLabel.Off.rawValue, Pause06APmp2: FeedDevLabel.Off.rawValue, Feed06Duration: FeedDevLabel.Off.rawValue, Feed06Skimmer: FeedDevLabel.Off.rawValue, Feed06MPmp1: FeedDevLabel.Off.rawValue, Feed06MPmp2: FeedDevLabel.Off.rawValue, Feed06APmp1: FeedDevLabel.Off.rawValue, Feed06APmp2: FeedDevLabel.Off.rawValue, Pause07Duration: FeedDevLabel.Off.rawValue, Pause07Skimmer: FeedDevLabel.Off.rawValue, Pause07MPmp1: FeedDevLabel.Off.rawValue, Pause07MPmp2: FeedDevLabel.Off.rawValue, Pause07APmp1: FeedDevLabel.Off.rawValue, Pause07APmp2: FeedDevLabel.Off.rawValue, Feed07Duration: FeedDevLabel.Off.rawValue, Feed07Skimmer: FeedDevLabel.Off.rawValue, Feed07MPmp1: FeedDevLabel.Off.rawValue, Feed07MPmp2: FeedDevLabel.Off.rawValue, Feed07APmp1: FeedDevLabel.Off.rawValue, Feed07APmp2: FeedDevLabel.Off.rawValue, Pause08Duration: FeedDevLabel.Off.rawValue, Pause08Skimmer: FeedDevLabel.Off.rawValue, Pause08MPmp1: FeedDevLabel.Off.rawValue, Pause08MPmp2: FeedDevLabel.Off.rawValue, Pause08APmp1: FeedDevLabel.Off.rawValue, Pause08APmp2: FeedDevLabel.Off.rawValue, Feed08Duration: FeedDevLabel.Off.rawValue, Feed08Skimmer: FeedDevLabel.Off.rawValue, Feed08MPmp1: FeedDevLabel.Off.rawValue, Feed08MPmp2: FeedDevLabel.Off.rawValue, Feed08APmp1: FeedDevLabel.Off.rawValue, Feed08APmp2: FeedDevLabel.Off.rawValue, Pause09Duration: FeedDevLabel.Off.rawValue, Pause09Skimmer: FeedDevLabel.Off.rawValue, Pause09MPmp1: FeedDevLabel.Off.rawValue, Pause09MPmp2: FeedDevLabel.Off.rawValue, Pause09APmp1: FeedDevLabel.Off.rawValue, Pause09APmp2: FeedDevLabel.Off.rawValue, Feed09Duration: FeedDevLabel.Off.rawValue, Feed09Skimmer: FeedDevLabel.Off.rawValue, Feed09MPmp1: FeedDevLabel.Off.rawValue, Feed09MPmp2: FeedDevLabel.Off.rawValue, Feed09APmp1: FeedDevLabel.Off.rawValue, Feed09APmp2: FeedDevLabel.Off.rawValue, Pause10Duration: FeedDevLabel.Off.rawValue, Pause10Skimmer: FeedDevLabel.Off.rawValue, Pause10MPmp1: FeedDevLabel.Off.rawValue, Pause10MPmp2: FeedDevLabel.Off.rawValue, Pause10APmp1: FeedDevLabel.Off.rawValue, Pause10APmp2: FeedDevLabel.Off.rawValue, Feed10Duration: FeedDevLabel.Off.rawValue, Feed10Skimmer: FeedDevLabel.Off.rawValue, Feed10MPmp1: FeedDevLabel.Off.rawValue, Feed10MPmp2: FeedDevLabel.Off.rawValue, Feed10APmp1: FeedDevLabel.Off.rawValue, Feed10APmp2: FeedDevLabel.Off.rawValue))
        FeedProfileDisplay(feedProfile: feedProfile, serverProfile: ServerProfile(), feedProfileGetData: FeedProfileGetData(serverProfile: ServerProfile()))
    }
}
