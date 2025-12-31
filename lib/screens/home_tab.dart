import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import 'product_details_screen.dart';

class HomeTab extends StatefulWidget {
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false).fetchAllProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (ctx, provider, _) {
        if (provider.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if (provider.products.isEmpty) {
          return Center(
            child: Text(
              'No products found.',
              style: TextStyle(fontSize: 16, color: Colors. grey),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(8.0),
          itemCount: provider.products.length,
          itemBuilder: (ctx, idx) {
            final p = provider.products[idx];
            return Card(
              margin:  EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
              elevation: 2,
              child: ListTile(
                contentPadding: EdgeInsets. all(12.0),
                leading: p.thumbnail != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    p.thumbnail! ,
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
                    :  Container(
                  width: 60,
                  height: 60,
                  color: Colors. grey[300],
                  child: Icon(Icons.image),
                ),
                title: Text(
                  p. title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Column(
                  crossAxisAlignment:  CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text(
                      '\$${p.price. toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight. w600,
                        color: Colors.green,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Stock: ${p.stock}',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                trailing: Icon(Icons.chevron_right, color: Colors.blue),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailsScreen(product:  p),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}