//
//  Receipe.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import Foundation
struct
Receipe: Identifiable, Codable {
    let id: String
    let image: String
    let name: String
    let instructions: String
    let time: Int
    
    init(id: String, name: String, image: String, instructions: String, time: Int) {
        
    
    self.id = id
    self.name = name
    self.image = image
    self.instructions = instructions
    self.time = time
}
}
extension Receipe {
    static var mockReceipes = [
        Receipe(id: UUID().uuidString, name: " Griled Chickenn", image: "chicken", instructions: "To prepare a classic steak and potatoes meal, start by preheating your oven to 400°F for the potatoes. Wash and cut the potatoes into wedges, toss them with olive oil, salt, pepper, and your choice of herbs like rosemary or thyme. Spread them on a baking sheet and roast until golden and crispy, about 25-30 minutes, turning halfway through. Meanwhile, take your steak out of the fridge and let it come to room temperature for about 20 minutes. Season it generously with salt and pepper. Heat a cast-iron skillet over high heat and add a splash of oil. Sear the steak for about 3-4 minutes on each side for medium-rare, or longer depending on the thickness and your preference. Let the steak rest for a few minutes before slicing. Serve with the roasted potatoes and a side of steamed vegetables or a fresh salad for a complete meal.", time: 40),
        Receipe(id: UUID().uuidString, name: "Steak and Potatoes", image: "cacke", instructions: "To prepare a classic steak and potatoes meal, start by preheating your oven to 400°F for the potatoes. Wash and cut the potatoes into wedges, toss them with olive oil, salt, pepper, and your choice of herbs like rosemary or thyme. Spread them on a baking sheet and roast until golden and crispy, about 25-30 minutes, turning halfway through. Meanwhile, take your steak out of the fridge and let it come to room temperature for about 20 minutes. Season it generously with salt and pepper. Heat a cast-iron skillet over high heat and add a splash of oil. Sear the steak for about 3-4 minutes on each side for medium-rare, or longer depending on the thickness and your preference. Let the steak rest for a few minutes before slicing. Serve with the roasted potatoes and a side of steamed vegetables or a fresh salad for a complete meal.", time: 40),
        Receipe(id: UUID().uuidString, name: "Steak and Potatoes", image: "paneer", instructions: "To prepare a classic steak and potatoes meal, start by preheating your oven to 400°F for the potatoes. Wash and cut the potatoes into wedges, toss them with olive oil, salt, pepper, and your choice of herbs like rosemary or thyme. Spread them on a baking sheet and roast until golden and crispy, about 25-30 minutes, turning halfway through. Meanwhile, take your steak out of the fridge and let it come to room temperature for about 20 minutes. Season it generously with salt and pepper. Heat a cast-iron skillet over high heat and add a splash of oil. Sear the steak for about 3-4 minutes on each side for medium-rare, or longer depending on the thickness and your preference. Let the steak rest for a few minutes before slicing. Serve with the roasted potatoes and a side of steamed vegetables or a fresh salad for a complete meal.", time: 40),
        Receipe(id: UUID().uuidString, name: "Steak and Potatoes", image: "dosa", instructions: "To prepare a classic steak and potatoes meal, start by preheating your oven to 400°F for the potatoes. Wash and cut the potatoes into wedges, toss them with olive oil, salt, pepper, and your choice of herbs like rosemary or thyme. Spread them on a baking sheet and roast until golden and crispy, about 25-30 minutes, turning halfway through. Meanwhile, take your steak out of the fridge and let it come to room temperature for about 20 minutes. Season it generously with salt and pepper. Heat a cast-iron skillet over high heat and add a splash of oil. Sear the steak for about 3-4 minutes on each side for medium-rare, or longer depending on the thickness and your preference. Let the steak rest for a few minutes before slicing. Serve with the roasted potatoes and a side of steamed vegetables or a fresh salad for a complete meal.", time: 40)
    ]
}
