import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:atelier7/approuter.dart';
import 'package:atelier7/data/datasource/localdatasource/user_local_data_source.dart';
import 'package:atelier7/data/repositories/article.repository.dart';
import 'package:atelier7/data/repositories/categorie.repository.dart';
import 'package:atelier7/data/repositories/user.repository.dart';
import 'package:atelier7/data/datasource/services/article_service.dart';
import 'package:atelier7/data/datasource/services/categorie.service.dart';
import 'package:atelier7/domain/usecases/article.usecase.dart';
import 'package:atelier7/domain/usecases/categorie.usecase.dart';
import 'package:atelier7/domain/usecases/user.usecase.dart';
import 'package:atelier7/presentation/widgets/myappbar.dart';
import 'package:atelier7/presentation/controllers/article.controller.dart';
import 'package:atelier7/presentation/controllers/categorie.controller.dart';
import 'package:atelier7/presentation/controllers/user.controller.dart';
import 'package:atelier7/presentation/screens/menu.dart';
import 'package:atelier7/presentation/widgets/mybottomnavbar.dart';
import 'package:atelier7/presentation/widgets/mydrawer.dart';
import 'package:persistent_shopping_cart/persistent_shopping_cart.dart';

void main() async {
  //Initialiser shoppingCart
  await PersistentShoppingCart().init();

  //injection articles getx
  Get.put(ArticleService());
  Get.put(ArticleRepository(artserv: Get.find()));
  Get.put(ArticleUseCase(respository: Get.find()));
  Get.put(ArticleController(useCase: Get.find()));

  Get.put(CategorieService());
  Get.put(CategorieRepository(catserv: Get.find()));
  Get.put(CategorieUseCase(respository: Get.find()));
  Get.put(CategorieController(useCase: Get.find()));

  Get.put(UserLocalDataSource());
  Get.put(UserRepository(localDataSource: Get.find()));
  Get.put(AuthenticateUserUseCase(repository: Get.find()));
  Get.put(AuthController(userUseCase: Get.find()));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //bch na7ina echalta l7amra
      initialRoute: '/',
      routes: appRoutes(),
      home: const Scaffold(
        appBar: MyAppBar(),
        body: Menu(),
        drawer: MyDrawer(),
        bottomNavigationBar: Mybottomnavigationbar(),
      ),
    );
  }
}
