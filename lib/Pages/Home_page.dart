import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_app/Pages/cart_page.dart';
import 'package:market_app/components/grocery_item_tile.dart';
import 'package:market_app/model/cart_model.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(floatingActionButton: FloatingActionButton(backgroundColor: Colors.black,
      onPressed:()=>Navigator.push(context, MaterialPageRoute(
        builder: (context)=>CartPage())),child: Icon(Icons.shopping_bag,color: Colors.white,),),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),

          
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Good Morning,',
                style: GoogleFonts.nunito(
                  fontSize: 22,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 4),

         
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Let's order fresh\nitems for you 🥑",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  height: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 25),

           
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Divider(
                color: Colors.grey[400],
                thickness: 1.2,
              ),
            ),

            const SizedBox(height: 20),

           
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Fresh Items',
                    style: GoogleFonts.nunito(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[700],
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 15),

           
            Expanded(
              child: Consumer<CartModel>(
                builder: (context, value, child) => GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: value.shopItems.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1 / 0.65,
                  ),
                  itemBuilder: (context, index) => GroceryItemTile(
                    itemName: value.shopItems[index][0],
                    itemPrice: value.shopItems[index][1],
                    imagePath: value.shopItems[index][2],
                    color: value.shopItems[index][3],
                    onPressed: ()=>Provider.of<CartModel>(context,listen: false).addItemToCart(index),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
