import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/product.dart';
import 'package:provider_example/product_list_provider.dart';

import 'cart_list_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Consumer<ProductListProvider>(
              builder: (context,productListProvider,_) {
                return Badge(
                  label: Text(productListProvider.getCartProductsCount.toString()),
                    child: IconButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> CartListScreen()));
                    }, icon: Icon(Icons.shopping_cart)));
              }
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<ProductListProvider>(
          builder: (context, productListProvider, child) {

            return GridView.builder(
                itemCount: productListProvider.getProductsList.length,

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.9),
                itemBuilder: (context,index){
                  Product product =  productListProvider.getProductsList[index];
                  final isIncart = productListProvider.alreadyInCart(product.id);
                  return Card(
                    elevation: 8,

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Image.network( product.imageUrl,height: 80,width: double.infinity,fit: BoxFit.fitHeight,),
                          Text( product.name,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                          Text('\$ ${ product.price}',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                          Consumer<ProductListProvider>(
                            builder: (context,controller,_) {
                              return IconButton(onPressed: (){
                                if(isIncart){
                                  productListProvider.removeFromCart(product.id);
                                }else{
                                  controller.addProductToCart(product);
                                }
                              }, icon: Icon(isIncart ? Icons.remove_shopping_cart : Icons.add_shopping_cart));
                            }
                          )

                        ],
                      ),
                    ),
                  );

                }
            );
          }
        ),
      )
        
    );
  }
}



