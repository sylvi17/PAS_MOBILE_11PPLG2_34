import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/tv_controller.dart';
import '../controllers/favorite_controller.dart';
import '../widgets/tv_card.dart';

class HomePages extends StatelessWidget {
  final tv = Get.put(TVController());
  final fav = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TV Shows"),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () => Get.toNamed('/favorite'),
          ),
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () => Get.toNamed('/profile'),
          ),
        ],
      ),
      body: Obx(() {
        if (tv.loading.value) return Center(child: CircularProgressIndicator());

        return ListView.builder(
          itemCount: tv.tvList.length,
          itemBuilder: (context, index) {
            final item = tv.tvList[index];
            return TVCard(
              img: item.image,
              title: item.name,
              onTap: () => fav.add(item),
            );
          },
        );
      }),
    );
  }
}
