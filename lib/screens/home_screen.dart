import 'package:flutter/material.dart';
import 'package:hw1/product.dart';
import 'package:hw1/screens/product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  Widget _buildCategory(String title, String imageUrl) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundImage: NetworkImage(imageUrl), // Фото из интернета
          backgroundColor: Colors.white,
        ),
        SizedBox(height: 8),
        Text(title, style: TextStyle(fontSize: 12, color: Colors.white)),
      ],
    );
  }

  Widget _buildProductCard(BuildContext context,Product product) {
    return  GestureDetector(
    onTap: () {
      // Переход на детальный экран
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductDetailScreen(product: product),
        ),
      );
    },
    child:  Container(
      width: 200,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Color.fromRGBO(30, 30, 35, 1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stack с фото и иконкой
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  product.imageUrl,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: () {
                      // Добавить в избранное
                    },
                    padding: EdgeInsets.all(4),
                    constraints: BoxConstraints(),
                  ),
                ),
              ),
            ],
          ),
          // Информация о товаре
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '${product.price} ₩',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Договорная',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color.fromRGBO(226, 85, 50, 1),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  product.city,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(226, 85, 50, 1),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  product.date,
                  style: TextStyle(fontSize: 11, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }

  final List<Product> products = [
  Product(
    name: 'Наушники Beats by Dre',
    price: 400000,
    city: 'Алматы',
    date: 'Сегодня, 15:30',
    imageUrl: 'https://softech.kg/image/catalog/Products/Acsessuary/Apple/Beats/Studio%203%20Wireless/2a.jpg',
    description: 'Эти наушники — верный спутник в мире звука и стиля. С их элегантным дизайном и превосходным качеством звучания вы погружаетесь в музыкальный опыт нового уровня.',
    sellerName: 'Иванов Иван',
    rating: 5.0,
    reviews: 20,
  ),
  Product(
    name: 'Очки Prada',
    price: 80000,
    city: 'Алматы',
    date: 'Сегодня, 15:30',
    imageUrl: 'https://luxoptica.ua/upload/iblock/7aa/ebyyr0xd863z20bqtcmoexc52wz9o68e.jpg',
    description: 'Стильные солнцезащитные очки Prada. Оригинал, полный комплект.',
    sellerName: 'Петрова Анна',
    rating: 4.8,
    reviews: 15,
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Город
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(221, 78, 42, 1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.location_on_outlined,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Ваш город: Сеул',
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ],
                ),
              ),

              // Поиск
              Padding(
                padding: EdgeInsets.all(10),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(39, 38, 42, 1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey[800]!),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Введите название товара',
                      hintStyle: TextStyle(
                        color: Color(0xFF9F9F9F),
                        fontSize: 14,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey[400],
                        size: 22,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(10),
                    ),
                  ),
                ),
              ),

              // Реклама
              Container(
                margin: EdgeInsets.all(16),
                height: 105,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(226, 85, 50, 1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Здесь могла быть ваша реклама',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),

              // Заголовок категорий
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Категории',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Посмотреть все',
                        style: TextStyle(color: Color.fromRGBO(226, 85, 50, 1)),
                      ),
                    ),
                  ],
                ),
              ),

              // Категории кружки
              Padding(
                padding: EdgeInsets.all(16),
                child: GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 4,
                  children: [
                    _buildCategory(
                      'Одежда',
                      'https://img.freepik.com/free-psd/grey-knit-sweater-mens-fashion-winter-apparel-casual-wear-soft-texture-comfortable-clothing_191095-84711.jpg?semt=ais_hybrid&w=740&q=80',
                    ),
                    _buildCategory(
                      'Недвижимость',
                      'https://img.freepik.com/free-photo/3d-rendering-wooden-house_23-2151264367.jpg',
                    ),
                    _buildCategory(
                      'Электроника',
                      'https://img.freepik.com/free-vector/smartphone-with-gradient-wallpaper_23-2147842889.jpg?semt=ais_hybrid&w=740&q=80',
                    ),
                    _buildCategory(
                      'Все для дома',
                      'https://img.freepik.com/premium-psd/drill-png-isolated-transparent-background-psd_723616-13315.jpg?semt=ais_hybrid&w=740&q=80',
                    ),
                  ],
                ),
              ),

              // Заголовок Рекомендации
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Рекомендации',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              // Горизонтальный список товаров
              SizedBox(
                height: 345,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.all(16),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return _buildProductCard(context, products[index]);
                  },
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
