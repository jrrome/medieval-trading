package domain.material

import spock.lang.Specification

class BasePriceCalculatorSpec extends Specification {

    def calculator = new BasePriceCalculator()

    // to calculate the base price of material, you use the rarity and the category. the price is calculated in
    // the base coin "groschen"
    def "the base price of #category with #rarity rarity is #expected groschen"() {
        given: "a material with these properties"
        def material = new Material("test", category, rarity, 1.0)

        when: "calculate its base price"
        long price = calculator.basePriceOf(material)

        then: "matches expected"
        price == expected

        where:
        category       | rarity || expected
        Category.GRAIN | 1      || 10
        Category.IRON  | 3      || 60
        Category.SPICE | 8      || 400
    }
}