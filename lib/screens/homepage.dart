// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:wanriteyo/controllers/HomeController.dart';
// import 'package:wanriteyo/screens/constants.dart';

// class HomePage extends StatelessWidget {
//   final HomeController _homeController = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: SafeArea(
//       child: Scrollbar(
//         child: RefreshIndicator(
//           onRefresh: () => _homeController.OnRefresh(),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Stack(
//                   children: [
//                     Positioned.fill(
//                       child: Image.asset(
//                         'assets/az.jpg', // Remplace par le chemin de ton image
//                         fit: BoxFit.fill,
//                       ),
//                     ),
//                     SizedBox(
//                       height: 120,
//                       child: Container(
//                         decoration: const ShapeDecoration(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(20)),
//                           ),
//                         ),
//                         padding: const EdgeInsets.only(
//                             left: 25, bottom: 35, top: 35, right: 25),
//                         child: TextField(
//                           expands: false,
//                           controller: _homeController.textEditingController,
//                           onSubmitted: (value) {
//                             if (value != "") {
//                               Get.toNamed('/searchCategory', arguments: value);
//                             }
//                           },
//                           decoration: InputDecoration(
//                               prefixIcon: const Icon(Icons.search),
//                               //  fillColor: Colors.white,
//                               hintText: 'Rechercher...',
//                               filled:
//                                   true, // Remplir le champ pour une meilleure visibilité
//                               fillColor: Colors.white,
//                               border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(20)),
//                               enabledBorder: OutlineInputBorder(
//                                   borderSide: BorderSide(
//                                       color: _homeController.IsDark.value
//                                           ? Colors.white
//                                           : Colors.white),
//                                   borderRadius: BorderRadius.circular(20))),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Container(
//                   margin: const EdgeInsets.only(top: 15, left: 10, right: 10),
//                   width: double.infinity,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "Catégories",
//                         style: context.textTheme.displayLarge!.copyWith(
//                           fontSize: 25,
//                           color: _homeController.IsDark.value
//                               ? Colors.white
//                               : primaryColor,
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           Get.toNamed('/allcategories');
//                         },
//                         child: Text(
//                           "Voir plus",
//                           style: context.textTheme.displayLarge!.copyWith(
//                             fontSize: 16,
//                             color: _homeController.IsDark.value
//                                 ? Colors.white54
//                                 : secondaryColor,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 MyCategories(),
//                 SizedBox(
//                   height: 10,
//                 ),
//                 Container(
//                   margin: const EdgeInsets.only(top: 20, left: 10),
//                   child: Text(
//                     'Top recettes',
//                     style: context.textTheme.displayLarge!.copyWith(
//                       fontSize: 25,
//                       color: _homeController.IsDark.value
//                           ? Colors.white
//                           : primaryColor,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   margin: const EdgeInsets.only(top: 10),
//                   height: 255,
//                   child: MyListView(),
//                 ),
//                 Container(
//                   margin: const EdgeInsets.only(top: 20, left: 10),
//                   child: Text(
//                     'Recette du jour',
//                     style: context.textTheme.displayLarge!.copyWith(
//                       fontSize: 25,
//                       color: _homeController.IsDark.value
//                           ? Colors.white
//                           : primaryColor,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   margin: const EdgeInsets.only(top: 10),
//                   height: 255,
//                   child: TodayRecipe(),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     ));
//   }

