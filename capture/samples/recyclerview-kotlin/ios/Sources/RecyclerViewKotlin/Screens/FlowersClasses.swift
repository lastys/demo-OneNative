import Foundation

// from global.flowerList
func flowerList(_ resources: Resources) -> [Flower] {
    return [
            Flower(
                id: 1,
                name: resources.getString("flower1_name"),
                image: "rose",
                description: resources.getString("flower1_description")
            ),
            Flower(
                id: 2,
                name: resources.getString("flower2_name"),
                image: "freesia",
                description: resources.getString("flower2_description")
            ),
            Flower(
                id: 3,
                name: resources.getString("flower3_name"),
                image: "lily",
                description: resources.getString("flower3_description")
            ),
            Flower(
                id: 4,
                name: resources.getString("flower4_name"),
                image: "sunflower",
                description: resources.getString("flower4_description")
            ),
            Flower(
                id: 5,
                name: resources.getString("flower5_name"),
                image: "peony",
                description: resources.getString("flower5_description")
            ),
            Flower(
                id: 6,
                name: resources.getString("flower6_name"),
                image: "daisy",
                description: resources.getString("flower6_description")
            ),
            Flower(
                id: 7,
                name: resources.getString("flower7_name"),
                image: "lilac",
                description: resources.getString("flower7_description")
            ),
            Flower(
                id: 8,
                name: resources.getString("flower8_name"),
                image: "marigold",
                description: resources.getString("flower8_description")
            ),
            Flower(
                id: 9,
                name: resources.getString("flower9_name"),
                image: "poppy",
                description: resources.getString("flower9_description")
            ),
            Flower(
                id: 10,
                name: resources.getString("flower10_name"),
                image: "daffodil",
                description: resources.getString("flower10_description")
            ),
            Flower(
                id: 11,
                name: resources.getString("flower11_name"),
                image: "dahlia",
                description: resources.getString("flower11_description")
            )
        ]
}

