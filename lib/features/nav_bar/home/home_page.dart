import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pannable_rating_bar/flutter_pannable_rating_bar.dart';
import 'package:motor_parts/common/custom_list/category_list.dart';
import 'package:motor_parts/common/custom_list/hot_deal_list.dart';
import 'package:motor_parts/common/custom_list/slider_list.dart';
import 'package:motor_parts/common/styles.dart';
import 'package:motor_parts/features/our_shop/model/shop_model.dart';
import 'package:motor_parts/utils/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();
  String? dropdownValue;
  bool isSearch = false;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(Icons.menu),
        title: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColor.platinumGray,
              hintText: "Search Here",
              prefixIcon: Icon(Icons.search),
              border: InputBorder.none,
            ),
          ),
        ),
        actions: [Icon(Icons.notifications_none_outlined), SizedBox(width: 12)],
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 14),
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColor.lightGray,
                  border: Border.all(color: AppColor.red),
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Select Motor Parts By"),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              isSearch = !isSearch;
                            });
                          },
                          icon: Icon(Icons.arrow_downward),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: isSearch,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  dropdownColor: Colors.white,
                                  padding: EdgeInsets.symmetric(horizontal: 14),
                                  hint: Text("Motor"),
                                  value: dropdownValue,
                                  icon: const Icon(Icons.arrow_downward),
                                  elevation: 16,
                                  style: const TextStyle(
                                    color: Colors.deepPurple,
                                  ),
                                  underline: Container(
                                    height: 2,
                                    color: Colors.white,
                                  ),
                                  onChanged: (String? value) {
                                    // This is called when the user selects an item.
                                    setState(() {
                                      dropdownValue = value!;
                                    });
                                  },
                                  items:
                                      list.map<DropdownMenuItem<String>>((
                                        String value,
                                      ) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                ),
                              ),
                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  padding: EdgeInsets.symmetric(horizontal: 14),
                                  hint: Text("Motor"),
                                  value: dropdownValue,
                                  icon: const Icon(Icons.arrow_downward),
                                  elevation: 16,
                                  style: const TextStyle(
                                    color: Colors.deepPurple,
                                  ),
                                  underline: Container(
                                    height: 2,
                                    color: Colors.deepPurpleAccent,
                                  ),
                                  onChanged: (String? value) {
                                    // This is called when the user selects an item.
                                    setState(() {
                                      dropdownValue = value!;
                                    });
                                  },
                                  items:
                                      list.map<DropdownMenuItem<String>>((
                                        String value,
                                      ) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                ),
                              ),
                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  padding: EdgeInsets.symmetric(horizontal: 14),
                                  hint: Text("Motor"),
                                  value: dropdownValue,
                                  icon: const Icon(Icons.arrow_downward),
                                  elevation: 16,
                                  style: const TextStyle(
                                    color: Colors.deepPurple,
                                  ),
                                  underline: Container(
                                    height: 2,
                                    color: Colors.deepPurpleAccent,
                                  ),
                                  onChanged: (String? value) {
                                    // This is called when the user selects an item.
                                    setState(() {
                                      dropdownValue = value!;
                                    });
                                  },
                                  items:
                                      list.map<DropdownMenuItem<String>>((
                                        String value,
                                      ) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: () {},
                            child: Text("Search"),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Colors.red,
                                width: 1,
                              ), // border
                              foregroundColor: Colors.red, // text color
                              padding: const EdgeInsets.symmetric(
                                horizontal: 25,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                child: Stack(
                  children: [
                    CarouselSlider(
                      options: CarouselOptions(
                        height: 150,
                        aspectRatio: 16 / 9,
                        viewportFraction: 0.9,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay: true,
                        autoPlayInterval: Duration(seconds: 3),
                        autoPlayAnimationDuration: Duration(milliseconds: 800),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.6,
                        scrollDirection: Axis.horizontal,
                      ),
                      items:
                          sliderList
                              .map(
                                (item) => Container(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      item,
                                      fit: BoxFit.fill,
                                      width: 1000,
                                      height: 150,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                    Positioned(
                      bottom: 5,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            sliderList.asMap().entries.map((entry) {
                              return GestureDetector(
                                onTap:
                                    () => _controller.animateToPage(entry.key),
                                child: Container(
                                  width: 12.0,
                                  height: 12.0,
                                  margin: EdgeInsets.symmetric(
                                    vertical: 8.0,
                                    horizontal: 4.0,
                                  ),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: (Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : Colors.red)
                                        .withOpacity(
                                          _current == entry.key ? 0.9 : 0.4,
                                        ),
                                  ),
                                ),
                              );
                            }).toList(),
                      ),
                    ),
                  ],
                ),
              ), //CarouselSlider
              Container(
                margin: EdgeInsets.only(top: 12),
                height: 220,
                decoration: BoxDecoration(
                  color: AppColor.lightGray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        "Today's Deal",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("Grab your deal now"),
                      trailing: MaterialButton(
                        onPressed: () {},
                        padding: EdgeInsets.all(0),
                        textColor: Colors.red,
                        minWidth: 70,
                        height: 30,
                        child: Text("View All"),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 145,
                      child: ListView.builder(
                        physics: BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: dealList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(right: 16),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Stack(
                                children: [
                                  Image.asset(
                                    "${dealList[index].imageUrl}",
                                    width: size.width * .7,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    bottom: 6,
                                    left: 12,
                                    child: Text(
                                      "${dealList[index].title}",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 6,
                                    child: ClipPath(
                                      clipper: BottomLeftClipper(),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 5,
                                        ),
                                        width: 60,
                                        height: 70,
                                        color: Colors.red,
                                        child: Column(
                                          children: [
                                            CircleAvatar(
                                              backgroundImage: AssetImage(
                                                "${dealList[index].shopLogo}",
                                              ),
                                              maxRadius: 15,
                                            ),
                                            Text(
                                              "${dealList[index].shopName}",
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ), //Today's Deal
              Container(
                margin: EdgeInsets.only(top: 12),
                height: 350,
                decoration: BoxDecoration(
                  color: AppColor.lightGray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        "Our Categories",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("Recommended for you"),
                      trailing: MaterialButton(
                        onPressed: () {},
                        padding: EdgeInsets.all(0),
                        textColor: Colors.red,
                        minWidth: 70,
                        height: 30,
                        child: Text("View All"),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 250,
                      child: Padding(
                        padding: EdgeInsets.only(right: 16),
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 0,
                                mainAxisSpacing: 0,
                                childAspectRatio: 1.2,
                              ),
                          itemCount: categoryList.length,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.grey,
                                      width: 1,
                                    ),
                                  ),
                                  padding: EdgeInsets.all(16),
                                  height: 90,
                                  width: 90,
                                  child: Image.asset(
                                    "${categoryList[index].photo}",
                                  ),
                                ),
                                Text("${categoryList[index].name}"),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ), //Our Categories
              Container(
                margin: EdgeInsets.only(top: 12),
                height: 280,
                decoration: BoxDecoration(
                  color: AppColor.lightGray,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        "Our Shops",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("Recommended for you"),
                      trailing: MaterialButton(
                        onPressed: () {},
                        padding: EdgeInsets.all(0),
                        textColor: Colors.red,
                        minWidth: 70,
                        height: 30,
                        child: Text("View All"),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        itemCount: shopList.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.black54),
                            ),
                            width: size.width * 0.37,
                            child: Column(
                              children: [
                                Image.asset(
                                  "${shopList[index].image}",
                                  height: 90,
                                  fit: BoxFit.cover,
                                ),
                                SizedBox(height: 8),
                                Text("${shopList[index].title}", textAlign: TextAlign.center,),
                                Spacer(),
                                PannableRatingBar(
                                  rate: shopList[index].rating!.toDouble(),
                                  items: List.generate(
                                    5,
                                    (index) => const RatingWidget(
                                      selectedColor: Colors.yellow,
                                      unSelectedColor: Colors.grey,
                                      child: Icon(Icons.star, size: 18),
                                    ),
                                  ),
                                  onChanged: (value) {
                                    // the rating value is updated on tap or drag.
                                    setState(() {
                                      shopList[index].rating = value.toInt();
                                    });
                                  },
                                ),
                                Text("${shopList[index].address}", textAlign: TextAlign.center,),
                                SizedBox(height: 8),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ), //Our Categories
            ], //Our trainer is a fucker
          ),
        ),
      ),
    );
  }
}

class BottomLeftClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();

    // Start from top-left
    path.lineTo(0, 0);

    // Move to bottom-left (cut 30px upward from bottom-left corner for example)
    path.lineTo(0, size.height - 20);

    // Go to bottom-right
    path.lineTo(size.width, size.height);

    // Go to top-right
    path.lineTo(size.width, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

const List<String> list = <String>['One', 'Two', 'Three', 'Four'];
