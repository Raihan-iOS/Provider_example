import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/product_list_provider.dart';

class CartListScreen extends StatelessWidget {
  const CartListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart List'),
      ),
      body: Consumer<ProductListProvider>(
       
        builder: (context,controller,_) {
         
          return ListView.builder(
              itemCount: controller.getCartProductsCount ,
              itemBuilder:  (context,index) {
                final cartProduct = controller.getCartProductsList[index];
                return ListTile(
                  leading: Image.network(cartProduct.imageUrl,height: 50,width: 50,fit: BoxFit.fitHeight,),
                  title: Text(cartProduct.name),
                  subtitle: Text('\$ ${cartProduct.price}'),
                  trailing: IconButton(onPressed: (){
                    controller.removeFromCart(cartProduct.id);
                  }, icon: Icon(Icons.delete)),
                );
              });
        }
      )
    );
  }
}