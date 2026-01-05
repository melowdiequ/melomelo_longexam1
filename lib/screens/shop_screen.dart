import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_horizontal_product_card.dart';
import '../widgets/custom_vertical_product_card.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final List<Map<String, dynamic>> barkedProducts = [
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

  final List<Map<String, dynamic>> saleProducts = [
    {
      "name": "NU Shirt",
      "price": "₱500.00",
      "size": "S",
      "stars": 4,
      "desc": "Cute cotton shirt.",
      "image": "assets/images/T-shirt.png",
    },
    {
      "name": "Headphones",
      "price": "₱5000.00",
      "size": "N/A",
      "stars": 5,
      "desc": "Cool headphones! You can disassociate when you use it ^__^",
      "image": "assets/images/Headphones.png",
    },
    {
      "name": "Lanyard",
      "price": "₱50.00",
      "size": "N/A",
      "stars": 5,
      "desc": "Lanyard with a sleek design",
      "image": "assets/images/Lanyard.png",
    },
    {
      "name": "Jacket",
      "price": "₱900.00",
      "size": "L",
      "stars": 5,
      "desc": "Very comfy jacket",
      "image": "assets/images/Jacket.png",
    },
    {
      "name": "NU Smart Watch",
      "price": "₱3000.00",
      "size": "N/A",
      "stars": 3,
      "desc": "Smart watch with NU Logo, so cool !",
      "image": "assets/images/Smartwatch.png",
    },
    {
      "name": "Backpack",
      "price": "₱450.00",
      "size": "N/A",
      "stars": 5,
      "desc": "Backpack you can put heavy items in !",
      "image": "assets/images/bag.png",
    },
    {
      "name": "NU Beanie",
      "price": "₱200.00",
      "size": "N/A",
      "stars": 2,
      "desc": "Beanie with cool design",
      "image": "assets/images/beanie.png",
    },
    {
      "name": "NU Cap",
      "price": "₱150.00",
      "size": "N/A",
      "stars": 1,
      "desc": "Cap to shield you to the scorching heat of the sun",
      "image": "assets/images/cap.png",
    },
    {
      "name": "NU Duffle Bag",
      "price": "₱600.00",
      "size": "N/A",
      "stars": 5,
      "desc": "Duffel bag for your travel shenanigans",
      "image": "assets/images/duffle bag.png",
    },
    {
      "name": "Keychain",
      "price": "₱50.00",
      "size": "N/A",
      "stars": 5,
      "desc": "Cute keychain",
      "image": "assets/images/keychain.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.fromLTRB(ScreenUtil().setSp(20),
            ScreenUtil().setSp(60), ScreenUtil().setSp(20), 0),
        color: Colors.white,
        width: ScreenUtil().screenWidth,
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: CircleAvatar(
                radius: ScreenUtil().setSp(30),
                backgroundColor: NU_YELLOW,
                child: Padding(
                  padding: EdgeInsets.all(ScreenUtil().setSp(12.5)),
                  child: Image.asset('assets/images/nubdexchange_logo.png'),
                ),
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                text: 'Hello, Glyza!',
                fontSize: ScreenUtil().setSp(20),
                color: NU_BLUE,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                text:
                    'Welcome to NU Bulldog Exchange! ',
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                text: 'Barked',
                fontSize: ScreenUtil().setSp(15),
                color: NU_BLUE,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),

            SizedBox(
              width: double.infinity,
              height: ScreenUtil().setHeight(270),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: barkedProducts.map((item) {
                    return Padding(
                      padding:
                          EdgeInsets.only(right: ScreenUtil().setWidth(10)),
                      child: CustomVerticalProductCard(
                        prodName: item['name'],
                        prodPrice: item['price'],
                        prodSize: item['size'],
                        numStars: item['stars'],
                        imagePath: item['image'],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),
            Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                text: 'On Sale',
                fontSize: ScreenUtil().setSp(15),
                color: NU_YELLOW,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            ...saleProducts.map((item) {
              return Padding(
                padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(10)),
                child: CustomHorizontalProductCard(
                  prodName: item['name'],
                  prodSize: item['size'],
                  prodPrice: item['price'],
                  numStars: item['stars'],
                  quantity: 1,
                  description: item['desc'],
                  isCart: false,
                  isCheckout: false,
                  imagePath: item['image'],
                ),
              );
            }),

            SizedBox(height: ScreenUtil().setHeight(20)),
          ],
        ),
      ),
    );
  }
}