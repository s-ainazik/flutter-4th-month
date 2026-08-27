import 'package:flutter/material.dart';
import 'package:hw1/product.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {
  final PageController _pageController = PageController();

  int currentImage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    // ВРЕМЕННЫЙ СПИСОК КАРТИНОК
    final List<String> imageUrls = [
      product.imageUrl,
      'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800',
      'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=800',
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ФОТО ТОВАРА СО СТЕКОМ
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: imageUrls.length,

                    onPageChanged: (index) {
                      setState(() {
                        currentImage = index;
                      });
                    },

                    itemBuilder: (context, index) {
                      return Image.network(
                        imageUrls[index],
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),

                // Кнопка назад
                Positioned(
                  top: 30,
                  left: 16,
                  child: CircleAvatar(
                    backgroundColor:
                    Colors.black.withOpacity(0.4),
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),

                // Кнопки Избранное и Поделиться
                Positioned(
                  top: 30,
                  right: 16,
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor:
                        Colors.black.withOpacity(0.4),
                        child: const Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(width: 10),

                      CircleAvatar(
                        backgroundColor:
                        Colors.black.withOpacity(0.4),
                        child: const Icon(
                          Icons.ios_share,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // ДИНАМИЧЕСКИЕ ТОЧКИ
                Positioned(
                  bottom: 16,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: List.generate(
                      imageUrls.length,
                          (index) {
                        final isActive =
                            currentImage == index;

                        return AnimatedContainer(
                          duration: const Duration(
                            milliseconds: 200,
                          ),
                          margin:
                          const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isActive
                                ? const Color(
                              0xFFE25532,
                            )
                                : Colors.grey.withOpacity(
                              0.6,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Text(
                        '${product.price} ₩',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(width: 8),

                      const Text(
                        'Договорная',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color.fromRGBO(
                            226,
                            85,
                            50,
                            1,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Описание',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(
                        39,
                        38,
                        42,
                        1,
                      ),
                      borderRadius:
                      BorderRadius.circular(5),
                    ),
                    child: const Text(
                      'Эти наушники — верный спутник в мире звука и стиля. С их элегантным дизайном и превосходным качеством звучания вы погружаетесь в музыкальный опыт нового уровня. Наушники идеально сбалансированы между комфортом и функциональностью, обеспечивая чистоту звука и ясные высокие частоты. Идеальный выбор для тех, кто ценит каждую ноту и стремится к идеальному звучанию в любой обстановке.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Colors.white70,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Продавец',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // КАРТОЧКА ПРОДАВЦА
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(
                        39,
                        38,
                        42,
                        1,
                      ),
                      borderRadius:
                      BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 25,
                          backgroundImage: NetworkImage(
                            'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.sellerName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                  FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),

                              Row(
                                children: const [
                                  Icon(
                                    Icons.star,
                                    size: 14,
                                    color: Colors.orange,
                                  ),

                                  SizedBox(width: 4),

                                  Text(
                                    'Отзывы (20)',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.chevron_right,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // КНОПКА СВЯЗИ
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color.fromRGBO(
                          226,
                          85,
                          50,
                          1,
                        ),
                        padding:
                        const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Связаться с продавцом',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // КНОПКА ПОЖАЛОВАТЬСЯ
                  Center(
                    child: SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromRGBO(39, 38, 42, 1),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              'Пожаловаться',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.warning_amber_rounded,
                              color: Colors.red,
                              size: 15,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}