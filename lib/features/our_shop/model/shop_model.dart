
class OurShop{

  String? id, image, title, address;
  int? rating;

  OurShop({this.id, this.image, this.title, this.address, this.rating});
}

List<OurShop> shopList=[

  OurShop(
    id: "01",
    image: "assets/images/slider/logo-1.png",
    title: "Moto Max",
    address: "Uttara, Dhaka-1230, Bangladesh",
    rating: 1),
  OurShop(
    id: "02",
    image: "assets/images/slider/logo-2.jpg",
    title: "Moto Express",
    address: "Uttara, Dhaka-1230, Bangladesh",
    rating: 2),
  OurShop(
      id: "03",
      image: "assets/images/slider/logo-3.jpg",
      title: "Express Moto",
      address: "Uttara, Dhaka-1230, Bangladesh",
      rating: 3),
  OurShop(
      id: "04",
      image: "assets/images/slider/logo-4.jpg",
      title: "Moto Accessories",
      address: "Uttara, Dhaka-1230, Bangladesh",
      rating: 4),
  OurShop(
      id: "05",
      image: "assets/images/slider/logo-5.jpg",
      title: "Uttara Motos",
      address: "Uttara, Dhaka-1230, Bangladesh",
      rating: 3),
  OurShop(
      id: "06",
      image: "assets/images/slider/logo-6.jpg",
      title: "Dhaka Moto",
      address: "Uttara, Dhaka-1230, Bangladesh",
      rating: 2)
];