//
//  HeatingDailyStatsDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import Foundation
import Observation

/// A protocol that defines the data required for the heating statistics view.
protocol HeatingStatsDataProtocol: Observable, AnyObject {
    /// The data series for the ambient temperature daily statistics.
    @MainActor var ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    /// The name of the ambient temperature daily statistics data series.
    @MainActor var ambientTemperatureDailyStatsDataSeriesName: String { get }
    /// The X-axis unit for the ambient temperature daily statistics.
    @MainActor var ambientTemperatureDailyStatsDataSeriesXUnit: String { get }
    /// The Y-axis unit for the ambient temperature daily statistics.
    @MainActor var ambientTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    /// The data series for the water temperature daily statistics.
    @MainActor var waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    /// The name of the water temperature daily statistics data series.
    @MainActor var waterTemperatureDailyStatsDataSeriesName: String { get }
    /// The X-axis unit for the water temperature daily statistics.
    @MainActor var waterTemperatureDailyStatsDataSeriesXUnit: String { get }
    /// The Y-axis unit for the water temperature daily statistics.
    @MainActor var waterTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    /// The data series for the energy daily statistics.
    @MainActor var energyDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    /// The name of the energy daily statistics data series.
    @MainActor var energyDailyStatsDataSeriesName: String { get }
    /// The X-axis unit for the energy daily statistics.
    @MainActor var energyDailyStatsDataSeriesXUnit: String { get }
    /// The Y-axis unit for the energy daily statistics.
    @MainActor var energyDailyStatsDataSeriesYUnit: String { get }
    
    /// The Y-axis scale for the temperature chart.
    @MainActor var temperatureYScale: [Double] { get }
    /// The Y-axis scale for the energy chart.
    @MainActor var energyYScale: [Double] { get }
}
