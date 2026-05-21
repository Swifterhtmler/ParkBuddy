//
//  ParkingGuide.swift
//  ParkBuddy
//

import SwiftUI

struct ParkingStep: Identifiable, Hashable {
    let id: Int
    let title: String
    let instruction: String
    let symbolName: String
}

struct ParkingGuide: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let symbolName: String
    let accent: Color
    let steps: [ParkingStep]
}

enum ParkingGuideCatalog {
    static let all: [ParkingGuide] = [
        reversePerpendicular,
        frontInPerpendicular,
        parallel,
        angleParking,
        pullThrough,
        backingOut
    ]

    static let reversePerpendicular = ParkingGuide(
        id: "reverse-perpendicular",
        title: "Reverse In",
        subtitle: "Back into a perpendicular spot",
        symbolName: "arrow.uturn.backward.circle.fill",
        accent: .blue,
        steps: [
            ParkingStep(id: 1, title: "Position", instruction: "Drive past the empty spot until your rear bumper lines up with the car parked beside it.", symbolName: "car.side.fill"),
            ParkingStep(id: 2, title: "Signal & Check", instruction: "Turn on your signal. Check mirrors and blind spots for pedestrians and traffic.", symbolName: "eye.fill"),
            ParkingStep(id: 3, title: "Start Backing", instruction: "Shift to reverse. Move slowly. Keep your wheel straight at first.", symbolName: "arrow.backward.circle.fill"),
            ParkingStep(id: 4, title: "Turn In", instruction: "When your rear wheels reach the spot, turn the wheel fully toward the space.", symbolName: "steeringwheel"),
            ParkingStep(id: 5, title: "Straighten", instruction: "As the car enters the spot, counter-steer to straighten. Watch both sides in mirrors.", symbolName: "arrow.left.and.right"),
            ParkingStep(id: 6, title: "Center & Stop", instruction: "Roll in until centered between lines. Stop before touching the curb or wall.", symbolName: "parkingsign.circle.fill")
        ]
    )

    static let frontInPerpendicular = ParkingGuide(
        id: "front-in-perpendicular",
        title: "Front In",
        subtitle: "Drive forward into a perpendicular spot",
        symbolName: "arrow.up.circle.fill",
        accent: .teal,
        steps: [
            ParkingStep(id: 1, title: "Approach Wide", instruction: "Approach from the lane side with enough room to swing the nose into the space.", symbolName: "arrow.turn.up.right"),
            ParkingStep(id: 2, title: "Signal & Check", instruction: "Signal toward the spot. Check mirrors and look for pedestrians crossing behind you.", symbolName: "eye.fill"),
            ParkingStep(id: 3, title: "Aim the Nose", instruction: "Turn the wheel toward the space when your front bumper clears the neighboring car.", symbolName: "steeringwheel"),
            ParkingStep(id: 4, title: "Creep Forward", instruction: "Move slowly forward. Glance at the side mirror to stay inside the lines.", symbolName: "arrow.forward.circle.fill"),
            ParkingStep(id: 5, title: "Straighten Early", instruction: "Straighten the wheel before you are fully in so you do not cross the far line.", symbolName: "arrow.left.and.right"),
            ParkingStep(id: 6, title: "Final Position", instruction: "Stop with equal space on both sides. Leave room if a wall or curb is ahead.", symbolName: "parkingsign.circle.fill")
        ]
    )

    static let parallel = ParkingGuide(
        id: "parallel",
        title: "Parallel",
        subtitle: "Park along the curb between two cars",
        symbolName: "road.lanes",
        accent: .indigo,
        steps: [
            ParkingStep(id: 1, title: "Pull Alongside", instruction: "Stop parallel to the car in front of the space, about 2–3 feet (60–90 cm) away.", symbolName: "car.side.fill"),
            ParkingStep(id: 2, title: "Align Bumpers", instruction: "Line up your rear bumper with the rear bumper of the front car.", symbolName: "ruler"),
            ParkingStep(id: 3, title: "Reverse & Turn", instruction: "Shift to reverse. Turn the wheel fully toward the curb and back slowly.", symbolName: "arrow.uturn.backward"),
            ParkingStep(id: 4, title: "Straighten Back", instruction: "When your car is at roughly 45°, straighten the wheel and keep backing.", symbolName: "arrow.left.and.right"),
            ParkingStep(id: 5, title: "Counter-Steer", instruction: "Turn the wheel away from the curb to swing the front in without hitting the car ahead.", symbolName: "steeringwheel"),
            ParkingStep(id: 6, title: "Adjust Forward", instruction: "If needed, pull forward slightly while straightening to center in the space.", symbolName: "arrow.up.circle"),
            ParkingStep(id: 7, title: "Final Gap", instruction: "Leave roughly one foot (30 cm) from the curb and even gaps front and rear.", symbolName: "parkingsign.circle.fill")
        ]
    )

