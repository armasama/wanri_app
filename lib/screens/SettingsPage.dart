import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';


class SettingsPage extends StatelessWidget {
  HomeController _homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
                  "Paramètres",
                  style: context.textTheme.displayLarge!.copyWith(
                      fontSize: 20,
                      color: _homeController.IsDark.value
                          ? Colors.white
                          : primaryColor),
                ),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back), color: primaryColor,),
      ),
      body: SafeArea(
        child: Container(
            child: Obx(
          () => ListView(
            children: [
             
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.all(5),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  tileColor: _homeController.IsDark.value
                      ? Colors.grey.shade800
                      : Colors.grey.shade300,
                  title: Text(
                    _homeController.IsDark.value
                        ? "Mode Clair"
                        : "Mode Sombre",
                    style: context.textTheme.displayMedium!.copyWith(
                        fontSize: 20,
                        color: _homeController.IsDark.value
                            ? Colors.white
                            : primaryColor),
                  ),
                  leading: Icon(
                    _homeController.IsDark.value
                        ? Icons.light_mode
                        : Icons.dark_mode,
                    color:
                        _homeController.IsDark.value ? Colors.white : primaryColor,
                  ),
                  trailing: Switch(
                    value: _homeController.IsDark.value,
                    onChanged: (value) {
                      _homeController.ToggleTheme(value);
                    },
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.all(0),
                decoration: BoxDecoration(
                    color: _homeController.IsDark.value
                        ? Colors.grey.shade800
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(15)),
                child: ExpansionTile(
                  backgroundColor: _homeController.IsDark.value
                      ? Colors.grey.shade800
                      : Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  title: Text(
                    "Paramètres de régime",
                    style: context.textTheme.displayMedium!.copyWith(
                        fontSize: 20,
                        color: _homeController.IsDark.value
                            ? Colors.white
                            : primaryColor),
                  ),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Equilibré",
                          style:
                              context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                        ),
                        Checkbox(
                          value: _homeController.dietBalanced.value,
                          onChanged: (value) {
                            _homeController.dietBalanced.value = value!;
                          },
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Riche en fibres",
                          style:
                              context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                        ),
                        Checkbox(
                          value: _homeController.dietHighFiber.value,
                          onChanged: (value) {
                            _homeController.dietHighFiber.value = value!;
                          },
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Riche en protéines",
                          style:
                              context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                        ),
                        Checkbox(
                          value: _homeController.dietHighProtein.value,
                          onChanged: (value) {
                            _homeController.dietHighProtein.value = value!;
                          },
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Faible teneur en glucides",
                          style:
                              context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                        ),
                        Checkbox(
                          value: _homeController.dietLowCarb.value,
                          onChanged: (value) {
                            _homeController.dietLowCarb.value = value!;
                          },
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Faible en gras",
                          style:
                              context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                        ),
                        Checkbox(
                          value: _homeController.dietLowFat.value,
                          onChanged: (value) {
                            _homeController.dietLowFat.value = value!;
                          },
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Faible teneur en sodium",
                          style:
                              context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                        ),
                        Checkbox(
                          value: _homeController.dietLowSodium.value,
                          onChanged: (value) {
                            _homeController.dietLowSodium.value = value!;
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.all(0),
                decoration: BoxDecoration(
                    color: _homeController.IsDark.value
                        ? Colors.grey.shade800
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(15)),
                child: ExpansionTile(
                    backgroundColor: _homeController.IsDark.value
                        ? Colors.grey.shade800
                        : Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    title: Text(
                      "Paramètres de santé",
                      style: context.textTheme.displayMedium!.copyWith(
                          fontSize: 20,
                          color: _homeController.IsDark.value
                              ? Colors.white
                              : primaryColor),
                    ),
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Sans alcool",
                            style:
                                context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                          ),
                          Checkbox(
                            value: _homeController.healthFreeAlcohol.value,
                            onChanged: (value) {
                              _homeController.healthFreeAlcohol.value = value!;
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Sans œufs",
                            style:
                                context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                          ),
                          Checkbox(
                            value: _homeController.healthEggFree.value,
                            onChanged: (value) {
                              _homeController.healthEggFree.value = value!;
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Sans Poissons",
                            style:
                                context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                          ),
                          Checkbox(
                            value: _homeController.healthFishFree.value,
                            onChanged: (value) {
                              _homeController.healthFishFree.value = value!;
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Sans gluten",
                            style:
                                context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                          ),
                          Checkbox(
                            value: _homeController.healthGlutenFree.value,
                            onChanged: (value) {
                              _homeController.healthGlutenFree.value = value!;
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Sans huile",
                            style:
                                context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                          ),
                          Checkbox(
                            value: _homeController.healthNoOil.value,
                            onChanged: (value) {
                              _homeController.healthNoOil.value = value!;
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Végétarien",
                            style:
                                context.textTheme.bodyLarge!.copyWith(fontSize: 18),
                          ),
                          Checkbox(
                            value: _homeController.healthVegetarian.value,
                            onChanged: (value) {
                              _homeController.healthVegetarian.value = value!;
                            },
                          ),
                        ],
                      ),
                    ]),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: secondaryColor,
                    ),
                    onPressed: () {
                      _homeController.SaveSettings();
                    },
                    child: Text(
                      "Enrégistrer",
                      style: context.textTheme.displayMedium!
                          .copyWith(color: Colors.white),
                    )),
              )
            ],
          ),
        )),
      ),
    );
  }
}
