import Foundation

struct ProductItem: Identifiable, Codable {
    let id: UUID
    let name: String
    let brand: String
    let os: String
    let storage: String
    let battery: String
    let camera: String
    let display: String
    let dimensions: String
    let thumbnail: String

    init(name: String, brand: String, os: String, storage: String, battery: String, camera: String, display: String, dimensions: String, thumbnail: String) {
        self.id = UUID()
        self.name = name
        self.brand = brand
        self.os = os
        self.storage = storage
        self.battery = battery
        self.camera = camera
        self.display = display
        self.dimensions = dimensions
        self.thumbnail = thumbnail
    }
}

struct ProductCatalog: Identifiable {
    let id = UUID()
    let category: String
    let items: [ProductItem]
}

extension LocalProductDatabase {
    func findItem(by fullName: String) -> ProductItem? {
        for catalog in products {
            if let found = catalog.items.first(where: { "\( $0.brand) \($0.name)" == fullName }) {
                return found
            }
        }
        return nil
    }
}

class LocalProductDatabase {
    static let shared = LocalProductDatabase()

    let products: [ProductCatalog] = [
        ProductCatalog(
            category: "Celulares",
            items: [
                //Iphones
                ProductItem(
                    name: "iPhone 11",
                    brand: "Apple",
                    os: "iOS 13",
                    storage: "64 GB / 128 GB / 256 GB",
                    battery: "3110 mAh",
                    camera: "12 MP + 12 MP",
                    display: "6.1'' LCD",
                    dimensions: "150.9 x 75.7 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-11-1.jpg"
                ),

                ProductItem(
                    name: "iPhone 12",
                    brand: "Apple",
                    os: "iOS 14",
                    storage: "64 GB / 128 GB / 256 GB",
                    battery: "2815 mAh",
                    camera: "12 MP + 12 MP",
                    display: "6.1'' OLED",
                    dimensions: "146.7 x 71.5 x 7.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-12.jpg"
                ),

                ProductItem(
                    name: "iPhone 13",
                    brand: "Apple",
                    os: "iOS 15",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "3240 mAh",
                    camera: "12 MP + 12 MP",
                    display: "6.1'' OLED",
                    dimensions: "146.7 x 71.5 x 7.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-13.jpg"
                ),

                ProductItem(
                    name: "iPhone 14",
                    brand: "Apple",
                    os: "iOS 16",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "3279 mAh",
                    camera: "12 MP + 12 MP",
                    display: "6.1'' OLED",
                    dimensions: "146.7 x 71.5 x 7.8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-14.jpg"
                ),

                ProductItem(
                    name: "iPhone 15",
                    brand: "Apple",
                    os: "iOS 17",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "3349 mAh",
                    camera: "48 MP + 12 MP",
                    display: "6.1'' OLED",
                    dimensions: "147.6 x 71.6 x 7.8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-15-1.jpg"
                ),

                ProductItem(
                    name: "iPhone 16",
                    brand: "Apple",
                    os: "iOS 18",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB",
                    battery: "3500 mAh",
                    camera: "48 MP + 12 MP",
                    display: "6.3'' OLED",
                    dimensions: "148.0 x 71.6 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg"
                ),
                ProductItem(
                    name: "iPhone 11 Pro",
                    brand: "Apple",
                    os: "iOS 13",
                    storage: "64 GB / 256 GB / 512 GB",
                    battery: "3046 mAh",
                    camera: "12 MP + 12 MP + 12 MP",
                    display: "5.8'' OLED",
                    dimensions: "144.0 x 71.4 x 8.1 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-11-pro-max-.jpg"
                ),

                ProductItem(
                    name: "iPhone 11 Pro Max",
                    brand: "Apple",
                    os: "iOS 13",
                    storage: "64 GB / 256 GB / 512 GB",
                    battery: "3969 mAh",
                    camera: "12 MP + 12 MP + 12 MP",
                    display: "6.5'' OLED",
                    dimensions: "158.0 x 77.8 x 8.1 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-11-pro.jpg"
                ),

                ProductItem(
                    name: "iPhone 12 Pro",
                    brand: "Apple",
                    os: "iOS 14",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "2815 mAh",
                    camera: "12 MP + 12 MP + 12 MP + TOF",
                    display: "6.1'' OLED",
                    dimensions: "146.7 x 71.5 x 7.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-12-pro--.jpg"
                ),

                ProductItem(
                    name: "iPhone 12 Pro Max",
                    brand: "Apple",
                    os: "iOS 14",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "3687 mAh",
                    camera: "12 MP + 12 MP + 12 MP + TOF",
                    display: "6.7'' OLED",
                    dimensions: "160.8 x 78.1 x 7.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-12-pro-max-1.jpg"
                ),

                ProductItem(
                    name: "iPhone 13 Pro",
                    brand: "Apple",
                    os: "iOS 15",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB",
                    battery: "3095 mAh",
                    camera: "12 MP + 12 MP + 12 MP + TOF",
                    display: "6.1'' OLED, 120Hz",
                    dimensions: "146.7 x 71.5 x 7.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-13-pro.jpg"
                ),

                ProductItem(
                    name: "iPhone 13 Pro Max",
                    brand: "Apple",
                    os: "iOS 15",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB",
                    battery: "4352 mAh",
                    camera: "12 MP + 12 MP + 12 MP + TOF",
                    display: "6.7'' OLED, 120Hz",
                    dimensions: "160.8 x 78.1 x 7.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-13-pro-max-1.jpg"
                ),

                ProductItem(
                    name: "iPhone 14 Pro",
                    brand: "Apple",
                    os: "iOS 16",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB",
                    battery: "3200 mAh",
                    camera: "48 MP + 12 MP + 12 MP + TOF",
                    display: "6.1'' OLED, 120Hz",
                    dimensions: "147.5 x 71.5 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-14-pro-1.jpg"
                ),

                ProductItem(
                    name: "iPhone 14 Pro Max",
                    brand: "Apple",
                    os: "iOS 16",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB",
                    battery: "4323 mAh",
                    camera: "48 MP + 12 MP + 12 MP + TOF",
                    display: "6.7'' OLED, 120Hz",
                    dimensions: "160.7 x 77.6 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-14-pro-max-1.jpg"
                ),
                ProductItem(
                    name: "iPhone 15 Pro",
                    brand: "Apple",
                    os: "iOS 17",
                    storage: "128 GB / 256 GB",
                    battery: "3274 mAh",
                    camera: "48 MP + 12 MP",
                    display: "6.1'' OLED",
                    dimensions: "146.6 x 70.6 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-15-pro-1.jpg"
                ),
                ProductItem(
                    name: "iPhone 15 Pro Max",
                    brand: "Apple",
                    os: "iOS 17",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "4422 mAh",
                    camera: "48 MP + 12 MP + 12 MP",
                    display: "6.7'' OLED, 120Hz",
                    dimensions: "159.9 x 76.7 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-15-pro-max-1.jpg"
                ),
                
                //Samsungs
                ProductItem(
                    name: "Galaxy S21",
                    brand: "Samsung",
                    os: "Android 11",
                    storage: "128 GB / 256 GB",
                    battery: "4000 mAh",
                    camera: "12 MP + 64 MP",
                    display: "6.2'' AMOLED",
                    dimensions: "151.7 x 71.2 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s21-5g-1.jpg"
                ),
                ProductItem(
                    name: "Galaxy S21+",
                    brand: "Samsung",
                    os: "Android 11",
                    storage: "128 GB / 256 GB",
                    battery: "4800 mAh",
                    camera: "12 MP + 64 MP",
                    display: "6.7'' AMOLED",
                    dimensions: "161.5 x 75.6 x 7.8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s21-plus-5g-1.jpg"
                ),
                ProductItem(
                    name: "Galaxy S21 Ultra",
                    brand: "Samsung",
                    os: "Android 11",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "5000 mAh",
                    camera: "108 MP + 10 MP",
                    display: "6.8'' AMOLED",
                    dimensions: "165.1 x 75.6 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s21-ultra-5g-1.jpg"
                ),
                ProductItem(
                    name: "Galaxy S22",
                    brand: "Samsung",
                    os: "Android 12",
                    storage: "128 GB / 256 GB",
                    battery: "3700 mAh",
                    camera: "50 MP + 10 MP",
                    display: "6.1'' AMOLED",
                    dimensions: "146 x 70.6 x 7.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s22-5g-1.jpg"
                ),
                ProductItem(
                    name: "Galaxy S22+",
                    brand: "Samsung",
                    os: "Android 12",
                    storage: "128 GB / 256 GB",
                    battery: "4500 mAh",
                    camera: "50 MP + 10 MP",
                    display: "6.6'' AMOLED",
                    dimensions: "157.4 x 75.8 x 7.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s22-plus-5g-1.jpg"
                ),
                ProductItem(
                    name: "Galaxy S22 Ultra",
                    brand: "Samsung",
                    os: "Android 12",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB",
                    battery: "5000 mAh",
                    camera: "108 MP + 10 MP",
                    display: "6.8'' AMOLED",
                    dimensions: "163.3 x 77.9 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s22-ultra-5g-1.jpg"
                ),
                ProductItem(
                    name: "Galaxy S23",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "3900 mAh",
                    camera: "50 MP + 10 MP",
                    display: "6.1'' AMOLED",
                    dimensions: "146.3 x 70.9 x 7.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-s23-5g.jpg"
                ),
                ProductItem(
                    name: "Galaxy S23+",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "256 GB / 512 GB",
                    battery: "4700 mAh",
                    camera: "50 MP + 10 MP",
                    display: "6.6'' AMOLED",
                    dimensions: "157.8 x 76.2 x 7.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-s23-plus-5g.jpg"
                ),
                ProductItem(
                    name: "Galaxy S23 Ultra",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "5000 mAh",
                    camera: "200 MP + 10 MP",
                    display: "6.8'' AMOLED",
                    dimensions: "163.4 x 78.1 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-s23-ultra-5g.jpg"
                ),
                ProductItem(
                    name: "Galaxy S24",
                    brand: "Samsung",
                    os: "Android 14",
                    storage: "128 GB / 256 GB",
                    battery: "4000 mAh",
                    camera: "50 MP + 10 MP",
                    display: "6.2'' AMOLED",
                    dimensions: "147 x 70.6 x 7.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-s24-5g-sm-s921.jpg"
                ),
                ProductItem(
                    name: "Galaxy S24+",
                    brand: "Samsung",
                    os: "Android 14",
                    storage: "256 GB / 512 GB",
                    battery: "4900 mAh",
                    camera: "50 MP + 10 MP",
                    display: "6.7'' AMOLED",
                    dimensions: "158.5 x 75.9 x 7.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-s24-plus-5g-sm-s926.jpg"
                ),
                ProductItem(
                    name: "Galaxy S24 Ultra",
                    brand: "Samsung",
                    os: "Android 14",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "5000 mAh",
                    camera: "200 MP + 10 MP",
                    display: "6.8'' AMOLED",
                    dimensions: "162.3 x 79 x 8.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-s24-ultra-5g-sm-s928-stylus.jpg"
                ),
                ProductItem(
                    name: "Galaxy A75",
                    brand: "Samsung",
                    os: "Android 14",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "108 MP + 8 MP + 2 MP",
                    display: "6.7'' Super AMOLED",
                    dimensions: "165.0 x 77.0 x 8.4 mm",
                    thumbnail: "https://www.tiendaamiga.com.bo/media/catalog/product/cache/deb88dadd509903c96aaa309d3e790dc/a/5/a52_blanco_1.jpg"
                ),
                ProductItem(
                    name: "Galaxy A55 5G",
                    brand: "Samsung",
                    os: "Android 14",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 12 MP + 5 MP",
                    display: "6.6'' Super AMOLED",
                    dimensions: "161.1 x 77.4 x 8.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a55.jpg"
                ),
                ProductItem(
                    name: "Galaxy A35 5G",
                    brand: "Samsung",
                    os: "Android 14",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 8 MP + 5 MP",
                    display: "6.6'' Super AMOLED",
                    dimensions: "161.7 x 78.0 x 8.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a35.jpg"
                ),
                ProductItem(
                    name: "Galaxy A25 5G",
                    brand: "Samsung",
                    os: "Android 14",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 8 MP + 2 MP",
                    display: "6.5'' Super AMOLED",
                    dimensions: "161.0 x 76.5 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a25.jpg"
                ),
                ProductItem(
                    name: "Galaxy A24",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 5 MP + 2 MP",
                    display: "6.5'' Super AMOLED",
                    dimensions: "162.1 x 77.6 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a24-4g-2.jpg"
                ),
                ProductItem(
                    name: "Galaxy A14 5G",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 2 MP + 2 MP",
                    display: "6.6'' PLS LCD",
                    dimensions: "167.7 x 78.0 x 9.1 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a14-4g.jpg"
                ),
                ProductItem(
                    name: "Galaxy A13",
                    brand: "Samsung",
                    os: "Android 12, upgradable",
                    storage: "32 GB / 64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 5 MP + 2 MP + 2 MP",
                    display: "6.6'' PLS LCD",
                    dimensions: "165.1 x 76.4 x 8.8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a13.jpg"
                ),
                ProductItem(
                    name: "Galaxy A12",
                    brand: "Samsung",
                    os: "Android 10, upgradable to Android 11/12",
                    storage: "32 GB / 64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "48 MP + 5 MP + 2 MP + 2 MP",
                    display: "6.5'' PLS LCD",
                    dimensions: "164.0 x 75.8 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a12-sm-a125.jpg"
                ),
                ProductItem(
                    name: "Galaxy A11",
                    brand: "Samsung",
                    os: "Android 10",
                    storage: "32 GB / 64 GB",
                    battery: "4000 mAh",
                    camera: "13 MP + 5 MP + 2 MP",
                    display: "6.4'' PLS TFT",
                    dimensions: "161.4 x 76.3 x 8.0 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-a11.jpg"
                ),
                ProductItem(
                    name: "Galaxy Z Fold5",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "4400 mAh",
                    camera: "50 MP + 12 MP + 10 MP",
                    display: "7.6'' Foldable Dynamic AMOLED 2X",
                    dimensions: "154.9 x 129.9 x 6.1 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-z-fold5-5g-1.jpg"
                ),
                ProductItem(
                    name: "Galaxy Z Flip5",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "256 GB / 512 GB",
                    battery: "3700 mAh",
                    camera: "12 MP + 12 MP",
                    display: "6.7'' Foldable Dynamic AMOLED 2X",
                    dimensions: "165.1 x 71.9 x 6.9 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-z-flip5-5g.jpg"
                ),
                ProductItem(
                    name: "Galaxy Z Fold4",
                    brand: "Samsung",
                    os: "Android 12L, upgradable to 14",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "4400 mAh",
                    camera: "50 MP + 12 MP + 10 MP",
                    display: "7.6'' Foldable Dynamic AMOLED 2X",
                    dimensions: "155.1 x 130.1 x 6.3 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-z-fold4.jpg"
                ),
                ProductItem(
                    name: "Galaxy Z Flip4",
                    brand: "Samsung",
                    os: "Android 12, upgradable to 14",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "3700 mAh",
                    camera: "12 MP + 12 MP",
                    display: "6.7'' Foldable Dynamic AMOLED 2X",
                    dimensions: "165.2 x 71.9 x 6.9 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-z-flip4-5g.jpg"
                ),
                ProductItem(
                    name: "Galaxy Z Fold3",
                    brand: "Samsung",
                    os: "Android 11, upgradable",
                    storage: "256 GB / 512 GB",
                    battery: "4400 mAh",
                    camera: "12 MP + 12 MP + 12 MP",
                    display: "7.6'' Foldable Dynamic AMOLED 2X",
                    dimensions: "158.2 x 128.1 x 6.4 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-z-fold3-5g.jpg"
                ),
                ProductItem(
                    name: "Galaxy Z Flip3",
                    brand: "Samsung",
                    os: "Android 11, upgradable",
                    storage: "128 GB / 256 GB",
                    battery: "3300 mAh",
                    camera: "12 MP + 12 MP",
                    display: "6.7'' Foldable Dynamic AMOLED 2X",
                    dimensions: "166 x 72.2 x 6.9 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-z-flip3-5g.jpg"
                ),
                
                //Redmis
                ProductItem(
                    name: "Xiaomi 14 Ultra",
                    brand: "Xiaomi",
                    os: "Android 14, HyperOS",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "5000 mAh",
                    camera: "50 MP quad cámara Leica",
                    display: "6.73'' AMOLED",
                    dimensions: "161.4 x 75.3 x 9.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-14-ultra-1.jpg"
                ),

                ProductItem(
                    name: "Xiaomi 13 Pro",
                    brand: "Xiaomi",
                    os: "Android 13, MIUI 14",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "4820 mAh",
                    camera: "50 MP triple Leica",
                    display: "6.73'' AMOLED",
                    dimensions: "162.9 x 74.6 x 8.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-redmi-note-13-pro-5g.jpg"
                ),

                ProductItem(
                    name: "Xiaomi Mi 11 Ultra",
                    brand: "Xiaomi",
                    os: "Android 11, MIUI 12.5",
                    storage: "256 GB / 512 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 48 MP + 48 MP",
                    display: "6.81'' AMOLED",
                    dimensions: "164.3 x 74.6 x 8.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-mi11-ultra-5g-k1.jpg"
                ),
                ProductItem(
                    name: "Redmi Note 13 Pro+ 5G",
                    brand: "Xiaomi",
                    os: "Android 13, MIUI 14",
                    storage: "256 GB / 512 GB",
                    battery: "5000 mAh",
                    camera: "200 MP + 8 MP + 2 MP",
                    display: "6.67'' AMOLED",
                    dimensions: "161.4 x 74.2 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-redmi-note-13-pro-plus-int.jpg"
                ),

                ProductItem(
                    name: "Redmi Note 13 Pro 5G",
                    brand: "Xiaomi",
                    os: "Android 13, MIUI 14",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "5100 mAh",
                    camera: "200 MP + 8 MP + 2 MP",
                    display: "6.67'' AMOLED",
                    dimensions: "161.2 x 74.3 x 8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-redmi-note-13-pro-5g.jpg"
                ),

                ProductItem(
                    name: "Redmi Note 13 5G",
                    brand: "Xiaomi",
                    os: "Android 13, MIUI 14",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "108 MP + 2 MP",
                    display: "6.6'' AMOLED",
                    dimensions: "161.1 x 75 x 7.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-redmi-note-13-5g.jpg"
                ),

                ProductItem(
                    name: "Redmi Note 12 Pro 5G",
                    brand: "Xiaomi",
                    os: "Android 12, MIUI 13",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 8 MP + 2 MP",
                    display: "6.67'' OLED",
                    dimensions: "162.9 x 76 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-redmi-note-12-pro.jpg"
                ),

                ProductItem(
                    name: "Redmi Note 11",
                    brand: "Xiaomi",
                    os: "Android 11, MIUI 13",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 8 MP + 2 MP + 2 MP",
                    display: "6.43'' AMOLED",
                    dimensions: "159.9 x 73.9 x 8.1 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-redmi-note-11-4g-1.jpg"
                ),
                ProductItem(
                    name: "Xiaomi 13 Lite",
                    brand: "Xiaomi",
                    os: "Android 12, MIUI 14",
                    storage: "128 GB / 256 GB",
                    battery: "4500 mAh",
                    camera: "50 MP + 8 MP + 2 MP",
                    display: "6.55'' AMOLED",
                    dimensions: "159.2 x 72.7 x 7.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-13-lite-1.jpg"
                ),

                ProductItem(
                    name: "Redmi 12",
                    brand: "Xiaomi",
                    os: "Android 13, MIUI 14",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 8 MP + 2 MP",
                    display: "6.79'' IPS LCD",
                    dimensions: "168.6 x 76.3 x 8.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-redmi-12-.jpg"
                ),

                ProductItem(
                    name: "Redmi A3",
                    brand: "Xiaomi",
                    os: "Android 13 (Go edition)",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "8 MP",
                    display: "6.71'' IPS LCD",
                    dimensions: "168.3 x 76.3 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-redmi-a3-1.jpg"
                ),

               //Poco
                ProductItem(
                    name: "Poco F5 Pro",
                    brand: "Poco",
                    os: "Android 13",
                    storage: "256 GB / 512 GB",
                    battery: "5160 mAh",
                    camera: "64 MP + 8 MP + 2 MP",
                    display: "6.67'' AMOLED",
                    dimensions: "162.8 x 75.4 x 8.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-poco-f5-pro-2.jpg"
                ),
                ProductItem(
                    name: "Poco X6 Pro",
                    brand: "Poco",
                    os: "Android 14",
                    storage: "256 GB / 512 GB",
                    battery: "5000 mAh",
                    camera: "64 MP + 8 MP + 2 MP",
                    display: "6.67'' AMOLED",
                    dimensions: "160.5 x 74.3 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-poco-x6-pro.jpg"
                ),
                ProductItem(
                    name: "Poco X6",
                    brand: "Poco",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "5100 mAh",
                    camera: "64 MP + 8 MP + 2 MP",
                    display: "6.67'' AMOLED",
                    dimensions: "161.2 x 74.3 x 8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-poco-x6.jpg"
                ),
                ProductItem(
                    name: "Poco M6 Pro 5G",
                    brand: "Poco",
                    os: "Android 13",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 2 MP",
                    display: "6.79'' IPS LCD",
                    dimensions: "168.6 x 76.3 x 8.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-poco-m6-pro-5g.jpg"
                ),
                ProductItem(
                    name: "Poco C65",
                    brand: "Poco",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 2 MP",
                    display: "6.74'' IPS LCD",
                    dimensions: "168 x 78 x 8.1 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-poco-c65-1.jpg"
                ),
                ProductItem(
                    name: "Poco X5 Pro",
                    brand: "Poco",
                    os: "Android 12",
                    storage: "128 GB / 256 GB",
                    battery: "5000 mAh",
                    camera: "108 MP + 8 MP + 2 MP",
                    display: "6.67'' AMOLED",
                    dimensions: "162.9 x 76 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-poco-x5-pro-5g.jpg"
                ),
                ProductItem(
                    name: "Poco M5",
                    brand: "Poco",
                    os: "Android 12",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 2 MP + 2 MP",
                    display: "6.58'' IPS LCD",
                    dimensions: "164 x 76.1 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-poco-x5-5g.jpg"
                ),
                ProductItem(
                    name: "Poco F3",
                    brand: "Poco",
                    os: "Android 11",
                    storage: "128 GB / 256 GB",
                    battery: "4520 mAh",
                    camera: "48 MP + 8 MP + 5 MP",
                    display: "6.67'' AMOLED",
                    dimensions: "163.7 x 76.4 x 7.8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-poco-f3-1.jpg"
                ),
                ProductItem(
                    name: "Poco X3 Pro",
                    brand: "Poco",
                    os: "Android 11",
                    storage: "128 GB / 256 GB",
                    battery: "5160 mAh",
                    camera: "48 MP + 8 MP + 2 MP + 2 MP",
                    display: "6.67'' IPS LCD",
                    dimensions: "165.3 x 76.8 x 9.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-poco-x3-pro-1.jpg"
                ),
                
        //Huawei
                ProductItem(
                    name: "Huawei P60 Pro",
                    brand: "Huawei",
                    os: "HarmonyOS 3.1 / EMUI 13.1",
                    storage: "256 GB / 512 GB",
                    battery: "4815 mAh",
                    camera: "48 MP + 13 MP + 48 MP",
                    display: "6.67'' OLED",
                    dimensions: "161 x 74.5 x 8.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/huawei/huawei-p60-pro-1.jpg"
                ),
                ProductItem(
                    name: "Huawei Mate 50 Pro",
                    brand: "Huawei",
                    os: "HarmonyOS 3.0 / EMUI 13",
                    storage: "256 GB / 512 GB",
                    battery: "4700 mAh",
                    camera: "50 MP + 64 MP + 13 MP",
                    display: "6.74'' OLED",
                    dimensions: "162.1 x 75.5 x 8.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/huawei-mate-50-pro.jpg"
                ),
                ProductItem(
                    name: "Huawei nova 11 Pro",
                    brand: "Huawei",
                    os: "HarmonyOS 3.0",
                    storage: "128 GB / 256 GB",
                    battery: "4500 mAh",
                    camera: "50 MP + 8 MP",
                    display: "6.78'' OLED",
                    dimensions: "164.3 x 74.4 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/huawei-nova11-pro.jpg"
                ),
                ProductItem(
                    name: "Huawei P50",
                    brand: "Huawei",
                    os: "HarmonyOS 2.0 / EMUI 12",
                    storage: "128 GB / 256 GB",
                    battery: "4100 mAh",
                    camera: "50 MP + 13 MP + 12 MP",
                    display: "6.5'' OLED",
                    dimensions: "156.5 x 73.8 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/huawei/huawei-p50-1.jpg"
                ),
                ProductItem(
                    name: "Huawei Mate X5",
                    brand: "Huawei",
                    os: "HarmonyOS 4.0",
                    storage: "512 GB / 1 TB",
                    battery: "5060 mAh",
                    camera: "50 MP + 12 MP + 13 MP",
                    display: "7.85'' Foldable OLED",
                    dimensions: "156.9 x 72.4 x 11.1 mm (folded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/huawei/huawei-mate-x5-1.jpg"
                ),
                ProductItem(
                    name: "Huawei nova 12 Ultra",
                    brand: "Huawei",
                    os: "HarmonyOS 4.0",
                    storage: "512 GB / 1 TB",
                    battery: "4500 mAh",
                    camera: "50 MP + 8 MP",
                    display: "6.76'' OLED",
                    dimensions: "164.3 x 74.4 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/huawei/huawei-nova-12-ultra.jpg"
                ),
                ProductItem(
                    name: "Huawei Y9a",
                    brand: "Huawei",
                    os: "Android 10, EMUI 10.1 (sin servicios Google)",
                    storage: "128 GB",
                    battery: "4300 mAh",
                    camera: "64 MP + 8 MP + 2 MP + 2 MP",
                    display: "6.63'' IPS LCD",
                    dimensions: "163.5 x 76.5 x 9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/huawei/huawei-y9a-1.jpg"
                ),
                ProductItem(
                    name: "Huawei Y7a",
                    brand: "Huawei",
                    os: "Android 10, EMUI 10.1 (sin servicios Google)",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "48 MP + 8 MP + 2 MP + 2 MP",
                    display: "6.67'' IPS LCD",
                    dimensions: "165.7 x 76.9 x 9.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/huawei-p-smart-2021.jpg"
                ),
                ProductItem(
                    name: "Huawei P50 Pocket",
                    brand: "Huawei",
                    os: "HarmonyOS 2.0",
                    storage: "256 GB / 512 GB",
                    battery: "4000 mAh",
                    camera: "40 MP + 13 MP + 32 MP",
                    display: "6.9'' Foldable OLED",
                    dimensions: "170 x 75.5 x 7.2 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/huawei-p50-pocket.jpg"
                ),
                ProductItem(
                    name: "Huawei Y6p",
                    brand: "Huawei",
                    os: "Android 10, EMUI 10.1 (sin servicios Google)",
                    storage: "32 GB / 64 GB",
                    battery: "5000 mAh",
                    camera: "13 MP + 5 MP + 2 MP",
                    display: "6.3'' IPS LCD",
                    dimensions: "159.1 x 74.1 x 9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/huawei/huawei-y6p-1.jpg"
                ),

//                Honors

                ProductItem(
                    name: "Honor Magic6 Pro",
                    brand: "Honor",
                    os: "Android 14, MagicOS 8",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "5600 mAh",
                    camera: "50 MP + 180 MP + 50 MP",
                    display: "6.8'' LTPO OLED, 120Hz",
                    dimensions: "162.5 x 75.8 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-magic6-pro-1.jpg"
                ),
                ProductItem(
                    name: "Honor Magic6",
                    brand: "Honor",
                    os: "Android 14, MagicOS 8",
                    storage: "256 GB / 512 GB",
                    battery: "5450 mAh",
                    camera: "50 MP + 32 MP + 50 MP",
                    display: "6.78'' OLED, 120Hz",
                    dimensions: "161.8 x 74.7 x 8.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-magic6-1.jpg"
                ),
                ProductItem(
                    name: "Honor Magic V2",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.2",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "5000 mAh",
                    camera: "50 MP + 20 MP + 50 MP",
                    display: "7.92'' Foldable OLED, 120Hz",
                    dimensions: "156.7 x 145.4 x 4.7 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/honor-magic-2.jpg"
                ),
                ProductItem(
                    name: "Honor Magic5 Pro",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.1",
                    storage: "256 GB / 512 GB",
                    battery: "5100 mAh",
                    camera: "50 MP (triple)",
                    display: "6.81'' LTPO OLED, 120Hz",
                    dimensions: "162.9 x 76.7 x 8.8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-magic5-pro-1.jpg"
                ),
                ProductItem(
                    name: "Honor Magic Vs",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.1",
                    storage: "256 GB / 512 GB",
                    battery: "5000 mAh",
                    camera: "54 MP + 8 MP + 50 MP",
                    display: "7.9'' Foldable OLED",
                    dimensions: "160.3 x 141.5 x 6.1 mm (unfolded)",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-magic-vs-1.jpg"
                ),
                ProductItem(
                    name: "Honor Magic4 Pro",
                    brand: "Honor",
                    os: "Android 12, MagicOS 6.1",
                    storage: "256 GB / 512 GB",
                    battery: "4600 mAh",
                    camera: "50 MP + 50 MP + 64 MP",
                    display: "6.81'' OLED, 120Hz",
                    dimensions: "163.3 x 74.6 x 9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-magic4-pro-1.jpg"
                ),
                ProductItem(
                    name: "Honor Magic4 Ultimate",
                    brand: "Honor",
                    os: "Android 12, MagicOS 6.1",
                    storage: "512 GB / 1 TB",
                    battery: "5100 mAh",
                    camera: "50 MP + 50 MP + 64 MP",
                    display: "6.81'' OLED, 120Hz",
                    dimensions: "163.9 x 74.8 x 8.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-magic4-ultimate-1.jpg"
                ),
                ProductItem(
                    name: "Honor Magic3 Pro+",
                    brand: "Honor",
                    os: "Android 12, MagicOS 6.0",
                    storage: "512 GB",
                    battery: "4600 mAh",
                    camera: "50 MP + 64 MP + 64 MP + ToF",
                    display: "6.76'' OLED, 120Hz",
                    dimensions: "162.6 x 75 x 9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/honor-magic3-pro-plus.jpg"
                ),
                ProductItem(
                    name: "Honor Magic3 Pro",
                    brand: "Honor",
                    os: "Android 12, MagicOS 6.0",
                    storage: "256 GB",
                    battery: "4600 mAh",
                    camera: "50 MP + 64 MP + 13 MP",
                    display: "6.76'' OLED, 120Hz",
                    dimensions: "162.3 x 75.5 x 9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/honor-magic3-pro.jpg"
                ),
                ProductItem(
                    name: "Honor Magic3",
                    brand: "Honor",
                    os: "Android 12, MagicOS 6.0",
                    storage: "256 GB",
                    battery: "4600 mAh",
                    camera: "50 MP + 64 MP + 13 MP",
                    display: "6.76'' OLED, 120Hz",
                    dimensions: "162.4 x 75 x 8.6 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-magic3-1.jpg"
                ),
                ProductItem(
                    name: "Honor X9b",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.1",
                    storage: "256 GB / 512 GB",
                    battery: "5600 mAh",
                    camera: "108 MP + 8 MP + 2 MP",
                    display: "6.78'' OLED, 120 Hz",
                    dimensions: "163.1 × 75.3 × 8.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-x9b-1.jpg"
                ),
                ProductItem(
                    name: "Honor X7b",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.1",
                    storage: "256 GB",
                    battery: "6000 mAh",
                    camera: "108 MP + 2 MP",
                    display: "6.7'' IPS LCD, 90 Hz",
                    dimensions: "167 × 76 × 8.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-x7b-1.jpg"
                ),
                ProductItem(
                    name: "Honor X8b",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.1",
                    storage: "128 GB / 256 GB",
                    battery: "5100 mAh",
                    camera: "50 MP + 2 MP + 2 MP",
                    display: "6.7'' IPS LCD, 120 Hz",
                    dimensions: "168.2 × 76.6 × 7.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-x8b-1.jpg"
                ),
                ProductItem(
                    name: "Honor X6a",
                    brand: "Honor",
                    os: "Android 13 (Go Edition)",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 2 MP",
                    display: "6.5'' IPS LCD, 60 Hz",
                    dimensions: "165 × 76 × 8.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/honor-x6a.jpg"
                ),
                ProductItem(
                    name: "Honor X6",
                    brand: "Honor",
                    os: "Android 12, MagicUI 6.1 (sin servicios Google)",
                    storage: "64 GB / 128 GB",
                    battery: "5000 mAh",
                    camera: "50 MP + 2 MP + 0.3 MP",
                    display: "6.5'' IPS LCD, 60 Hz",
                    dimensions: "165.8 × 76.3 × 8.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-x6-1.jpg"
                ),
                ProductItem(
                    name: "Honor 90",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.1",
                    storage: "256 GB / 512 GB",
                    battery: "5000 mAh",
                    camera: "200 MP + 12 MP + 2 MP",
                    display: "6.7'' AMOLED, 120 Hz",
                    dimensions: "161.9 × 74.1 × 7.8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-90-1.jpg"
                ),
                ProductItem(
                    name: "Honor 90 Lite",
                    brand: "Honor",
                    os: "Android 13, MagicOS 7.1",
                    storage: "128 GB / 256 GB",
                    battery: "4500 mAh",
                    camera: "100 MP + 5 MP + 2 MP",
                    display: "6.7'' IPS LCD, 90 Hz",
                    dimensions: "162.9 × 74.5 × 7.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-90-lite-1.jpg"
                ),
                ProductItem(
                    name: "Honor 200",
                    brand: "Honor",
                    os: "Android 14, MagicOS 8",
                    storage: "256 GB / 512 GB",
                    battery: "5200 mAh",
                    camera: "50 MP + 50 MP + 12 MP",
                    display: "6.7'' OLED, 120 Hz",
                    dimensions: "161.5 × 74.3 × 7.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-200-1.jpg"
                ),
                ProductItem(
                    name: "Honor 200 Pro",
                    brand: "Honor",
                    os: "Android 14, MagicOS 8",
                    storage: "256 GB / 512 GB",
                    battery: "5200 mAh",
                    camera: "50 MP + 50 MP + 12 MP",
                    display: "6.78'' OLED, 120 Hz",
                    dimensions: "163.3 × 75.2 × 8.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/honor/honor-200-pro-1.jpg"
                ),
// ZTE Nubia Red Magics
                ProductItem(
                    name: "ZTE nubia Red Magic 10 Pro",
                    brand: "ZTE",
                    os: "Android 14, Redmagic OS 9.0",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "6500 mAh",
                    camera: "50 MP + 50 MP + 2 MP",
                    display: "6.8'' AMOLED, 120 Hz",
                    dimensions: "164 x 76.4 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/zte-nubia-red-magic-10-pro.jpg"
                ),
                ProductItem(
                    name: "ZTE nubia Red Magic 10 Pro+",
                    brand: "ZTE",
                    os: "Android 14, Redmagic OS 9.0",
                    storage: "512 GB / 1 TB",
                    battery: "5500 mAh",
                    camera: "50 MP + 50 MP + 2 MP",
                    display: "6.8'' AMOLED, 165 Hz",
                    dimensions: "164 x 76.4 x 8.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/zte-nubia-red-magic-10-pro-plus.jpg"
                ),
                ProductItem(
                    name: "ZTE nubia Red Magic 9 Pro",
                    brand: "ZTE",
                    os: "Android 14, Redmagic OS 9.0",
                    storage: "256 GB / 512 GB",
                    battery: "6500 mAh",
                    camera: "50 MP + 50 MP",
                    display: "6.8'' AMOLED, 120 Hz",
                    dimensions: "163.9 x 76.4 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/zte-nubia-red-magic-9-pro.jpg"
                ),
                ProductItem(
                    name: "ZTE nubia Red Magic 8",
                    brand: "ZTE",
                    os: "Android 13, Redmagic OS 6",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "6000 mAh",
                    camera: "50 MP + 2 MP",
                    display: "6.8'' AMOLED, 120 Hz",
                    dimensions: "163.98 x 76.35 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/nubia-red-magic-8s-pro.jpg"
                ),
                ProductItem(
                    name: "ZTE nubia RedMagic 8 Pro",
                    brand: "ZTE",
                    os: "Android 13, Redmagic OS 6",
                    storage: "256 GB / 512 GB",
                    battery: "6000 mAh",
                    camera: "50 MP + 8 MP + 2 MP",
                    display: "6.8'' AMOLED, 120 Hz",
                    dimensions: "164 x 76.4 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/zte-nubia-red-magic-8-pro.jpg"
                ),
//Asus
                ProductItem(
                    name: "ROG Phone 8 Pro",
                    brand: "Asus",
                    os: "Android 14",
                    storage: "256 GB / 512 GB",
                    battery: "5500 mAh",
                    camera: "50 MP + 13 MP",
                    display: "6.78'' AMOLED 165Hz",
                    dimensions: "163.8 x 76.8 x 8.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/asus/asus-rog-phone-8-pro-1.jpg"
                ),
                ProductItem(
                    name: "ROG Phone 7 Ultimate",
                    brand: "Asus",
                    os: "Android 13",
                    storage: "512 GB",
                    battery: "6000 mAh",
                    camera: "50 MP + 13 MP",
                    display: "6.78'' AMOLED 165Hz",
                    dimensions: "173 x 77 x 10.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/asus/asus-rog-phone-7-ultimate-1.jpg"
                ),
                ProductItem(
                    name: "ROG Phone 6",
                    brand: "Asus",
                    os: "Android 12",
                    storage: "256 GB / 512 GB",
                    battery: "6000 mAh",
                    camera: "50 MP + 13 MP",
                    display: "6.78'' AMOLED 165Hz",
                    dimensions: "173 x 77 x 10.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/asus-rog-phone6.jpg"
                ),
                ProductItem(
                    name: "ROG Phone 5s",
                    brand: "Asus",
                    os: "Android 11",
                    storage: "128 GB / 256 GB",
                    battery: "6000 mAh",
                    camera: "64 MP + 13 MP",
                    display: "6.78'' AMOLED 144Hz",
                    dimensions: "172.8 x 77.3 x 9.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/asus-rog-phone-5s-new.jpg"
                )
            ]
        ),
        ProductCatalog(
            category: "Tablets",
            items: [
//                Ipads
                ProductItem(
                    name: "iPad Pro 12.9",
                    brand: "Apple",
                    os: "iPadOS 17",
                    storage: "128 GB / 1 TB",
                    battery: "10758 mAh",
                    camera: "12 MP + LiDAR",
                    display: "12.9'' mini-LED",
                    dimensions: "280.6 x 214.9 x 6.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-ipad-pro-129-2022.jpg"
                ),
                ProductItem(
                    name: "iPad Air (2024)",
                    brand: "Apple",
                    os: "iPadOS 17",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB",
                    battery: "Unknown",
                    camera: "12 MP",
                    display: "11'' Liquid Retina",
                    dimensions: "247.6 x 178.5 x 6.1 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-ipad-air-11-2024.jpg"
                ),
                ProductItem(
                    name: "iPad Pro 11 (2022)",
                    brand: "Apple",
                    os: "iPadOS 16",
                    storage: "128 GB / 256 GB / 512 GB / 1 TB / 2 TB",
                    battery: "7538 mAh",
                    camera: "12 MP + 10 MP",
                    display: "11'' Liquid Retina IPS LCD",
                    dimensions: "247.6 x 178.5 x 5.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-ipad-pro-11-2022-1.jpg"
                ),
                ProductItem(
                    name: "iPad 10th Gen (2022)",
                    brand: "Apple",
                    os: "iPadOS 16",
                    storage: "64 GB / 256 GB",
                    battery: "7606 mAh",
                    camera: "12 MP",
                    display: "10.9'' Liquid Retina",
                    dimensions: "248.6 x 179.5 x 7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-ipad-10-2022.jpg"
                ),
                ProductItem(
                    name: "iPad 9th Gen (2021)",
                    brand: "Apple",
                    os: "iPadOS 15",
                    storage: "64 GB / 256 GB",
                    battery: "8557 mAh",
                    camera: "8 MP",
                    display: "10.2'' Retina IPS LCD",
                    dimensions: "250.6 x 174.1 x 7.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/apple-ipad-102-2021-.jpg"
                ),
                ProductItem(
                    name: "iPad mini (2021)",
                    brand: "Apple",
                    os: "iPadOS 15",
                    storage: "64 GB / 256 GB",
                    battery: "5124 mAh",
                    camera: "12 MP",
                    display: "8.3'' Liquid Retina IPS LCD",
                    dimensions: "195.4 x 134.8 x 6.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-ipad-mini-2021-1.jpg"
                ),
                ProductItem(
                    name: "iPad Air (2022)",
                    brand: "Apple",
                    os: "iPadOS 15.4",
                    storage: "64 GB / 256 GB",
                    battery: "7606 mAh",
                    camera: "12 MP",
                    display: "10.9'' Liquid Retina IPS LCD",
                    dimensions: "247.6 x 178.5 x 6.1 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/apple/apple-ipad-air-2022-1.jpg"
                ),

//            Samsumgs
                ProductItem(
                    name: "Galaxy Tab S9 Ultra",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "256 GB / 512 GB / 1 TB",
                    battery: "11200 mAh",
                    camera: "13 MP + 8 MP",
                    display: "14.6'' AMOLED 120Hz",
                    dimensions: "326.4 x 208.6 x 5.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-tab-s9-ultra-5g.jpg"
                ),
                ProductItem(
                    name: "Galaxy Tab S9 FE+",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "10090 mAh",
                    camera: "8 MP + 8 MP",
                    display: "12.4'' TFT 90Hz",
                    dimensions: "285.4 x 185.4 x 6.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s9-fe-plus-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S9+",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "256 GB / 512 GB",
                    battery: "10090 mAh",
                    camera: "13 MP + 8 MP",
                    display: "12.4'' Dynamic AMOLED 2X",
                    dimensions: "285.4 x 185.4 x 5.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-tab-s9-plus-5g.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S9",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "8400 mAh",
                    camera: "13 MP",
                    display: "11'' Dynamic AMOLED 2X",
                    dimensions: "254.3 x 165.8 x 5.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-tab-s9-5g.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S9 FE",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "8000 mAh",
                    camera: "8 MP",
                    display: "10.9'' IPS LCD",
                    dimensions: "254.3 x 165.8 x 6.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s9-fe-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab A9+",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "64 GB / 128 GB",
                    battery: "7040 mAh",
                    camera: "8 MP",
                    display: "11'' TFT LCD",
                    dimensions: "257.1 x 168.7 x 6.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-a9-plus-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab A9",
                    brand: "Samsung",
                    os: "Android 13",
                    storage: "64 GB / 128 GB",
                    battery: "5100 mAh",
                    camera: "8 MP",
                    display: "8.7'' TFT LCD",
                    dimensions: "211 x 124.7 x 8 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-a9-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S8 Ultra",
                    brand: "Samsung",
                    os: "Android 12",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "11200 mAh",
                    camera: "13 MP + 6 MP",
                    display: "14.6'' Super AMOLED",
                    dimensions: "326.4 x 208.6 x 5.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/samsung-galaxy-tab-s8-ultra.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S8+",
                    brand: "Samsung",
                    os: "Android 12",
                    storage: "128 GB / 256 GB",
                    battery: "10090 mAh",
                    camera: "13 MP + 6 MP",
                    display: "12.4'' Super AMOLED",
                    dimensions: "285 x 185 x 5.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s8-plus-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S8",
                    brand: "Samsung",
                    os: "Android 12",
                    storage: "128 GB / 256 GB",
                    battery: "8000 mAh",
                    camera: "13 MP + 6 MP",
                    display: "11'' TFT LCD",
                    dimensions: "253.8 x 165.3 x 6.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s8-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S7+",
                    brand: "Samsung",
                    os: "Android 10",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "10090 mAh",
                    camera: "13 MP + 5 MP",
                    display: "12.4'' Super AMOLED",
                    dimensions: "285 x 185 x 5.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s7-plus-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S7",
                    brand: "Samsung",
                    os: "Android 10",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "8000 mAh",
                    camera: "13 MP + 5 MP",
                    display: "11'' LTPS IPS LCD",
                    dimensions: "253.8 x 165.3 x 6.3 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s7-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S6",
                    brand: "Samsung",
                    os: "Android 9.0 (Pie)",
                    storage: "128 GB / 256 GB",
                    battery: "7040 mAh",
                    camera: "13 MP + 5 MP",
                    display: "10.5'' Super AMOLED",
                    dimensions: "244.5 x 159.5 x 5.7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-tab-s6-1.jpg"
                ),
                ProductItem(
                    name: "Samsung Galaxy Tab S6 Lite (2022)",
                    brand: "Samsung",
                    os: "Android 12",
                    storage: "64 GB / 128 GB",
                    battery: "7040 mAh",
                    camera: "8 MP",
                    display: "10.4'' TFT LCD",
                    dimensions: "244.5 x 154.3 x 7 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/galaxy-tab-s6-lite-2022-lte-sm-p619-.jpg"
                ),
                
//                XIAOMIS
                ProductItem(
                    name: "Xiaomi Pad 6 Pro",
                    brand: "Xiaomi",
                    os: "Android 13",
                    storage: "128 GB / 256 GB / 512 GB",
                    battery: "8600 mAh",
                    camera: "50 MP",
                    display: "11'' IPS LCD 144Hz",
                    dimensions: "254 x 165.2 x 6.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/xiaomi-pad-6s-pro-124.jpg"
                ),
                ProductItem(
                    name: "Redmi Pad SE",
                    brand: "Xiaomi",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "8000 mAh",
                    camera: "8 MP",
                    display: "11'' IPS LCD 90Hz",
                    dimensions: "255.5 x 167.1 x 7.4 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/xiaomi/xiaomi-pad-se-10.jpg"
                ),
                ProductItem(
                    name: "Lenovo Tab Extreme",
                    brand: "Lenovo",
                    os: "Android 13",
                    storage: "256 GB",
                    battery: "12300 mAh",
                    camera: "13 MP + 5 MP",
                    display: "14.5'' OLED",
                    dimensions: "327.8 x 210.8 x 5.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/lenovo/lenovo-tab-extreme-1.jpg"
                ),
                ProductItem(
                    name: "Lenovo Tab P12",
                    brand: "Lenovo",
                    os: "Android 13",
                    storage: "128 GB / 256 GB",
                    battery: "10200 mAh",
                    camera: "8 MP",
                    display: "12.7'' IPS LCD",
                    dimensions: "293.3 x 190.7 x 6.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/lenovo-tab-p12-new.jpg"
                ),
                ProductItem(
                    name: "Lenovo Tab M11",
                    brand: "Lenovo",
                    os: "Android 13",
                    storage: "64 GB / 128 GB",
                    battery: "7040 mAh",
                    camera: "13 MP",
                    display: "11'' IPS LCD",
                    dimensions: "255.3 x 166.3 x 7.2 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/lenovo/lenovo-tab-m11-1.jpg"
                ),
                ProductItem(
                    name: "Lenovo Tab M10 Plus (3rd Gen)",
                    brand: "Lenovo",
                    os: "Android 12",
                    storage: "64 GB / 128 GB",
                    battery: "7700 mAh",
                    camera: "8 MP",
                    display: "10.61'' IPS LCD",
                    dimensions: "251.2 x 158.8 x 7.5 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/bigpic/lenovo-tabm10plus.jpg"
                ),
                ProductItem(
                    name: "Lenovo Tab M9",
                    brand: "Lenovo",
                    os: "Android 12",
                    storage: "32 GB / 64 GB / 128 GB",
                    battery: "5100 mAh",
                    camera: "8 MP",
                    display: "9'' IPS LCD",
                    dimensions: "215.4 x 136.8 x 7.9 mm",
                    thumbnail: "https://fdn2.gsmarena.com/vv/pics/lenovo/lenovo-tab-m9-1.jpg"
                )
            ]
        ),
        ProductCatalog(
            category: "Computadoras",
            items: [
                ProductItem(
                    name: "MacBook Pro M3",
                    brand: "Apple",
                    os: "macOS Sonoma",
                    storage: "512 GB / 1 TB SSD",
                    battery: "70 Wh",
                    camera: "1080p HD",
                    display: "14.2'' Liquid Retina XDR",
                    dimensions: "312.6 x 221.2 x 15.5 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/61RJn0ofUsL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "MacBook Air M2 13''",
                    brand: "Apple",
                    os: "macOS Sonoma",
                    storage: "256 GB / 512 GB SSD",
                    battery: "18 horas (uso mixto)",
                    camera: "1080p FaceTime HD",
                    display: "13.6'' Liquid Retina",
                    dimensions: "304.1 x 215 x 11.3 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71eXNIDUGjL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "MacBook Pro M3 14''",
                    brand: "Apple",
                    os: "macOS Sonoma",
                    storage: "512 GB / 1 TB SSD",
                    battery: "18 horas (uso mixto)",
                    camera: "1080p FaceTime HD",
                    display: "14.2'' Liquid Retina XDR",
                    dimensions: "312.6 x 221.2 x 15.5 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/61RJn0ofUsL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Lenovo ThinkPad X1 Carbon Gen 11",
                    brand: "Lenovo",
                    os: "Windows 11 Pro",
                    storage: "512 GB SSD",
                    battery: "57 Wh",
                    camera: "1080p IR Hybrid",
                    display: "14'' WUXGA IPS",
                    dimensions: "315.6 x 222.5 x 15.4 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/61GSvJjxBuL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Lenovo Yoga 9i",
                    brand: "Lenovo",
                    os: "Windows 11 Home",
                    storage: "1 TB SSD",
                    battery: "75 Wh",
                    camera: "1080p",
                    display: "14'' 4K OLED Touch",
                    dimensions: "318 x 230 x 15.25 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/61m3+iRfC6L._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "HP Spectre x360 14",
                    brand: "HP",
                    os: "Windows 11",
                    storage: "1 TB SSD",
                    battery: "66 Wh",
                    camera: "5 MP IR",
                    display: "13.5'' OLED Touch",
                    dimensions: "298.6 x 220.2 x 17 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/81BLK5ExrbL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "HP Pavilion Plus 14",
                    brand: "HP",
                    os: "Windows 11 Home",
                    storage: "512 GB SSD",
                    battery: "51 Wh",
                    camera: "5 MP",
                    display: "14'' 2.2K IPS",
                    dimensions: "314 x 224 x 17.5 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71aTEZOda0L._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Dell XPS 13 Plus",
                    brand: "Dell",
                    os: "Windows 11",
                    storage: "512 GB / 1 TB SSD",
                    battery: "55 Wh",
                    camera: "720p",
                    display: "13.4'' FHD+ InfinityEdge",
                    dimensions: "295.3 x 199.0 x 15.3 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71NJ4yGVDxL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "ASUS ROG Zephyrus G14",
                    brand: "ASUS",
                    os: "Windows 11",
                    storage: "1 TB SSD",
                    battery: "76 Wh",
                    camera: "720p",
                    display: "14'' QHD+ 165Hz",
                    dimensions: "312 x 227 x 18.5 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/81m9Fm72tuL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "ASUS Zenbook 14 OLED",
                    brand: "ASUS",
                    os: "Windows 11",
                    storage: "512 GB SSD",
                    battery: "75 Wh",
                    camera: "1080p IR",
                    display: "14'' 2.8K OLED",
                    dimensions: "313 x 220.6 x 16.9 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/611L-hmJdTL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "MSI Raider GE78 HX",
                    brand: "MSI",
                    os: "Windows 11 Pro",
                    storage: "2 TB SSD",
                    battery: "99.9 Wh",
                    camera: "1080p FHD",
                    display: "17'' QHD+ 240Hz",
                    dimensions: "380 x 298 x 23 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/81XZwqcbdtL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "MSI Katana 15",
                    brand: "MSI",
                    os: "Windows 11",
                    storage: "1 TB SSD",
                    battery: "53.5 Wh",
                    camera: "720p",
                    display: "15.6'' FHD 144Hz",
                    dimensions: "359 x 259 x 24.9 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/61rIK8zqHcL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Acer Predator Helios 16",
                    brand: "Acer",
                    os: "Windows 11 Home",
                    storage: "1 TB SSD",
                    battery: "90 Wh",
                    camera: "720p",
                    display: "16'' WQXGA 240Hz",
                    dimensions: "357.78 x 278.7 x 26.9 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/61EpELAQk7L._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Acer Nitro 5",
                    brand: "Acer",
                    os: "Windows 11",
                    storage: "512 GB / 1 TB SSD",
                    battery: "57.5 Wh",
                    camera: "720p",
                    display: "15.6'' FHD 165Hz",
                    dimensions: "363.4 x 271.1 x 25.9 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71SCp57uORL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "ASUS ROG Strix G16",
                    brand: "ASUS",
                    os: "Windows 11",
                    storage: "1 TB SSD",
                    battery: "90 Wh",
                    camera: "720p",
                    display: "16'' FHD+ 165Hz",
                    dimensions: "354 x 264 x 30.4 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71WH7jtyWpL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "ASUS TUF Gaming A15",
                    brand: "ASUS",
                    os: "Windows 11",
                    storage: "512 GB SSD",
                    battery: "90 Wh",
                    camera: "720p",
                    display: "15.6'' FHD 144Hz",
                    dimensions: "354 x 251 x 24 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71UeU9516qL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Alienware m16 R2",
                    brand: "Dell",
                    os: "Windows 11",
                    storage: "1 TB SSD",
                    battery: "90 Wh",
                    camera: "1080p IR",
                    display: "16'' QHD+ 240Hz",
                    dimensions: "368.9 x 289.8 x 23.5 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/51POpg+vuAL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Alienware x14 R2",
                    brand: "Dell",
                    os: "Windows 11",
                    storage: "512 GB SSD",
                    battery: "80 Wh",
                    camera: "1080p",
                    display: "14'' FHD+ 165Hz",
                    dimensions: "321.5 x 260.6 x 14.5 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71kOH3in8TL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Lenovo Legion Pro 7i Gen 8",
                    brand: "Lenovo",
                    os: "Windows 11 Pro",
                    storage: "1 TB SSD",
                    battery: "99.9 Wh",
                    camera: "1080p",
                    display: "16'' WQXGA 240Hz",
                    dimensions: "363.4 x 260.4 x 25.9 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71WuePUBEcL._AC_UY436_FMwebp_QL65_.jpg"
                ),
                ProductItem(
                    name: "Lenovo Legion Slim 5",
                    brand: "Lenovo",
                    os: "Windows 11",
                    storage: "512 GB SSD",
                    battery: "80 Wh",
                    camera: "1080p",
                    display: "16'' WQXGA 165Hz",
                    dimensions: "357.7 x 260.6 x 19.9 mm",
                    thumbnail: "https://m.media-amazon.com/images/I/71mv0y2f8cL._AC_UY436_FMwebp_QL65_.jpg"
                )
            ]
        )
    ]
}
