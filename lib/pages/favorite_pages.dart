import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorite_controller.dart';
import '../widgets/tv_card.dart';

class FavoritePages extends StatelessWidget {
  final fav = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorite")),
      body: Obx(() {
        if (fav.favList.isEmpty) {
          return Center(child: Text("dont favorite"));
        }
        return ListView.builder(
          itemCount: fav.favList.length,
          itemBuilder: (context, index) {
            final item = fav.favList[index];
            return TVCard(
              img: item.image,
              title: item.name,
              onTap: () => fav.remove(item),
            );
          },
        );
      }),
    );
  }
}
