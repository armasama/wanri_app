 import 'package:flutter/material.dart';
 import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
 import 'package:wanriteyo/controllers/HomeController.dart';
 import 'package:wanriteyo/screens/constants.dart';


// class FavoritePage extends StatelessWidget {
//   HomeController _homeController = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     var _size = MediaQuery.of(context).size;
//     // ignore: sized_box_for_whitespace
//     return Obx(() => SafeArea(
//       child: SingleChildScrollView(
//         child: Column(
         
//           children: [
//             Row(
//              mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text("Mes favoris", style: TextStyle(fontSize: 30,), textAlign: TextAlign.center,),
//               ],
//             ),
//             Container(
//                   width: _size.width,
//                 height: _size.height*1.2 ,
//                   child: ListView.builder(
//                     itemBuilder: (context, index) {
//                       return _homeController.MyFavorites.isEmpty
//                           ? Text("Pas de favoris", style: TextStyle(color: Colors.black),)
//                           : Container(
//                               decoration: BoxDecoration(
//                                   color: Colors.grey.shade300,
//                                   borderRadius: BorderRadius.circular(15)),
//                               margin: const EdgeInsets.symmetric(
//                                   vertical: 5, horizontal: 5),
//                               width: 200,
//                               child: GestureDetector(
//                                 onTap: () {
//                                   Get.toNamed("/recipepage",
//                                       arguments: _homeController.MyFavorites[index]);
//                                 },
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Stack(children: [
//                                       Container(
//                                         width: double.infinity ,
//                                         height: 150,
//                                         decoration: BoxDecoration(
//                                             image: DecorationImage(
//                                               colorFilter: const ColorFilter.mode(
//                                                   Colors.black26, BlendMode.darken),
//                                               fit: BoxFit.cover,
//                                               image: NetworkImage(
//                                                 _homeController.MyFavorites[index]
//                                                         ['recipe']['images']['REGULAR']
//                                                     ['url'],
//                                               ),
//                                             ),
//                                             borderRadius: const BorderRadius.only(
//                                                 topLeft: Radius.circular(15),
//                                                 topRight: Radius.circular(15))),
//                                       ),
//                                       Positioned(
//                                           bottom: 30,
//                                           left: 5,
//                                           right: 1,
//                                           child: Text(
//                                               _homeController.MyFavorites[index]
//                                                           ['recipe']['label']
//                                                       .toString()
//                                                       .contains(":")
//                                                   ? _homeController.MyFavorites[index]
//                                                           ['recipe']['label']
//                                                       .toString()
//                                                       .split(": ")[1]
//                                                   : _homeController.MyFavorites[index]
//                                                       ['recipe']['label'],
//                                               style: context.textTheme.displaySmall!
//                                                   .copyWith(color: Colors.white))),
//                                     ]),
//                                     Container(
//                                       margin: const EdgeInsets.only(
//                                           top: 5, left: 5, right: 5),
//                                       width: double.infinity,
//                                       height: 90,
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceEvenly,
//                                         children: [
//                                           Text(
//                                             "calories : ${_homeController.MyFavorites[index]['recipe']['calories'].toInt()}",
//                                             style: context.textTheme.displaySmall!
//                                                 .copyWith(color: Colors.grey.shade900),
//                                           ),
//                                           Container(
//                                             alignment: Alignment.center,
//                                             padding: const EdgeInsets.symmetric(
//                                                 horizontal: 10, vertical: 10),
//                                             decoration: BoxDecoration(
//                                                 color: secondaryColor,
//                                                 borderRadius:
//                                                     BorderRadius.circular(15)),
//                                             child: Text(
//                                               _homeController.MyFavorites[index]
//                                                       ['recipe']['dishType'][0]
//                                                   .toString(),
//                                               softWrap: false,
//                                               style: context.textTheme.displaySmall!
//                                                   .copyWith(
//                                                       fontSize: 16,
//                                                       color: Colors.white),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ));
//                     },
//                     itemCount: _homeController.MyFavorites.length,
//                   ),
//                 ),
//           ],
//         ),
//       ),
//     ));
//   }
// }


class FavoritePage extends StatelessWidget {
  final HomeController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("Mes favoris"),
      // ),
      body: Obx(() {
        if (controller.myFavorites.isEmpty) {
          return  Center(
            child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                Lottie.asset('assets/json/add.json'),
                Text("Pas de favoris"),
              ],
            ),
          );
        }

        return GridView.builder(
        //  padding: const EdgeInsets.all(10),
        padding: const EdgeInsets.fromLTRB(
    10,
    80,
    10,
    100, // 🔥 IMPORTANT : espace pour la navbar
  ),
          itemCount: controller.myFavorites.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final recette = controller.myFavorites[index];

            return GestureDetector(
              onTap: () {
                Get.toNamed("/recipepage", arguments: recette);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage(recette.image),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.4),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      recette.titre,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
