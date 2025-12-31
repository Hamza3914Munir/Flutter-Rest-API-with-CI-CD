import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../models/category.dart';
import 'product_details_screen.dart';

class ProductsByCategoryScreen extends StatelessWidget {
  final Category category;
  const ProductsByCategoryScreen({required this.category, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder:  (ctx, provider, _) {
        final products = provider.productsByCategory;

        return Scaffold(
          appBar:  AppBar(
            title: Text("${category.name} Products"),
            centerTitle: true,
            elevation: 0,
          ),
          body: products. isEmpty
              ? Center(
            child: Text(
              "No products in this category.",
              style: TextStyle(fontSize:  16, color: Colors.grey),
            ),
          )
              : ListView.builder(
            padding: EdgeInsets. all(8.0),
            itemCount: products.length,
            itemBuilder: (ctx, i) {
              final p = products[i];
              return Card(
                margin:
                EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                elevation: 2,
                child: ListTile(
                  contentPadding:  EdgeInsets.all(12.0),
                  leading: p.thumbnail != null
                      ?  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      p.thumbnail!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey[300],
                          child: Icon(Icons.image_not_supported),
                        );
                      },
                    ),
                  )
                      : Container(
                    width: 60,
                    height: 60,
                    color: Colors. grey[300],
                    child: Icon(Icons.image),
                  ),
                  title:  Text(
                    p.title,
                    style: TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4),
                      Text(
                        '\$${p.price. toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.green,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 4),
                      if (p.discountPercentage != null)
                        Text(
                          'Discount: ${p.discountPercentage!. toStringAsFixed(2)}%',
                          style:  TextStyle(
                            fontSize: 12,
                            color: Colors.red,
                          ),
                        ),
                    ],
                  ),
                  trailing: Icon(Icons.chevron_right, color: Colors.blue),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailsScreen(product: p),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}