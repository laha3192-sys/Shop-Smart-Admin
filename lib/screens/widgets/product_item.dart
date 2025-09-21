import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/screens/edit_or_upload_product_screen.dart';
import 'package:e_commerce_and_admin_app/widgets/custom_text.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductItem extends StatefulWidget {
  const ProductItem({super.key, required this.productId});
  final String productId;
  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final getCurrentProduct = productProvider.findByProductId(widget.productId);

    Size size = MediaQuery.of(context).size;
    return getCurrentProduct == null
        ? SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.all(3),
            child: GestureDetector(
              onTap: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditOrUploadProductScreen(
                      productModel: getCurrentProduct,
                    ),
                  ),
                );
              },
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(16),
                    child: FancyShimmerImage(
                      imageUrl: getCurrentProduct.productImage,
                      width: double.infinity,
                      height: size.height * .22,
                      boxFit: BoxFit.fill,
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Flexible(
                        flex: 5,
                        child: CustomText(
                          text: getCurrentProduct.productTitle,
                          fontWeight: FontWeight.bold,
                          textOverflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          flex: 3,
                          child: CustomText(
                            text: '${getCurrentProduct.productPrice}\$',
                            fontSize: 16,
                          ),
                        ),
                        Flexible(
                          child: Material(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.lightBlue,
                            child: InkWell(
                              splashColor: Colors.red,
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                // if (cartProvider.isProductInCart(
                                //   productId: getCurrentProduct.productId,
                                // )) {
                                //   return;
                                // }
                                // cartProvider.addProductToCart(
                                //   productId: getCurrentProduct.productId,
                                // );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.add_shopping_cart_rounded,
                                  size: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                ],
              ),
            ),
          );
  }
}
