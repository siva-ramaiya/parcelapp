class SearchItem {
  final String id;
  final String name;
  final String image;
  final double price;
  final String kitchenName;
  final String kitchenId;
  final String branchId;
  final bool isVeg;
  final double rating;

  const SearchItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.kitchenName,
    required this.kitchenId,
    required this.branchId,
    this.isVeg = true,
    this.rating = 4.0,
  });

  // Helper method to create a list of sample search items
  static List<SearchItem> getSampleItems() {
    return [
      const SearchItem(
        id: '1',
        name: 'Idly',
        image: 'assets/image/idly.png',
        price: 50,
        kitchenName: 'Nasreen\'s Kitchen',
        kitchenId: 'k1',
        branchId: 'b1',
        isVeg: true,
        rating: 4.5,
      ),
      const SearchItem(
        id: '2',
        name: 'Masala Dosa',
        image: 'assets/image/dosa.png',
        price: 80,
        kitchenName: 'Den\'s Kitchen',
        kitchenId: 'k2',
        branchId: 'b2',
        isVeg: true,
        rating: 4.2,
      ),
      const SearchItem(
        id: '3',
        name: 'Meals',
        image: 'assets/image/meals.png',
        price: 150,
        kitchenName: 'Anthaia\'s Kitchen',
        kitchenId: 'k3',
        branchId: 'b3',
        isVeg: true,
        rating: 4.7,
      ),

      const SearchItem(
        id: '1',
        name: 'Idly',
        image: 'assets/image/idly.png',
        price: 10,
        kitchenName: 'Den\'s Kitchen',
        kitchenId: 'k1',
        branchId: 'b1',
        isVeg: true,
        rating: 4.5,
      ),
      const SearchItem(
        id: '2',
        name: 'Masala Dosa',
        image: 'assets/image/dosa.png',
        price: 80,
        kitchenName: 'Nasreen\'s Kitchen',
        kitchenId: 'k2',
        branchId: 'b2',
        isVeg: true,
        rating: 4.2,
      ),
      const SearchItem(
        id: '3',
        name: 'Idly',
        image: 'assets/image/idly.png',
        price: 15,
        kitchenName: 'Anthaia\'s Kitchen',
        kitchenId: 'k3',
        branchId: 'b3',
        isVeg: true,
        rating: 4.7,
      ),
    ];
  }
}
