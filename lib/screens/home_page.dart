
import 'package:animation_example/screens/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../consts/data.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isGrid = true;
  void toggle(){
    setState(() {
      isGrid = !isGrid;
    });
  }


  @override
  Widget build(BuildContext context) {
    timeDilation = 3.0;

    return Scaffold(
      appBar: AppBar(
        title: Text('hero example'),
        actions: [
          IconButton(onPressed: ()=>toggle(), icon: Icon(isGrid ? Icons.grid_4x4_outlined : Icons.list))
        ],
        leading: IconButton(onPressed: (){
         showDialog(context: context, builder: (context) {
           return AlertDialog(
             backgroundColor: Colors.white,
             title: Text('leaving?'),
             actions: [
               TextButton(onPressed: (){
                 Navigator.of(context).pop();
               }, child: Text('no')),
               TextButton(onPressed: (){
                 Navigator.of(context).pushReplacement(_buildPageRoute());
               }, child: Text('yes'))
             ],
           );
         },);
        }, icon: Icon(Icons.logout)),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: double.infinity,
        width: double.infinity,
        child: isGrid
            ? GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: images.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15
          ),
          itemBuilder: (context, index) {
            return Hero(

              // flightShuttleBuilder: (flightContext, animation, flightDirection,
              //     fromHeroContext, toHeroContext) {
              //   Widget fromHero = fromHeroContext.widget;
              //
              //   return RotationTransition(turns: animation, child: fromHero);
              // },

              transitionOnUserGestures: true,
              tag: images[index]['id']!,
              child: GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>DetailPage(item: images[index])));
                },
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Stack(
                      children: [
                        Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            top: 0,
                            child: Image.network(images[index]['img']!,fit: BoxFit.cover,)),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 10,),
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.black,
                                  Colors.transparent
                                ],
                              ),
                            ),
                            child: Text(images[index]['title']!,style: TextStyle(color: Colors.white,fontSize: 20),),
                          ),
                        ),
                      ],
                    )
                ),
              ),
            );
          },)
            : ListView.builder(
          itemCount: images.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(bottom: 10),
              height: 200,
              width: double.infinity,
              child: Hero(

                tag: images[index]['id']!,
                child: GestureDetector(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>DetailPage(item: images[index])));
                  },
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        children: [
                          Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              top: 0,
                              child: Image.network(images[index]['img']!,fit: BoxFit.cover,)),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10,),
                              height: 50,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black,
                                    Colors.transparent
                                  ],
                                ),
                              ),
                              child: Text(images[index]['title']!,style: TextStyle(color: Colors.white,fontSize: 20),),
                            ),
                          ),
                        ],
                      )
                  ),
                ),
              ),
            );
          },),
      ),
    );
  }
  Route _buildPageRoute(){
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => Auth(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, -1.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
