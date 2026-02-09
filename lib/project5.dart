import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

abstract class AppColors {
  static const Color primaryColor = Color(0xFFD535A8);
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF8EBF6);
}

//1.Stateless Widget (налаштування MyApp)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppColors.primaryColor,
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const CatGalleryScreen(),
    );
  }
}

//2.Stateful Widget (CatGalleryScreen)
//віджет + зміна стану
class CatGalleryScreen extends StatefulWidget {
  const CatGalleryScreen({super.key});

  @override
  State<CatGalleryScreen> createState() => _CatGalleryScreenState();
}

class _CatGalleryScreenState extends State<CatGalleryScreen> {

  //загальна кількість лайків (стан)
  int _totalLikes = 0;

  //метод зміни стану
  void _incrementLikes() {
    setState(() {
      _totalLikes++; //додає +1
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Галерея котиків"),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.white,
        centerTitle: true,
      ),

      //вивід лічильника зверху, а фото списком
      body: Column(
        children: [

          //контейнер з лічильником
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            width: double.infinity,
            child: Column(
              children: [
                const Text(
                    "Зібрано вподобайок:",

                    style: TextStyle(
                        fontSize: 18,
                    ),
                ),

                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "$_totalLikes", //змінна стану
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.favorite,
                      color: Color(0xFFAC0F0F),
                      size: 32,
                    ),
                  ],
                ),
              ],
            ),
          ),

          //список котиків
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                //3.підняття стану (Lifting State Up)
                //передаю функцію _incrementLikes у Stateless віджет


                CatPost(
                  name: "Мурчик",
                  imageUrl: "https://images.prom.ua/4224863764_w640_h320_milye-kotiki-flizelinovye.jpg",
                  onLikeTap: _incrementLikes,
                ),

                CatPost(
                  name: "Сніжок",
                  imageUrl: "https://vetzo.com.ua/wp-content/uploads/2022/10/BbW3PXa.jpg",
                  onLikeTap: _incrementLikes,
                ),

                CatPost(
                  name: "Пухнастик",
                  imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnAl-9sdzvgfFDHE6cNld7ggC9hH5OuN6ofQ&s",
                  onLikeTap: _incrementLikes,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//3.CatPost (Stateless Widget)
//віджет показує картинку і кнопку (декомпозиція на Stateless)
class CatPost extends StatelessWidget {
  final String name;
  final String imageUrl;
  final VoidCallback onLikeTap; //типізація (функція без аргументів)

  const CatPost({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.onLikeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(

      margin: const EdgeInsets.only(bottom: 20), //відступи між фото
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        children: [

          //фото
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
            ),
            child: Image.network(
              imageUrl,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          //кнопка і текст
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                  ),
                ),

                //кнопка лайк
                ElevatedButton.icon(
                  onPressed: onLikeTap,
                  icon: const Icon(Icons.thumb_up),
                  label: const Text("Лайк"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}