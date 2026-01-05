import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_horizontal_product_card.dart';
import '../widgets/custom_text.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> cartItems = [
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
    {
      "name": "NU Powerbank",
      "price": "₱1000.00",
      "size": "N/A",
      "stars": 4,
      "desc": "1000mph",
      "image": "assets/images/powerbank.png",
    },
    {
      "name": "Scarf",
      "price": "₱120.00",
      "size": "Long",
      "stars": 5,
      "desc": "Thick",
      "image": "assets/images/scarf.png",
    },
    {
      "name": "Shoes",
      "price": "599.00",
      "size": "38",
      "stars": 4,
      "desc": "Pretty",
      "image": "assets/images/shoes.png",
    },
    {
      "name": "NU Socks",
      "price": "₱90.00",
      "size": "Small",
      "stars": 5,
      "desc": "Warms your feet",
      "image": "assets/images/socks.png",
    },
    {
      "name": "Water Bottle",
      "price": "₱200.00",
      "size": "N/A",
      "stars": 5,
      "desc": "Drink your water",
      "image": "assets/images/water bottle.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(ScreenUtil().setSp(20),
          ScreenUtil().setSp(60), ScreenUtil().setSp(20), 0),
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: Column(
        children: [
          CustomText(
            text: 'Cart',
            fontSize: ScreenUtil().setSp(25),
            color: NU_BLUE,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(
            height: ScreenUtil().setHeight(10),
          ),
          Expanded(
            flex: 1,
            child: SizedBox(
              child: ListView(
                padding: EdgeInsets.zero,
                // 2. CHANGE List.generate TO cartItems.map
                children: cartItems.map((item) {
                  return Padding(
                    padding:
                        EdgeInsets.only(bottom: ScreenUtil().setHeight(10)),
                    child: CustomHorizontalProductCard(
                      prodName: item['name'],
                      prodSize: item['size'],
                      prodPrice: item['price'],
                      numStars: item['stars'],
                      description: item['desc'],
                      isCart: true,
                      btnName: 'Check Out',
                      imagePath: item['image'], 
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}