    static let angleParking = ParkingGuide(
        id: "angle",
        title: "Angle / Diagonal",
        subtitle: "Back or drive into a slanted bay",
        symbolName: "arrow.turn.down.right",
        accent: .orange,
        steps: [
            ParkingStep(id: 1, title: "Read the Lines", instruction: "Note whether the bay expects nose-in or tail-in. Follow the painted arrow if present.", symbolName: "arrow.triangle.turn.up.right.diamond.fill"),
            ParkingStep(id: 2, title: "Approach on the Open Side", instruction: "Drive on the side that gives the widest swing into the angled space.", symbolName: "car.side.fill"),
            ParkingStep(id: 3, title: "Signal & Scan", instruction: "Signal and check mirrors, blind spots, and anyone walking between cars.", symbolName: "eye.fill"),
            ParkingStep(id: 4, title: "Match the Angle", instruction: "Turn the wheel so your car follows the bay angle—usually a single smooth arc.", symbolName: "steeringwheel"),
            ParkingStep(id: 5, title: "Creep In", instruction: "Move slowly. Use mirrors to keep tires inside the lines on both sides.", symbolName: "arrow.down.forward.circle.fill"),
            ParkingStep(id: 6, title: "Straighten in Bay", instruction: "Align with the stall markings. Stop before the wheel stop or end curb.", symbolName: "parkingsign.circle.fill")
        ]
    )

    static let pullThrough = ParkingGuide(
        id: "pull-through",
        title: "Pull Through",
        subtitle: "Drive through to face out for an easy exit",
        symbolName: "arrow.right.arrow.left.circle.fill",
        accent: .green,
        steps: [
            ParkingStep(id: 1, title: "Pick Two Empty Bays", instruction: "Choose a spot with an empty space directly ahead so you can drive straight through.", symbolName: "square.grid.2x2.fill"),
            ParkingStep(id: 2, title: "Signal & Check", instruction: "Signal into the first bay. Confirm the far lane is clear of cars and pedestrians.", symbolName: "eye.fill"),
            ParkingStep(id: 3, title: "Drive In Straight", instruction: "Enter the first space slowly with the wheel straight, staying centered in the lines.", symbolName: "arrow.forward.circle.fill"),
            ParkingStep(id: 4, title: "Continue Through", instruction: "Keep moving forward into the second bay without stopping if the path is clear.", symbolName: "arrow.right.circle.fill"),
            ParkingStep(id: 5, title: "Stop Facing Out", instruction: "Center in the second bay facing the aisle. You are ready for a simple forward exit.", symbolName: "parkingsign.circle.fill")
        ]
    )

    static let backingOut = ParkingGuide(
        id: "backing-out",
        title: "Back Out",
        subtitle: "Leave a perpendicular or angle spot safely",
        symbolName: "arrow.uturn.backward.circle",
        accent: .purple,
        steps: [
            ParkingStep(id: 1, title: "Before You Move", instruction: "Adjust mirrors. Look over both shoulders. Pedestrians often pass behind parked cars.", symbolName: "eye.fill"),
            ParkingStep(id: 2, title: "Reverse Slowly", instruction: "Shift to reverse. Release the brake gently. Keep speed walking-pace or slower.", symbolName: "arrow.backward.circle.fill"),
            ParkingStep(id: 3, title: "Clear the Pillar", instruction: "Back until you can see down the aisle past neighboring vehicles in your mirrors.", symbolName: "car.side.rear.open"),
            ParkingStep(id: 4, title: "Steer Toward the Aisle", instruction: "Turn the wheel toward the direction you want to enter the lane.", symbolName: "steeringwheel"),
            ParkingStep(id: 5, title: "Straighten & Stop", instruction: "Straighten once aligned with traffic flow. Stop and yield before entering the lane.", symbolName: "hand.raised.fill"),
            ParkingStep(id: 6, title: "Merge When Clear", instruction: "Signal, check again, and pull out only when the aisle is clear.", symbolName: "arrow.turn.up.right")
        ]
    )
}
