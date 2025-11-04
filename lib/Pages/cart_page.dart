import 'package:flutter/material.dart';
import 'package:market_app/model/cart_model.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My cart'),
      leading: GestureDetector(onTap: () => Navigator.pop(context),child: Icon(Icons.arrow_back)),),
    body: Consumer<CartModel>(builder: (context,value,child){
      return Column(
        //List of cart items

        children: [
        Expanded(child: ListView.builder(itemCount: value.cartItems.length,
          itemBuilder: (context,index){
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(decoration: BoxDecoration(color: Colors.grey[200],borderRadius: BorderRadius.circular(8)),
              child: ListTile(leading: Image.asset(value.cartItems[index][2]),
              subtitle: Text(value.cartItems[index][1]),
                title: Text(value.cartItems[index][0]),
                trailing: IconButton(onPressed: ()=>Provider.of<CartModel>(context,listen: false).removeItemFromCart(index), icon: Icon(Icons.cancel)),
              ),
            ),
          );

        })
        ),
        Container(padding: EdgeInsets.all(17),margin: EdgeInsets.all(20),decoration: BoxDecoration(color: Colors.green,borderRadius: BorderRadius.circular(10)),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //Price 
          children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text('Total price',style: TextStyle(color: Colors.green[100]),),
            SizedBox(height: 2,),
            Text('\$'+value.calculateTotal(),style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),),
          ],),
          //pay now button
          Container(decoration: BoxDecoration(border: Border.all(color: Colors.green.shade100),
          borderRadius: BorderRadius.circular(12)),
          padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Text('Pay Now',style: TextStyle(color: Colors.white),),
                SizedBox(width: 2,),
                Icon(Icons.arrow_forward,color: Colors.white,size: 22,)
              ],
            ),
          )



        ],),)
      ],
      );
    }),
    );
  }
}