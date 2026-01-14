import 'package:flutter/material.dart';
import 'package:flutter_add_to_cart_button/flutter_add_to_cart_button.dart';



class AddToCart extends StatefulWidget {
  const AddToCart({super.key});

  @override
  State<AddToCart> createState() => AddToCartState();
}

class AddToCartState extends State<AddToCart> {
  AddToCartButtonStateId stateId = AddToCartButtonStateId.idle;
  @override
  Widget build(BuildContext context) {
    return 
      
      
        
         AddToCartButton(
          trolley: Image.asset(
            'assets/ShoppingCart.png',
            width: 24,
            height: 24,
            color: Colors.white,
          ),
          text: Text(
            'Add to cart',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
            maxLines: 1,
            overflow: TextOverflow.fade,
          ),
          check: SizedBox(
            width: 48,
            height: 48,
            child: Icon(
              Icons.check,
              color: Colors.white,
              size: 24,
            ),
          ),
          borderRadius: BorderRadius.circular(24),
          backgroundColor: Colors.deepOrangeAccent,
          onPressed: (id) {
            if (id == AddToCartButtonStateId.idle) {
              //handle logic when pressed on idle state button.
              setState(() {
                stateId = AddToCartButtonStateId.loading;
                Future.delayed(Duration(seconds: 3), () {
                  setState(() {
                    stateId = AddToCartButtonStateId.done;
                  });
                });
              });
            } else if (id == AddToCartButtonStateId.done) {
              //handle logic when pressed on done state button.
              setState(() {
                stateId = AddToCartButtonStateId.idle;
              });
            }
          },
          stateId: stateId,
        )
      
    ;
  }
}