//
//  WorkoutModel.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 15.09.2026.
//

import Foundation

final class WorkoutModel {
    
    var character: Character
    var workoutDuration: Int
    var exercisesCount: Int
    var currentExerciseIndex: Int = 0
    let workoutType: WorkoutType

    var exerciseModels: [ExerciseModel] = []

    init(character: Character, workoutDuration: Int, exercisesCount: Int, workoutType: WorkoutType) {
        self.character = character
        self.workoutDuration = workoutDuration
        self.exercisesCount = exercisesCount
        self.workoutType = workoutType
        let workout = DataManager(character: character, totalDuration: workoutDuration, userExercisesCount: exercisesCount, workoutType: workoutType)
        exerciseModels = workout.getWorkoutExercises()
    }
}
