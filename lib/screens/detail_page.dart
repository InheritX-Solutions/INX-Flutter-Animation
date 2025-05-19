import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({
    super.key,
    required this.item
  });

  final Map<String,String> item;

  @override
  Widget build(BuildContext context) {

    var size = MediaQuery.of(context).size;

    return Scaffold(
        appBar: AppBar(
          title: Text(item['title']!),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
            height: size.height,
            width: size.width,
            child: ListView(
              children: [
                SizedBox(
                    height:500,
                    width: double.infinity,
                    child: Hero(
                      tag: item['id']!,
                      child: ClipRRect(
                        borderRadius:BorderRadius.circular(15),
                        child: Image.network(item['img']!,fit: BoxFit.cover,),
                      ),)
                ),
                SizedBox(height: 15,),
                Text(item['description']!,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),)
              ],
            ),
          ),
        )
    );
  }
}
