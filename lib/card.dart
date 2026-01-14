import 'package:flutter/material.dart';
import 'desc.dart';

class ShoppingContainer extends StatefulWidget {
   const ShoppingContainer({super.key, required this.description, required this.price, required this.title, required this.imageUrl, required this.brand, required this.category, required this.warrantyInformation, required this.returnPolicy, required this.availability});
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
  State<ShoppingContainer> createState() => _ShoppingContainerState();
}

class _ShoppingContainerState extends State<ShoppingContainer> {
  bool isFavorite = false;
  bool isCart=false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(context,
          PageRouteBuilder(transitionDuration:Duration(milliseconds:300) ,pageBuilder: (_, animation, __) =>FadeTransition(
          opacity: animation,
           child: ScaleTransition(
          scale: Tween(begin: 0.95, end: 1.0).animate(animation),
          child: ProductDescription(description: widget.description, price: widget.price, title: widget.title, imageUrl: widget.imageUrl, brand: widget.brand, category: widget.category, warrantyInformation: widget.warrantyInformation, returnPolicy: widget.returnPolicy, availability: widget.availability),
          
          ))
          
          
          ));
        },
        child: Container(
        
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
          
          child: Stack(
            children:[
              Container(
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(12),
                     gradient: LinearGradient(
                       begin: Alignment.topCenter,
                       end: Alignment.bottomCenter,
                       colors: [
                         Colors.transparent,
                         Color.fromARGB(120, 0, 0, 0),
                         
                       ],
                     ),
                   ),
                 ),
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(onPressed: (){
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        }, 
                        icon:  Icon(Icons.favorite_border, color: isFavorite? Colors.red : const Color.fromARGB(255, 0, 0, 0),)),
                      ),
                    ],
                  ),
                  SizedBox(height: 53,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Text(widget.title.toString(), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white), maxLines: 2,
                                    overflow: TextOverflow.ellipsis,softWrap: true,),
                             SizedBox(height: 2),
                             Text('\$${widget.price}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white),),
                          ]
                        ),
                      ),
                      SizedBox(width: 0,),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(onPressed: (){
                          setState(() {
                            isCart = !isCart ;
                          });
                        }, 
                        icon: Icon(Icons.shopping_cart, color: isCart?const Color.fromARGB(255, 255, 220, 22):Colors.black,)
                        ),
                        
                      )
                    ])
                 
                  
                  
                ],
                           ),
             ),
            ]
          ),
        
        ),
      ),
    );
  }
}