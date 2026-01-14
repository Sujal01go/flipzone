import 'package:flipzone/addtocart.dart';
import 'package:flutter/material.dart';


class ProductDescription extends StatefulWidget {
  const ProductDescription({super.key, required this.description, required this.price, required this.title, required this.imageUrl, required this.brand, required this.category, required this.warrantyInformation, required this.returnPolicy, required this.availability});
  final String description ;
  final String price ;
  final String title ;
  final String imageUrl ;
  final String brand ;
  final String category ;
  final String warrantyInformation;
  final String returnPolicy;
  final String availability ;
  @override
  State<ProductDescription> createState() => _ProductDescriptionState();
}

class _ProductDescriptionState extends State<ProductDescription> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Description'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children:  [
            Container(
              height: 200,
              width: 370,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.imageUrl),
                  fit: BoxFit.contain,
                ),
                border: Border.all(color: const Color.fromARGB(255, 0, 0, 0)),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Price : \$${widget.price}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10,),
                  Text(widget.description,style: const TextStyle(fontSize: 18,fontWeight: FontWeight.w800),),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Text('Brand : ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      Text(widget.brand,style:TextStyle(fontSize: 18,fontWeight: FontWeight.w400)),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Category : ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
                      Text(widget.category,style:TextStyle(fontSize: 18,fontWeight: FontWeight.w400)),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Warranty Information : ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
                      Text(widget.warrantyInformation,style:TextStyle(fontSize: 18,fontWeight: FontWeight.w400)),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Return Policy : ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
                      Text(widget.returnPolicy,style:TextStyle(fontSize: 18,fontWeight: FontWeight.w400)),
                    ],
                  ),
                  Row(
                    children: [
                      Text('Availability : ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
                      Text(widget.availability,style:TextStyle(fontSize: 18,fontWeight: FontWeight.w400)),
                    ],
                  ),
                  SizedBox(height:130.0),
                  AddToCart()
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}