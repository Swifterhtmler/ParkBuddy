//
//  ParkingDiagram.swift
//  ParkBuddy
//

import SwiftUI

/// Top-down diagram specification for a parking step.
struct ParkingDiagramSpec: Hashable {
    var layout: DiagramLayout
    var userCar: DiagramCar
    var parkedCars: [DiagramCar] = []
    var emptySpotIndex: Int? = nil
    var motion: DiagramMotion? = nil
    var wheelHint: WheelHint = .straight
    var showsCheckZones: Bool = false

    var accessibilityDescription: String
}

enum DiagramLayout: Hashable {
    case perpendicular
    case parallel
    case angle
    case pullThrough
}

struct DiagramCar: Hashable {
    /// Normalized position (0–1) of the car center in the diagram.
    var x: CGFloat
    var y: CGFloat
    /// Rotation in degrees; 0 = nose points up.
    var angle: CGFloat
    var isUser: Bool = false
}

enum DiagramMotion: Hashable {
    case straight(DiagramDirection)
    case arc(DiagramDirection, tightness: CGFloat)
}

enum DiagramDirection: Hashable {
    case forward, backward, left, right
}

enum WheelHint: Hashable {
    case straight, left, right
}

// MARK: - Presets per guide step

enum ParkingDiagrams {
    static func spec(for guideID: String, stepID: Int) -> ParkingDiagramSpec {
        switch guideID {
        case "reverse-perpendicular": return reversePerpendicular(stepID)
        case "front-in-perpendicular": return frontIn(stepID)
        case "parallel": return parallel(stepID)
        case "angle": return angle(stepID)
        case "pull-through": return pullThrough(stepID)
        case "backing-out": return backingOut(stepID)
        default: return ParkingDiagrams.placeholder
        }
    }

    static let placeholder = ParkingDiagramSpec(
        layout: .perpendicular,
        userCar: DiagramCar(x: 0.5, y: 0.25, angle: 0),
        accessibilityDescription: "Top-down view of a parking lot with your car in the aisle."
    )

    // MARK: Reverse perpendicular

