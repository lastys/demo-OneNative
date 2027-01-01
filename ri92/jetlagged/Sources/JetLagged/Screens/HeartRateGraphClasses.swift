import Foundation

import SwiftUI

struct Graph: View {
    var listData: [HeartRateData]
    var waveLineColors: [Color] = JetLaggedTheme.extraColors.heartWave
    var pathBackground: Color = JetLaggedTheme.extraColors.heartWaveBackground

    var body: some View {
        VStack {
            if waveLineColors.count < 2 {
                throw()
                IllegalArgumentException("waveLineColors requires 2+ colors; \(waveLineColors)")
            }
            ZStack(alignment: .topLeading) {}
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .drawWithCache { cache in
                    let paths = generateSmoothPath(listData, cache.canvasSize)
                    let lineBrush = Brush.verticalGradient(colors: waveLineColors)
                    return cache.onDrawBehind { scope in
                        scope.drawPath(path: paths.1, color: pathBackground, style: DrawStyle.fill)
                        scope.drawPath(path: paths.0, brush: lineBrush, style: DrawStyle.stroke(width: scope.toPx(2)))
                    }
                }
        }
    }
}

// from global.generateSmoothPath
func generateSmoothPath(_ data: [HeartRateData], _ size: Size) -> (DrawPath, DrawPath) {
    let path = DrawPath()
    let variancePath = DrawPath()
    let totalSeconds: Int = 60 * 60 * 24
    let widthPerSecond: CGFloat = size.width / CGFloat(totalSeconds)
    let maxValue: Int = data.max(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount
    let minValue: Int = data.min(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount
    let graphTop: Int = (CGFloat((maxValue + 5)) / 10.0).roundedToInt() * 10
    let graphBottom: Int = (CGFloat(minValue) / 10.0).truncatedToInt() * 10
    let range: Int = graphTop - graphBottom
    let heightPxPerAmount: CGFloat = size.height / CGFloat(range)
    var previousX: CGFloat = 0.0
    var previousY: CGFloat = size.height
    var previousMaxX: CGFloat = 0.0
    var previousMaxY: CGFloat = size.height
    let groupedMeasurements: [DataPoint] = Array(stride(from: 0, through: numberEntries, by: 1)).map { (bracketStart: Int) -> [HeartRateData] in heartRateGraphData.filter { (item: HeartRateData) -> Bool in (item.date.toSecondOfDay() >= bracketStart * bracketInSeconds && item.date.toSecondOfDay() <= (bracketStart + 1) * bracketInSeconds) } }.map { (heartRates: [HeartRateData]) -> DataPoint in
        if heartRates.isEmpty {
            return DataPoint.NoMeasurement
        } else {
            return DataPoint.Measurement(heartRates.map { (item: HeartRateData) -> Int in item.date.toSecondOfDay() }.average().roundedToInt(), heartRates.min(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount, heartRates.max(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount, heartRates.map { (item: HeartRateData) -> Int in item.amount }.average().roundedToInt())
        }
    }
    for (i, dataPoint) in groupedMeasurements.enumerated() {
        if i == 0, case let .Measurement(_, _, dataPointMaxHeartRate, dataPointAverageHeartRate) = dataPoint {
            path.moveTo(x: 0.0, y: size.height - CGFloat((dataPointAverageHeartRate - graphBottom)) * heightPxPerAmount)
            variancePath.moveTo(x: 0.0, y: size.height - CGFloat((dataPointMaxHeartRate - graphBottom)) * heightPxPerAmount)
        }
        if case let .Measurement(dataPointAverageMeasurementTime, _, dataPointMaxHeartRate, dataPointAverageHeartRate) = dataPoint {
            let x: CGFloat = CGFloat(dataPointAverageMeasurementTime) * widthPerSecond
            let y: CGFloat = size.height - CGFloat((dataPointAverageHeartRate - graphBottom)) * heightPxPerAmount
            let controlPoint1 = Offset(x: (x + previousX) / 2.0, y: previousY)
            let controlPoint2 = Offset(x: (x + previousX) / 2.0, y: y)
            path.cubicTo(x1: controlPoint1.x, y1: controlPoint1.y, x2: controlPoint2.x, y2: controlPoint2.y, x3: x, y3: y)
            previousX = x
            previousY = y
            let maxX: CGFloat = CGFloat(dataPointAverageMeasurementTime) * widthPerSecond
            let maxY: CGFloat = size.height - CGFloat((dataPointMaxHeartRate - graphBottom)) * heightPxPerAmount
            let maxControlPoint1 = Offset(x: (maxX + previousMaxX) / 2.0, y: previousMaxY)
            let maxControlPoint2 = Offset(x: (maxX + previousMaxX) / 2.0, y: maxY)
            variancePath.cubicTo(x1: maxControlPoint1.x, y1: maxControlPoint1.y, x2: maxControlPoint2.x, y2: maxControlPoint2.y, x3: maxX, y3: maxY)
            previousMaxX = maxX
            previousMaxY = maxY
        }
    }
    var previousMinX: CGFloat = size.width
    var previousMinY: CGFloat = size.height
    for (index, dataPoint) in Array(groupedMeasurements.reversed()).enumerated() {
        let i: Int = 47 - index
        if i == 47, case let .Measurement(_, dataPointMinHeartRate, _, _) = dataPoint {
            variancePath.moveTo(x: size.width, y: size.height - CGFloat((dataPointMinHeartRate - graphBottom)) * heightPxPerAmount)
        }
        if case let .Measurement(dataPointAverageMeasurementTime, dataPointMinHeartRate, _, _) = dataPoint {
            let minX: CGFloat = CGFloat(dataPointAverageMeasurementTime) * widthPerSecond
            let minY: CGFloat = size.height - CGFloat((dataPointMinHeartRate - graphBottom)) * heightPxPerAmount
            let minControlPoint1 = Offset(x: (minX + previousMinX) / 2.0, y: previousMinY)
            let minControlPoint2 = Offset(x: (minX + previousMinX) / 2.0, y: minY)
            variancePath.cubicTo(x1: minControlPoint1.x, y1: minControlPoint1.y, x2: minControlPoint2.x, y2: minControlPoint2.y, x3: minX, y3: minY)
            previousMinX = minX
            previousMinY = minY
        }
    }
    return (path, variancePath)
}

indirect enum DataPoint: Hashable {
    case NoMeasurement
    case Measurement(Int, Int, Int, Int)
}