//   Widget MyCategories() {
//     return Container(
//       margin: const EdgeInsets.only(top: 5),
//       height: 200,
//       child: ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemBuilder: (context, index) {
//             return GestureDetector(
//               onTap: () {
//                 Get.toNamed('/searchCategory',
//                     arguments: _homeController.Categories[index]['name']);
//               },
//               child: Container(
//                 margin: EdgeInsets.all(5),
//                 width: 200,
//                 child: Stack(
//                   children: [
//                     Container(
//                       width: 200,
//                       decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(10),
//                           image: DecorationImage(
//                               colorFilter: ColorFilter.mode(
//                                   Colors.black38, BlendMode.darken),
//                               fit: BoxFit.cover,
//                               image: NetworkImage(_homeController
//                                   .Categories[index]['image-url']))),
//                     ),
//                     Center(
//                       child: Text(
//                         _homeController.Categories[index]['name'].toString().tr,
//                         style: context.textTheme.displayLarge!.copyWith(
//                           fontSize: 30,
//                           color: thirdColor,
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             );
//           },
//           itemCount: _homeController.Categories.length > 5
//               ? 5
//               : _homeController.Categories.length),
//     );
//   }

//   Widget MyListView() {
//     return Obx(() => ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemBuilder: (context, index) {
//           return _homeController.loading.value
//               ? Container(
//                   decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(15)),
//                   margin:
//                       const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
//                   width: 200,
//                   height: 250,
//                   child: const Center(
//                     child: CircularProgressIndicator(
//                       color: primaryColor,
//                     ),
//                   ),
//                 )
//               : Container(
//                   decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(15)),
//                   margin:
//                       const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
//                   width: 200,
//                   child: GestureDetector(
//                     onTap: () {
//                       Get.toNamed("/recipepage",
//                           arguments: _homeController.Products['hits'][index]);
//                     },
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Stack(children: [
//                           Container(
//                             width: double.infinity,
//                             height: 150,
//                             decoration: BoxDecoration(
//                                 image: DecorationImage(
//                                   colorFilter: const ColorFilter.mode(
//                                       Colors.black26, BlendMode.darken),
//                                   fit: BoxFit.cover,
//                                   image: NetworkImage(
//                                     _homeController.Products['hits'][index]
//                                         ['recipe']['images']['REGULAR']['url'],
//                                   ),
//                                 ),
//                                 borderRadius: const BorderRadius.only(
//                                     topLeft: Radius.circular(15),
//                                     topRight: Radius.circular(15))),
//                           ),
//                           Positioned(
//                               bottom: 30,
//                               left: 5,
//                               right: 1,
//                               child: Text(
//                                   _homeController.Products['hits'][index]
//                                               ['recipe']['label']
//                                           .toString()
//                                           .contains(":")
//                                       ? _homeController.Products['hits'][index]
//                                               ['recipe']['label']
//                                           .toString()
//                                           .split(": ")[1]
//                                       : _homeController.Products['hits'][index]
//                                           ['recipe']['label'],
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(color: Colors.white))),
//                         ]),
//                         Container(
//                           margin:
//                               const EdgeInsets.only(top: 5, left: 5, right: 5),
//                           width: double.infinity,
//                           height: 90,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Center(
//                                 child: Text(
//                                   "calories : ${_homeController.Products['hits'][index]['recipe']['calories'].toInt()}",
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(color: primaryColor),
//                                 ),
//                               ),
//                               Container(
//                                 alignment: Alignment.center,
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 10, vertical: 10),
//                                 decoration: BoxDecoration(
//                                     color: secondaryColor,
//                                     borderRadius: BorderRadius.circular(15)),
//                                 child: Text(
//                                   _homeController.Products['hits'][index]
//                                           ['recipe']['dishType'][0]
//                                       .toString()
//                                       .tr,
//                                   softWrap: false,
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(
//                                           fontSize: 16, color: Colors.white),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   ));
//         },
//         itemCount: _homeController.loading.value
//             ? 5
//             : _homeController.Products.length));
//   }

//   Widget TodayRecipe() {
//     return Obx(() => ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemBuilder: (context, index) {
//           return _homeController.loading.value
//               ? Container(
//                   decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(15)),
//                   margin:
//                       const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
//                   width: 200,
//                   height: 250,
//                   child: const Center(
//                     child: CircularProgressIndicator(
//                       color: primaryColor,
//                     ),
//                   ),
//                 )
//               : Container(
//                   decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(15)),
//                   margin:
//                       const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
//                   width: 200,
//                   child: GestureDetector(
//                     onTap: () {
//                       Get.toNamed("/recipepage",
//                           arguments: _homeController.Products['hits'][index]);
//                     },
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Stack(children: [
//                           Container(
//                             width: double.infinity,
//                             height: 150,
//                             decoration: BoxDecoration(
//                                 image: DecorationImage(
//                                   colorFilter: const ColorFilter.mode(
//                                       Colors.black26, BlendMode.darken),
//                                   fit: BoxFit.cover,
//                                   image: NetworkImage(
//                                     _homeController.Products['hits'][index]
//                                         ['recipe']['images']['REGULAR']['url'],
//                                   ),
//                                 ),
//                                 borderRadius: const BorderRadius.only(
//                                     topLeft: Radius.circular(15),
//                                     topRight: Radius.circular(15))),
//                           ),
//                           Positioned(
//                               bottom: 30,
//                               left: 5,
//                               right: 1,
//                               child: Text(
//                                   _homeController.Products['hits'][index]
//                                               ['recipe']['label']
//                                           .toString()
//                                           .contains(":")
//                                       ? _homeController.Products['hits'][index]
//                                               ['recipe']['label']
//                                           .toString()
//                                           .split(": ")[1]
//                                       : _homeController.Products['hits'][index]
//                                           ['recipe']['label'],
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(color: Colors.white))),
//                         ]),
//                         Container(
//                           margin:
//                               const EdgeInsets.only(top: 5, left: 5, right: 5),
//                           width: double.infinity,
//                           height: 90,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Center(
//                                 child: Text(
//                                   "calories : ${_homeController.Products['hits'][index]['recipe']['calories'].toInt()}",
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(color: primaryColor),
//                                 ),
//                               ),
//                               Container(
//                                 alignment: Alignment.center,
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 10, vertical: 10),
//                                 decoration: BoxDecoration(
//                                     color: secondaryColor,
//                                     borderRadius: BorderRadius.circular(15)),
//                                 child: Text(
//                                   _homeController.Products['hits'][index]
//                                           ['recipe']['dishType'][0]
//                                       .toString()
//                                       .tr,
//                                   softWrap: false,
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(
//                                           fontSize: 16, color: Colors.white),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   ));
//         },
//         itemCount: _homeController.loading.value
//             ? 1
//             : _homeController.Products.length - 4));
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:wanriteyo/controllers/HomeController.dart';
// import 'package:wanriteyo/screens/constants.dart';
// import 'package:wanriteyo/screens/rapide.dart';

// class HomePage extends StatelessWidget {
//   final HomeController _homeController = Get.find();

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       backgroundColor:
//           _homeController.IsDark.value ? Colors.black : Colors.white,
//       body: SafeArea(
//         child: Scrollbar(
//           child: RefreshIndicator(
//             onRefresh: () => _homeController.OnRefresh(),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Hi, user!",
//                               style: TextStyle(
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                                 color: _homeController.IsDark.value
//                                     ? Colors.white
//                                     : Colors.black,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               "Rechrchez les ingredients",
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 color: _homeController.IsDark.value
//                                     ? Colors.white70
//                                     : Colors.grey,
//                               ),
//                             ),
//                           ],
//                         ),
//                         CircleAvatar(
//                           backgroundImage: AssetImage('assets/lo.png'),
//                           radius: 25,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                     child: TextField(
//                       controller: _homeController.textEditingController,
//                       onSubmitted: (value) {
//                         if (value.isNotEmpty) {
//                           Get.toNamed('/searchCategory', arguments: value);
//                         }
//                       },
//                       decoration: InputDecoration(
//                         prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                         hintText: 'Rechercher...',
//                         filled: true,
//                         fillColor: _homeController.IsDark.value
//                             ? Colors.grey[850]
//                             : Colors.grey[200],
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(20),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "Catégories",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: _homeController.IsDark.value
//                                 ? Colors.white
//                                 : Colors.black,
//                           ),
//                         ),
//                         GestureDetector(
//                               onTap: () {
//                                 Get.toNamed('/allcategories');
//                               },
//                               child: Text(
//                                 "Voir plus >",
//                                 style: context.textTheme.displayLarge!.copyWith(
//                                   fontSize: 16,
//                                   color: _homeController.IsDark.value
//                                       ? Colors.white54
//                                       : secondaryColor,
//                                 ),
//                               ),
//                             ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   MyCategories(),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "Top recettes",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: _homeController.IsDark.value
//                                 ? Colors.white
//                                 : Colors.black,
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () =>  Get.toNamed("/recipepage",
//                                 arguments: _homeController.Products['hits']),
//                           child: Text(
//                             "Voir plus >",
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: _homeController.IsDark.value
//                                   ? Colors.white54
//                                   : secondaryColor,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                  Expanded(child: MyListView()),
//               const SizedBox(height: 10),
//                   Expanded(child: QuickRecipesWidget()),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget MyCategories() {
//     return Container(
//       height: 100,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: _homeController.Categories.length > 5
//               ? 5
//               : _homeController.Categories.length,
//         itemBuilder: (context, index) {
//           return GestureDetector(
//             onTap: () {
//               Get.toNamed('/searchCategory',
//                   arguments: _homeController.Categories[index]['name']);
//             },
//             child: Container(
//               margin: const EdgeInsets.symmetric(horizontal: 10),
//               width: 100,
//               // decoration: BoxDecoration(
//               //   borderRadius: BorderRadius.circular(15),
//               //   color: _homeController.IsDark.value ? Colors.grey[800] : Colors.grey[300],
//               // ),
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   image: DecorationImage(
//                       colorFilter:
//                           ColorFilter.mode(Colors.black38, BlendMode.darken),
//                       fit: BoxFit.cover,
//                       image: NetworkImage(
//                           _homeController.Categories[index]['image-url']))),

//               child: Center(
//                 child: Text(
//                   _homeController.Categories[index]['name'].toString().tr,
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: _homeController.IsDark.value
//                         ? Colors.black
//                         : Colors.white,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget MyListView() {
//     return Obx(
//       () => ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: _homeController.loading.value
//             ? 5
//             : _homeController.Products['hits'].length,
//         itemBuilder: (context, index) {
//           return _homeController.loading.value
//               ? Container(
//                   width: 200,
//                   margin: const EdgeInsets.symmetric(horizontal: 10),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     color: Colors.grey.shade300,
//                   ),
//                   child: const Center(
//                     child: CircularProgressIndicator(),
//                   ),
//                 )
//               : Container(
//                   width: 200,
//                   margin: const EdgeInsets.symmetric(horizontal: 10),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     image: DecorationImage(
//                       fit: BoxFit.cover,
//                       image: NetworkImage(
//                         _homeController.Products['hits'][index]['recipe']
//                             ['images']['REGULAR']['url'],
//                       ),
//                     ),
//                   ),
//                   child: GestureDetector(
//                     onTap: () {
//                       Get.toNamed("/recipepage",
//                           arguments: _homeController.Products['hits'][index]);
//                     },
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Stack(children: [
//                           Container(
//                             width: double.infinity,
//                             height: 190,
//                             // decoration: BoxDecoration(
//                             //     image: DecorationImage(
//                             //       colorFilter: const ColorFilter.mode(
//                             //           Colors.black26, BlendMode.darken),
//                             //       fit: BoxFit.cover,
//                             //       image: NetworkImage(
//                             //         _homeController.Products['hits'][index]
//                             //             ['recipe']['images']['REGULAR']['url'],
//                             //       ),
//                             //     ),
//                             //     borderRadius: const BorderRadius.only(
//                             //         topLeft: Radius.circular(15),
//                             //         topRight: Radius.circular(15))),
//                           ),
//                           // Positioned(
//                           //     bottom: 0,
//                           //     left: 5,
//                           //     right: 1,
//                           //     child: Text(
//                           //         _homeController.Products['hits'][index]
//                           //                     ['recipe']['label']
//                           //                 .toString()
//                           //                 .contains(":")
//                           //             ? _homeController.Products['hits'][index]
//                           //                     ['recipe']['label']
//                           //                 .toString()
//                           //                 .split(": ")[1]
//                           //             : _homeController.Products['hits'][index]
//                           //                 ['recipe']['label'],
//                           //         style: context.textTheme.displaySmall!
//                           //             .copyWith(color: Colors.white))),
//                         ]),
//                         Container(
//                           margin:
//                               const EdgeInsets.only(top: 5, left: 5, right: 5),
//                           width: double.infinity,
//                           height: 140,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Center(child: Text(
//                                   _homeController.Products['hits'][index]
//                                               ['recipe']['label']
//                                           .toString()
//                                           .contains(":")
//                                       ? _homeController.Products['hits'][index]
//                                               ['recipe']['label']
//                                           .toString()
//                                           .split(": ")[1]
//                                       : _homeController.Products['hits'][index]
//                                           ['recipe']['label'],
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(color: Colors.white)),),
//                               Center(
//                                 child: Text(
//                                   "Calories : ${_homeController.Products['hits'][index]['recipe']['calories'].toInt()}",
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(color: Colors.black),
//                                 ),
//                               ),
//                               Container(
//                                 alignment: Alignment.center,
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 10, vertical: 10),
//                                 decoration: BoxDecoration(
//                                     color: secondaryColor,
//                                     borderRadius: BorderRadius.circular(15)),
//                                 child: Text(
//                                   _homeController.Products['hits'][index]
//                                           ['recipe']['dishType'][0]
//                                       .toString()
//                                       .tr,
//                                   softWrap: false,
//                                   style: context.textTheme.displaySmall!
//                                       .copyWith(
//                                           fontSize: 16, color: Colors.white),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   )
//                 );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/rapide.dart';

class HomePage extends StatelessWidget {
  final HomeController _homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          _homeController.IsDark.value ? Colors.black : Colors.white,
      body: SafeArea(
        child: Scrollbar(
          child: RefreshIndicator(
            onRefresh: () => _homeController.OnRefresh(),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min, // Ajouté ici
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hi, user!",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: _homeController.IsDark.value
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Recherchez les ingrédients",
                              style: TextStyle(
                                fontSize: 16,
                                color: _homeController.IsDark.value
                                    ? Colors.white70
                                    : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        CircleAvatar(
                          backgroundImage: AssetImage('assets/lo.png'),
                          radius: 25,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextField(
                      controller: _homeController.textEditingController,
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          Get.toNamed('/searchCategory', arguments: value);
                        }
                      },
                      decoration: InputDecoration(
                        prefixIcon:
                            const Icon(Icons.search, color: Colors.grey),
                        hintText: 'Rechercher...',
                        filled: true,
                        fillColor: _homeController.IsDark.value
                            ? Colors.grey[850]
                            : Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Catégories",
                          style:context.textTheme.displayLarge!.copyWith(
                              fontSize: 20,
                              color: _homeController.IsDark.value
                                  ? Colors.white
                                  : primaryColor,)
                        ),
                       
                        GestureDetector(
                          onTap: () {
                            Get.toNamed('/allcategories');
                          },
                          child: Text(
                            "Voir plus >",
                            style: TextStyle(
                              fontSize: 16,
                              color: _homeController.IsDark.value
                                  ? Colors.white54
                                  : secondaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  MyCategories(),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                         
                          child: Text(
                            'Top recettes',
                            style: context.textTheme.displayLarge!.copyWith(
                              fontSize: 20,
                              color: _homeController.IsDark.value
                                  ? Colors.white
                                  : primaryColor,
                            ),
                          ),
                        ),
                        Container(
                         
                          child: GestureDetector(
                            onTap: () {
                              print(1);
                              try {
                                print(1);
                                if (_homeController.Products != null &&
                                    _homeController.Products.containsKey(
                                        'hits') &&
                                    _homeController.Products['hits'] != null) {
                                  print(2);
                                  print(
                                      "Navigation vers la page AllRecipes avec les données :");
                                  print(_homeController.Products['hits']);
                                  Get.toNamed("/allrecipes",
                                      arguments:
                                          _homeController.Products['hits']);
                                  print(22);
                                } else {
                                  print(3);
                                  Get.snackbar(
                                    "Erreur",
                                    "Les données des recettes ne sont pas disponibles.",
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                }
                              } catch (e) {
                                print("Erreur lors de la navigation: $e");
                              }
                            },
                            child: Text(
                              "Voir plus >",
                              style: TextStyle(
                                fontSize: 16,
                                color: _homeController.IsDark.value
                                    ? Colors.white54
                                    : secondaryColor,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    height: 275,
                    child: MyListView(),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 20, left: 10),
                    child: Text(
                      'Recette rapide',
                      style: context.textTheme.displayLarge!.copyWith(
                        fontSize: 20,
                        color: _homeController.IsDark.value
                            ? Colors.white
                            : primaryColor,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    height: 255,
                    child: QuickRecipesWidget(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget MyCategories() {
    return Container(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _homeController.Categories.length > 5
            ? 5
            : _homeController.Categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Get.toNamed('/searchCategory',
                  arguments: _homeController.Categories[index]['name']);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width: 100,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                      colorFilter:
                          ColorFilter.mode(Colors.black38, BlendMode.darken),
                      fit: BoxFit.cover,
                      image: NetworkImage(
                          _homeController.Categories[index]['image-url']))),
              child: Center(
                child: Text(
                  _homeController.Categories[index]['name'].toString().tr,
                  style: TextStyle(
                    fontSize: 16,
                    color: _homeController.IsDark.value
                        ? Colors.black
                        : Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget MyListView() {
    return Obx(
      () => ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _homeController.Categories.length > 5
            ? 5
            : _homeController.Categories.length,
        itemBuilder: (context, index) {
          return _homeController.loading.value
              ? Container(
                  width: 200,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey.shade300,
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : GestureDetector(
                  onTap: () {
                    Get.toNamed("/recipepage",
                        arguments: _homeController.Products['hits'][index]);
                  },
                  child: Container(
                    width: 200,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: _homeController.Products['hits'][index]['recipe']
                                        ['images'] !=
                                    null &&
                                _homeController.Products['hits'][index]
                                        ['recipe']['images']['REGULAR'] !=
                                    null
                            ? NetworkImage(
                                _homeController.Products['hits'][index]
                                    ['recipe']['images']['REGULAR']['url'],
                              )
                            : AssetImage('assets/images/placeholder.png')
                                as ImageProvider,
                        colorFilter: ColorFilter.mode(
                          Colors.black.withOpacity(0.5),
                          BlendMode.darken,
                        ),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween, // Gérer l'espacement
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Spacer(), // Ajoute un espace flexible pour pousser le contenu vers le bas
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _homeController.Products['hits'][index]
                                    ['recipe']['label'],
                                style: context.textTheme.titleLarge!.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(
                                  height:
                                      4), // Espace entre la ligne et le label
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.access_time,
                                          color: Colors.white, size: 16),
                                      const SizedBox(width: 4),
                                      Text(
                                        "${_homeController.Products['hits'][index]['recipe']['totalTime']} min",
                                        style: context.textTheme.bodyMedium!
                                            .copyWith(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      const Icon(Icons.people,
                                          color: Colors.white, size: 16),
                                      const SizedBox(width: 4),
                                      Text(
                                        "${_homeController.Products['hits'][index]['recipe']['yield']} serv",
                                        style: context.textTheme.bodyMedium!
                                            .copyWith(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