    private static func reversePerpendicular(_ step: Int) -> ParkingDiagramSpec {
        let neighbors: [DiagramCar] = [
            DiagramCar(x: 0.35, y: 0.72, angle: 0),
            DiagramCar(x: 0.65, y: 0.72, angle: 0)
        ]
        switch step {
        case 1:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.78, y: 0.28, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .straight(.forward),
                accessibilityDescription: "Your car passes the empty middle spot in the aisle, aligned beside the rear of the parked car."
            )
        case 2:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.78, y: 0.28, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                showsCheckZones: true,
                accessibilityDescription: "Your car is stopped beside the spot with check zones shown behind and beside the vehicle."
            )
        case 3:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.72, y: 0.34, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .straight(.backward),
                wheelHint: .straight,
                accessibilityDescription: "Your car backs straight toward the empty spot with the wheels straight."
            )
        case 4:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.58, y: 0.48, angle: 125),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .arc(.backward, tightness: 0.7),
                wheelHint: .right,
                accessibilityDescription: "Your car turns into the spot while reversing, wheels turned toward the space."
            )
        case 5:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.62, angle: 15),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .arc(.backward, tightness: 0.4),
                wheelHint: .left,
                accessibilityDescription: "Your car is partly in the spot, counter-steering to straighten between the lines."
            )
        case 6:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.72, angle: 0),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                accessibilityDescription: "Your car is centered in the spot, parallel to the neighboring vehicles."
            )
        default: return ParkingDiagrams.placeholder
        }
    }

    // MARK: Front in

    private static func frontIn(_ step: Int) -> ParkingDiagramSpec {
        let neighbors: [DiagramCar] = [
            DiagramCar(x: 0.35, y: 0.72, angle: 0),
            DiagramCar(x: 0.65, y: 0.72, angle: 0)
        ]
        switch step {
        case 1:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.22, y: 0.30, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .straight(.forward),
                accessibilityDescription: "Your car approaches from the aisle with a wide angle toward the empty middle spot."
            )
        case 2:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.30, y: 0.32, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                showsCheckZones: true,
                accessibilityDescription: "Your car is angled toward the spot with check zones behind the vehicle."
            )
        case 3:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.42, y: 0.40, angle: 55),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .arc(.forward, tightness: 0.6),
                wheelHint: .right,
                accessibilityDescription: "Your car turns its nose into the spot as the front clears the neighboring car."
            )
        case 4:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.55, angle: 20),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .straight(.forward),
                accessibilityDescription: "Your car creeps forward into the spot, staying between the side lines."
            )
        case 5:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.65, angle: 5),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                wheelHint: .left,
                accessibilityDescription: "Your car straightens early while still moving forward into the bay."
            )
        case 6:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.72, angle: 0),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                accessibilityDescription: "Your car is centered in the spot facing the end of the bay."
            )
        default: return ParkingDiagrams.placeholder
        }
    }

    // MARK: Parallel

    private static func parallel(_ step: Int) -> ParkingDiagramSpec {
        let front = DiagramCar(x: 0.62, y: 0.55, angle: 0)
        let rear = DiagramCar(x: 0.22, y: 0.55, angle: 0)
        switch step {
        case 1:
            return ParkingDiagramSpec(
                layout: .parallel,
                userCar: DiagramCar(x: 0.72, y: 0.38, angle: 0),
                parkedCars: [front, rear],
                motion: .straight(.forward),
                accessibilityDescription: "Your car is parallel to the front car, offset from the curb beside the empty space."
            )
        case 2:
            return ParkingDiagramSpec(
                layout: .parallel,
                userCar: DiagramCar(x: 0.58, y: 0.38, angle: 0),
                parkedCars: [front, rear],
                accessibilityDescription: "Your rear bumper aligns with the rear bumper of the car ahead of the space."
            )
        case 3:
            return ParkingDiagramSpec(
                layout: .parallel,
                userCar: DiagramCar(x: 0.48, y: 0.46, angle: -42),
                parkedCars: [front, rear],
                motion: .arc(.backward, tightness: 0.75),
                wheelHint: .right,
                accessibilityDescription: "Your car reverses at an angle toward the curb with the wheel turned toward the curb."
            )
        case 4:
            return ParkingDiagramSpec(
                layout: .parallel,
                userCar: DiagramCar(x: 0.40, y: 0.52, angle: -18),
                parkedCars: [front, rear],
                motion: .straight(.backward),
                wheelHint: .straight,
                accessibilityDescription: "Your car continues backing with the wheels straightened at about forty-five degrees to the curb."
            )
        case 5:
            return ParkingDiagramSpec(
                layout: .parallel,
                userCar: DiagramCar(x: 0.36, y: 0.56, angle: 8),
                parkedCars: [front, rear],
                motion: .arc(.backward, tightness: 0.5),
                wheelHint: .left,
                accessibilityDescription: "Your car counter-steers so the front swings into the space without hitting the car ahead."
            )
        case 6:
            return ParkingDiagramSpec(
                layout: .parallel,
                userCar: DiagramCar(x: 0.42, y: 0.54, angle: 0),
                parkedCars: [front, rear],
                motion: .straight(.forward),
                accessibilityDescription: "Your car pulls forward slightly to center in the parallel space."
            )
        case 7:
            return ParkingDiagramSpec(
                layout: .parallel,
                userCar: DiagramCar(x: 0.42, y: 0.58, angle: 0),
                parkedCars: [front, rear],
                accessibilityDescription: "Your car is parallel to the curb, evenly spaced between the cars front and rear."
            )
        default: return ParkingDiagrams.placeholder
        }
    }

    // MARK: Angle

    private static func angle(_ step: Int) -> ParkingDiagramSpec {
        let neighbors: [DiagramCar] = [
            DiagramCar(x: 0.28, y: 0.68, angle: 45),
            DiagramCar(x: 0.72, y: 0.68, angle: 45)
        ]
        switch step {
        case 1:
            return ParkingDiagramSpec(
                layout: .angle,
                userCar: DiagramCar(x: 0.50, y: 0.22, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                accessibilityDescription: "Angled parking bays with an empty middle space and a directional arrow painted on the ground."
            )
        case 2:
            return ParkingDiagramSpec(
                layout: .angle,
                userCar: DiagramCar(x: 0.78, y: 0.30, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .straight(.forward),
                accessibilityDescription: "Your car approaches from the open side of the angled empty bay."
            )
        case 3:
            return ParkingDiagramSpec(
                layout: .angle,
                userCar: DiagramCar(x: 0.70, y: 0.34, angle: 90),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                showsCheckZones: true,
                accessibilityDescription: "Your car waits beside the bay with check zones around the vehicle."
            )
        case 4:
            return ParkingDiagramSpec(
                layout: .angle,
                userCar: DiagramCar(x: 0.55, y: 0.48, angle: 58),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .arc(.forward, tightness: 0.55),
                wheelHint: .right,
                accessibilityDescription: "Your car follows a smooth arc matching the angle of the parking lines."
            )
        case 5:
            return ParkingDiagramSpec(
                layout: .angle,
                userCar: DiagramCar(x: 0.50, y: 0.60, angle: 45),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                motion: .straight(.forward),
                accessibilityDescription: "Your car moves slowly into the angled bay between the side lines."
            )
        case 6:
            return ParkingDiagramSpec(
                layout: .angle,
                userCar: DiagramCar(x: 0.50, y: 0.68, angle: 45),
                parkedCars: neighbors,
                emptySpotIndex: 1,
                accessibilityDescription: "Your car is aligned with the angled stall markings."
            )
        default: return ParkingDiagrams.placeholder
        }
    }

    // MARK: Pull through

    private static func pullThrough(_ step: Int) -> ParkingDiagramSpec {
        switch step {
        case 1:
            return ParkingDiagramSpec(
                layout: .pullThrough,
                userCar: DiagramCar(x: 0.50, y: 0.18, angle: 0),
                parkedCars: [],
                emptySpotIndex: 0,
                accessibilityDescription: "Two empty perpendicular spots in a row, front and back, with no car blocking the path through."
            )
        case 2:
            return ParkingDiagramSpec(
                layout: .pullThrough,
                userCar: DiagramCar(x: 0.50, y: 0.22, angle: 0),
                parkedCars: [
                    DiagramCar(x: 0.25, y: 0.55, angle: 0),
                    DiagramCar(x: 0.75, y: 0.55, angle: 0)
                ],
                emptySpotIndex: 0,
                showsCheckZones: true,
                accessibilityDescription: "Your car at the first bay with check zones toward the far aisle."
            )
        case 3:
            return ParkingDiagramSpec(
                layout: .pullThrough,
                userCar: DiagramCar(x: 0.50, y: 0.42, angle: 0),
                parkedCars: [],
                emptySpotIndex: 0,
                motion: .straight(.forward),
                accessibilityDescription: "Your car drives straight into the first spot with wheels straight."
            )
        case 4:
            return ParkingDiagramSpec(
                layout: .pullThrough,
                userCar: DiagramCar(x: 0.50, y: 0.58, angle: 0),
                parkedCars: [],
                motion: .straight(.forward),
                accessibilityDescription: "Your car continues forward through into the second spot without stopping."
            )
        case 5:
            return ParkingDiagramSpec(
                layout: .pullThrough,
                userCar: DiagramCar(x: 0.50, y: 0.78, angle: 180),
                parkedCars: [],
                emptySpotIndex: 1,
                accessibilityDescription: "Your car is centered in the second spot, facing out toward the aisle for an easy exit."
            )
        default: return ParkingDiagrams.placeholder
        }
    }

    // MARK: Back out

    private static func backingOut(_ step: Int) -> ParkingDiagramSpec {
        let neighbors: [DiagramCar] = [
            DiagramCar(x: 0.30, y: 0.72, angle: 0),
            DiagramCar(x: 0.70, y: 0.72, angle: 0)
        ]
        switch step {
        case 1:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.72, angle: 0),
                parkedCars: neighbors,
                showsCheckZones: true,
                accessibilityDescription: "Your car is parked in the spot with check zones behind and to both sides."
            )
        case 2:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.66, angle: 0),
                parkedCars: neighbors,
                motion: .straight(.backward),
                accessibilityDescription: "Your car reverses slowly straight out of the spot."
            )
        case 3:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.50, y: 0.52, angle: 0),
                parkedCars: neighbors,
                motion: .straight(.backward),
                accessibilityDescription: "Your car has backed enough to see past the neighboring vehicles into the aisle."
            )
        case 4:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.42, y: 0.40, angle: -55),
                parkedCars: neighbors,
                motion: .arc(.backward, tightness: 0.65),
                wheelHint: .left,
                accessibilityDescription: "Your car turns toward the aisle while continuing to reverse."
            )
        case 5:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.35, y: 0.30, angle: -90),
                parkedCars: neighbors,
                wheelHint: .straight,
                accessibilityDescription: "Your car is straight in the aisle, stopped before merging into traffic."
            )
        case 6:
            return ParkingDiagramSpec(
                layout: .perpendicular,
                userCar: DiagramCar(x: 0.28, y: 0.28, angle: -90),
                parkedCars: neighbors,
                motion: .straight(.forward),
                accessibilityDescription: "Your car merges forward into the aisle when the path is clear."
            )
        default: return ParkingDiagrams.placeholder
        }
    }
}
