import 'package:flutter/material.dart';
import 'package:hw1/product.dart';
import 'package:hw1/screens/product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  Widget _buildCategory(String title, String imageUrl) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundImage: NetworkImage(imageUrl),
          backgroundColor: Colors.white,
        ),
        SizedBox(height: 8),
        Text(title, style: TextStyle(fontSize: 12, color: Colors.white)),
      ],
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(30, 30, 35, 1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[800]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Стэк для фото и сердечка
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    product.imageUrl,
                    height: 130, 
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // ВОТ ОНИ — твои сердечки ❤️
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${product.price} ₩',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    product.city,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(226, 85, 50, 1),
                    ),
                  ),
                  Text(
                    product.date,
                    style: TextStyle(fontSize: 10, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  final List<Product> products = [
    Product(
      name: 'Наушники Beats by Dre',
      price: 400000,
      city: 'Алматы',
      date: 'Сегодня, 15:30',
      imageUrl: 'https://softech.kg/image/catalog/Products/Acsessuary/Apple/Beats/Studio%203%20Wireless/2a.jpg',
      description: 'Описание...',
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
      description: 'Описание...',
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
              // Шапка (Город + Колокольчик)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(221, 78, 42, 1),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          padding: EdgeInsets.all(4),
                          child: Icon(Icons.location_on_outlined, size: 22, color: Colors.white),
                        ),
                        SizedBox(width: 8),
                        Text('Ваш город: Сеул', style: TextStyle(fontSize: 13, color: Colors.white)),
                      ],
                    ),
                    Icon(Icons.notifications_none, color: Colors.white, size: 28),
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
                      hintStyle: TextStyle(color: Color(0xFF9F9F9F), fontSize: 14),
                      prefixIcon: Icon(Icons.search, color: Colors.grey[400], size: 22),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(10),
                    ),
                  ),
                ),
              ),

              // Баннер с громкоговорителем
              BannerSlider(),

              // Категории...
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Категории', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    TextButton(onPressed: () {}, child: Text('Все', style: TextStyle(color: Color.fromRGBO(226, 85, 50, 1)))),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 4,
                  children: [
                    _buildCategory('Одежда', 'https://img.freepik.com/free-psd/grey-knit-sweater-mens-fashion-winter-apparel-casual-wear-soft-texture-comfortable-clothing_191095-84711.jpg?w=740'),
                    _buildCategory('Дом', 'https://img.freepik.com/free-photo/3d-rendering-wooden-house_23-2151264367.jpg'),
                    _buildCategory('Техника', 'https://img.freepik.com/free-vector/smartphone-with-gradient-wallpaper_23-2147842889.jpg?w=740'),
                    _buildCategory('Авто', 'https://img.freepik.com/premium-psd/drill-png-isolated-transparent-background-psd_723616-13315.jpg?w=740'),
                  ],
                ),
              ),

              // Сетка с сердечками
              Padding(
                padding: EdgeInsets.all(16),
                child: Text('Рекомендации', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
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

class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  int currentIndex = 0;
  final PageController controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 120,
          child: PageView(
            controller: controller,
            onPageChanged: (index) => setState(() => currentIndex = index),
            children: [bannerItem(), bannerItem()],
          ),
        ),
        SizedBox(height: 12),
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: List.generate(2, (index) {
              bool isActive = index == currentIndex;
              return AnimatedContainer(
                duration: Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 40 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isActive ? Color.fromARGB(255, 255, 68, 40) : Color.fromARGB(255, 50, 50, 55),
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget bannerItem() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 255, 68, 40),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Реклама', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Здесь могла быть ваша реклама', style: TextStyle(color: Colors.white, fontSize: 16)),
            ],
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Icon(Icons.campaign, color: Colors.white.withOpacity(0.3), size: 60),
          ),
        ],
      ),
    );
  }
}