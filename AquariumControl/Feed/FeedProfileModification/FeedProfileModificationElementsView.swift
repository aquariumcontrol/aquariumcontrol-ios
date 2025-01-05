//
//  FeedProfileModificationElements.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI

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

struct FeedProfileModificationElementsView<ViewModel>: View where ViewModel: FeedProfileProvider {
    @State var phaseVisibility = Array(repeating: PhaseVisibility(), count: 10)
    @State var pauseDurationStrings: [String]
    @State var feedDurationStrings: [String]
    
    @ObservedObject var feedProfile: ViewModel

    private var feedProfileDisplayData: FeedProfileDisplayData
    private let formatter = NumberFormatter()

    init(feedProfile: ViewModel, feedProfileDisplayData: FeedProfileDisplayData) {
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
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
                DecNumTextFieldView(duration: $feedProfile.phases[0].pauseDuration, formatter: formatter, title: "Duration", unit:"seconds")
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[0].pauseSkimmer)
                    .onChange(of: feedProfile.phases[0].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile)
                        print ("Toggle clicked")}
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
                DecNumTextFieldView(duration: $feedProfile.phases[0].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[1].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[1].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[2].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[2].pauseSkimmer)
                    .onChange(of: feedProfile.phases[2].pauseSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].pauseMPmp2)
                    .onChange(of: feedProfile.phases[2].pauseMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].pauseMPmp2)
                    .onChange(of: feedProfile.phases[2].pauseMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].pauseAPmp2)
                    .onChange(of: feedProfile.phases[2].pauseAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].pauseAPmp2)
                    .onChange(of: feedProfile.phases[2].pauseAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
            DisclosureGroup("Feed", isExpanded: $phaseVisibility[2].subsection2) {
                DecNumTextFieldView(duration: $feedProfile.phases[2].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
                Toggle(FeedDevLabel.Skimmer.rawValue, isOn: $feedProfile.phases[2].feedSkimmer)
                    .onChange(of: feedProfile.phases[2].feedSkimmer) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].feedMPmp2)
                    .onChange(of: feedProfile.phases[2].feedMPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.MainPump2.rawValue, isOn: $feedProfile.phases[2].feedMPmp2)
                    .onChange(of: feedProfile.phases[2].feedMPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].feedAPmp2)
                    .onChange(of: feedProfile.phases[2].feedAPmp1) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
                Toggle(FeedDevLabel.AuxPump2.rawValue, isOn: $feedProfile.phases[2].feedAPmp2)
                    .onChange(of: feedProfile.phases[2].feedAPmp2) { state in feedProfileDisplayData.update(feedProfile: feedProfile) }
                    .padding(sides: [.left, .right])
            }.padding(sides: [.left, .right])
        }.padding(sides: [.left, .right])

        DisclosureGroup("Phase 4", isExpanded: $phaseVisibility[3].section) {
            DisclosureGroup("Pause", isExpanded: $phaseVisibility[3].subsection1) {
                DecNumTextFieldView(duration: $feedProfile.phases[3].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[3].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[4].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[4].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[5].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[5].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[6].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
               DecNumTextFieldView(duration: $feedProfile.phases[6].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[7].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[7].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[8].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[8].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
               DecNumTextFieldView(duration: $feedProfile.phases[9].pauseDuration, formatter: formatter, title: "Duration", unit: "seconds")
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
                DecNumTextFieldView(duration: $feedProfile.phases[9].feedDuration, formatter: formatter, title: "Duration", unit: "seconds")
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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct FeedProfileModificationElementsView_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedProfileModificationElementsPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedProfileChart - standard", state: FeedProfileModificationElementsPreviewState())
            ],
            configure: { state in
                FeedProfileModificationElementsView(feedProfile: state.feedProfileMockData, feedProfileDisplayData: state.feedProfileDisplayData)
            }
        )
    }
    
    struct FeedProfileModificationElementsPreviewState {
        var feedProfileMockData = FeedProfileMockData()
        var feedProfileDisplayData = FeedProfileDisplayData(feedProfile: FeedProfileMockData())
    }
}
#endif
