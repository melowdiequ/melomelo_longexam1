import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_vertical_product_card.dart';
import '../widgets/custom_horizontal_product_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<Map<String, dynamic>> recommendedItems = [
    {
      "name": "Backpack",
      "price": "₱450.00",
      "size": "Large capacity",
      "stars": 5,
      "image": "assets/images/bag.png", 
    },
    {
      "name": "NU Powerbank",
      "price": "₱1000.00",
      "size": "N/A",
      "stars": 4,
      "image": "assets/images/powerbank.png",
    },
    {
      "name": "Scarf",
      "price": "₱120.00",
      "size": "Long",
      "stars": 5,
      "image": "assets/images/scarf.png",
    },
    {
      "name": "Shoes",
      "price": "599.00",
      "size": "38",
      "stars": 4,
      "image": "assets/images/shoes.png",
    },
    {
      "name": "NU Socks",
      "price": "₱90.00",
      "size": "Small",
      "stars": 5,
      "image": "assets/images/socks.png",
    },
  ];

  final List<Map<String, dynamic>> toPayItems = [
    {
      "name": "Shirt",
      "price": "₱799.00",
      "size": "L",
      "stars": 4,
      "image": "assets/images/T-shirt.png",
    },
    {
      "name": "Shirt",
      "price": "₱299.00",
      "size": "M",
      "stars": 5,
      "image": "assets/images/T-shirt.png",
    },
  ];

  final List<Map<String, dynamic>> toShipItems = [
    {
      "name": "Scarf",
      "price": "₱120.00",
      "size": "Long",
      "stars": 5,
      "image": "assets/images/scarf.png",
    },
    {
      "name": "Shoes",
      "price": "599.00",
      "size": "38",
      "stars": 4,
      "image": "assets/images/shoes.png",
    },
    {
      "name": "NU Socks",
      "price": "₱90.00",
      "size": "Small",
      "stars": 5,
      "image": "assets/images/socks.png",
    },
  ];

  final List<Map<String, dynamic>> toReceiveItems = [
    {
      "name": "Backpack",
      "price": "₱450.00",
      "size": "Large capacity",
      "stars": 5,
      "image": "assets/images/bag.png", 
    },
    {
      "name": "NU Powerbank",
      "price": "₱1000.00",
      "size": "N/A",
      "stars": 4,
      "image": "assets/images/powerbank.png",
    },
    {
      "name": "Scarf",
      "price": "₱120.00",
      "size": "Long",
      "stars": 5,
      "image": "assets/images/scarf.png",
    },
    {
      "name": "Shoes",
      "price": "599.00",
      "size": "38",
      "stars": 4,
      "image": "assets/images/shoes.png",
    },
    {
      "name": "NU Socks",
      "price": "₱90.00",
      "size": "Small",
      "stars": 5,
      "image": "assets/images/socks.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: ScreenUtil().setHeight(60)),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(
                          'assets/images/glygly.JPG'),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Glyza Bermudez',
                          fontSize: ScreenUtil().setSp(25),
                          color: NU_BLUE,
                          fontWeight: FontWeight.w900,
                        ),
                        SizedBox(height: ScreenUtil().setHeight(3)),
                        Row(
                          children: [
                            CustomText(
                              text: 'Coins ',
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            CustomText(
                              text: '100000',
                              fontSize: ScreenUtil().setSp(12),
                              color: NU_YELLOW,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: CustomText(
                  text: 'Recommended for you',
                  fontSize: ScreenUtil().setSp(20),
                  color: NU_BLUE,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: SizedBox(
                  height: ScreenUtil().setHeight(320),
                  child: GridView.count(
                    padding: EdgeInsets.zero,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    children: recommendedItems.map((item) {
                      return CustomVerticalProductCard(
                        prodName: item['name'],
                        prodPrice: item['price'],
                        prodSize: item['size'],
                        numStars: item['stars'],
                        imagePath: item['image'],
                      );
                    }).toList(),
                  ),
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: CustomText(
                  text: 'My Items',
                  fontSize: ScreenUtil().setSp(20),
                  color: NU_BLUE,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: NU_BLUE,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'To Pay',
                      fontSize: ScreenUtil().setSp(15),
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'To Ship',
                      fontSize: ScreenUtil().setSp(15),
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'To Received',
                      fontSize: ScreenUtil().setSp(15),
                    ),
                  ),
                ],
              ),
              Container(
                margin:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                height: ScreenUtil().setHeight(1000),
                child: TabBarView(
                  children: [
                    _toPay(),
                    _toShip(),
                    _toReceived(),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toPay() {
    return Column(
      children: toPayItems.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: CustomHorizontalProductCard(
            prodName: item['name'],
            prodSize: item['size'],
            prodPrice: item['price'],
            numStars: item['stars'],
            isCheckout: true,
            imagePath: item['image'],
          ),
        );
      }).toList(),
    );
  }

  Widget _toShip() {
    return Column(
      children: toShipItems.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: CustomHorizontalProductCard(
            prodName: item['name'],
            prodSize: item['size'],
            prodPrice: item['price'],
            numStars: item['stars'],
            isCheckout: true,
            imagePath: item['image'],
          ),
        );
      }).toList(),
    );
  }

  Widget _toReceived() {
    return Column(
      children: toReceiveItems.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: CustomHorizontalProductCard(
            prodName: item['name'],
            prodSize: item['size'],
            prodPrice: item['price'],
            numStars: item['stars'],
            isCheckout: true,
            imagePath: item['image'],
          ),
        );
      }).toList(),
    );
  }
}