import 'package:flutter/material.dart';
import 'package:motor_parts/common/custom_list/category_list.dart';
import 'package:motor_parts/utils/app_colors.dart';

class  CategoryScreen extends StatefulWidget {
  const CategoryScreen ({super.key});

  @override
  State<CategoryScreen> createState() => _State();
}

class _State extends State<CategoryScreen> {

  int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    
    var size=MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
        title: Text("Our Categories"),
        actions: [Icon(Icons.search), SizedBox(width: 12)],
      ),
      body: Container(
            width: double.infinity,
      child: Row(
        children: [
        Container(
        width: size.width *0.3,
          child: ListView.builder(
            shrinkWrap: true,
              itemCount: categoryList.length,
              itemBuilder: (context, index){
                return Container(
                height: 150,
                color: selectedIndex==index?Colors.white:Colors.lightBlueAccent,
                  child: Column(
                    children: [
                      InkWell(
                        onTap: (){
                          setState(() {
                            selectedIndex=index;
                          });
                        },
                        child: Container(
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
                      ),
                      SizedBox(height: 8,),
                      Text("${categoryList[index].name}"),
                    ],
                  ),
                );
              }),
        ),
        Container(
        width: size.width *0.67,
          child: ListView.builder(
            shrinkWrap: true,
              itemCount: categoryList[selectedIndex].subCategories!.length,
              itemBuilder: (context, index){
                return Container(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Image.asset("${categoryList[selectedIndex].subCategories![index].photo}", height: 50, width: 50,),
                          Text("${categoryList[selectedIndex].subCategories![index].name}"),
                        ],
                      ),
                      Divider(),
                    ],
                  ),
                );
              }),
        ),
        ],
      ),
      ),
    );
  }
}
