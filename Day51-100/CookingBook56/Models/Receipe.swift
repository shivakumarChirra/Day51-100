//
//  Receipe.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import Foundation

import Foundation
struct Receipe: Identifiable, Codable {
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
        Receipe(id: UUID().uuidString, name: " Griled Chicken", image: "chicken", instructions: "To prepare a classic steak and potatoes meal, start by preheating your oven to 400°F for the potatoes. Wash and cut the potatoes into wedges, toss them with olive oil, salt, pepper, and your choice of herbs like rosemary or thyme. Spread them on a baking sheet and roast until golden and crispy,the roasted potatoes and a side of steamed vegetables or a fresh salad for a complete meal.", time: 40),
        
        Receipe(id: UUID().uuidString, name: " Cool cake", image: "cake", instructions: "To prepare a refreshing and delicious cool cake, start by preheating your oven to 350°F (175°C). In a large mixing bowl, combine 1 box of vanilla or lemon cake mix with the required eggs, oil, and water according to the package instructions. Mix until smooth and pour into a greased 9x13-inch baking dish. Bake 1½ cups of cold milk. Whisk until thickened, then gently fold in one tub (about 8 oz) of whipped topping like Cool Whip. Once the cake is cooled, spread the pudding-whipped topping evenly over .", time: 40),
        
        Receipe(id: UUID().uuidString, name: "panneer", image: "panneer", instructions: "To prepare a rich and creamy Paneer Butter Masala, start by heating 1 tablespoon of butter and 1 tablespoon of oil in a pan over medium heat. Add 1 chopped onion and sauté until golden. Then add 2 chopped tomatoes, 1 teaspoon of ginger-garlic paste, and cook until soft. Let it cool slightly, then blend into a smooth puree. with chopped cilantro and a drizzle of cream. Serve hot with naan, roti, or jeera rice for a comforting Indian meal.", time: 40),
        
        Receipe(id: UUID().uuidString, name: "dosa", image: "dosa", instructions: "To prepare classic South Indian dosa, start by soaking 1 cup of urad dal (split black gram) and 3 cups of idli rice separately for 4–6 hours. After soaking, grind the urad dal into a smooth, fluffy batter and the rice into a slightly coarse batter, using minimal water. Combine both batters in a large bowl, add 1 teaspoon of salt, and mix well. Cover and ferment overnight or for 8–12 hours in a warm place until the batter doubles in volume and develops a slight sour aroma. Once fermented."
               , time: 40),
        Receipe (id: UUID().uuidString , name: "bread halwa", image : "pasta.jpg", instructions : "to make the bread halwa first we need a small bowl and a ingreadients like bread milk cardmom sugar cachew kissmiss . first using the ghree wew need to heat the ghee using the bowl and cut the bread pieces and lightly fry on the ghee just for smell and also roast the cachew and kismiss on same ghee now bread will obsorb the ghee now using the same bowl with half cup of water and 250g of sugar add and mx and heat the water when the water or sugar syrup looks chewing   now add a cardmom and serve it into the plate and cut the peices and enjoy", time: 10),
        
        Receipe (id: UUID().uuidString , name: "palu kova", image : "kova.jpg", instructions : "To make a kova we  need milk and sugarand 2 or 3 peices of cardmom , at   first we need to heat the milk and sugar in a pan and when the sugar dissolves add the cardmom and mix well and let it cool down now we need to take a round plate and put the milk mixture in the plate and put the cardmom on the top of the milk mixture and then put the plate on the tava and cook until the kova is golden brown", time: 40)
    ]
}
 



