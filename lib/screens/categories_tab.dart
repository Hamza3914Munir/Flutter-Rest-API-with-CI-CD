import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import 'products_by_category_screen.dart';

class CategoriesTab extends StatefulWidget {
  @override
  State<CategoriesTab> createState() => _CategoriesTabState();
}

class _CategoriesTabState extends State<CategoriesTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false).fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (ctx, provider, _) {
        if (provider. isCategoryLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if (provider.categories.isEmpty) {
          return Center(
            child: Text(
              'No categories found.',
              style: TextStyle(fontSize: 16, color: Colors. grey),
            ),
          );
        }

        return ListView. builder(
          padding: EdgeInsets.all(8.0),
          itemCount: provider.categories.length,
          itemBuilder: (ctx, idx) {
            final cat = provider.categories[idx];
            return Card(
              margin:  EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
              elevation: 2,
              child: ListTile(
                contentPadding:  EdgeInsets.all(12.0),
                leading: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue[100],
                  ),
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.category,
                    color: Colors. blue,
                  ),
                ),
                title:  Text(
                  cat.name,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  cat.slug,
                  style: TextStyle(fontSize: 12, color: Colors. grey),
                ),
                trailing: Icon(Icons.arrow_forward, color: Colors.blue),
                onTap: () async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => Center(
                      child: CircularProgressIndicator(),
                    ),
                  );

                  await provider.fetchProductsByCategory(cat. slug);

                  Navigator.pop(context); // Close loading dialog

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductsByCategoryScreen(
                        category: cat,
                      ),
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