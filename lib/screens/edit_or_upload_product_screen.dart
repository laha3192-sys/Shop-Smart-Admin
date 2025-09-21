import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:e_commerce_and_admin_app/constants/app_constants.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/constants/my_validators.dart';
import 'package:e_commerce_and_admin_app/models/product_model.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/loading_manager.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:imgbb_uploader/imgbb.dart';
import 'package:uuid/uuid.dart';

class EditOrUploadProductScreen extends StatefulWidget {
  const EditOrUploadProductScreen({super.key, this.productModel});
  static const routName = '/EditUploadProductForm';
  final ProductModel? productModel;
  @override
  State<EditOrUploadProductScreen> createState() =>
      _EditOrUploadProductScreenState();
}

class _EditOrUploadProductScreenState extends State<EditOrUploadProductScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  XFile? _pickedImage;
  String? productnetworkImage;
  bool isLoading = false;
  bool isEditing = false;
  String? productImageUrl;
  late TextEditingController _titleEditingController,
      _priceEditingController,
      _descriptionEditingController,
      _quantityEditingController;

  @override
  void initState() {
    if (widget.productModel != null) {
      isEditing = true;
      productnetworkImage = widget.productModel!.productImage;
      _categoryValue = widget.productModel!.productCategory;
    }

    _titleEditingController = TextEditingController(
      text: widget.productModel?.productTitle,
    );
    _priceEditingController = TextEditingController(
      text: widget.productModel?.productPrice,
    );
    _descriptionEditingController = TextEditingController(
      text: widget.productModel?.productDescreption,
    );
    _quantityEditingController = TextEditingController(
      text: widget.productModel?.productQuantity,
    );
    super.initState();
  }

  @override
  void dispose() {
    _titleEditingController.dispose();
    _priceEditingController.dispose();
    _descriptionEditingController.dispose();
    _quantityEditingController.dispose();
    super.dispose();
  }

  String? _categoryValue;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return LoadingManager(
      isLoading: isLoading,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            title: CustomText(
              text: "Upload a new product",
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 20),
                  // if (isEditing && productnetworkImage != null) ...[
                  //   ClipRRect(
                  //     borderRadius: BorderRadiusGeometry.circular(12),
                  //     child: Image.network(
                  //       productnetworkImage!,
                  //       height: size.width * .5,
                  //       alignment: Alignment.center,
                  //     ),
                  //   ),
                  // ]
                  if (isEditing && productnetworkImage != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl: productnetworkImage!,
                        height: size.width * .5,
                        alignment: Alignment.center,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const Center(
                          child:
                              CircularProgressIndicator(), // مؤشر تحميل أثناء جلب الصورة
                        ),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.error,
                          color: Colors.red,
                          size: 40,
                        ),
                      ),
                    ),
                  ] else if (_pickedImage == null) ...[
                    SizedBox(
                      width: size.width * .4 + 10,
                      height: size.width * .4,
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(12),
                        child: DottedBorder(
                          options: RectDottedBorderOptions(
                            color: Colors.blue,
                            dashPattern: [10, 0],
                            strokeWidth: 2,
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.image_outlined,
                                  size: 80,
                                  color: Colors.blue,
                                ),
                                TextButton(
                                  onPressed: () {
                                    localImagePicker();
                                  },
                                  child: CustomText(
                                    text: "Pick Product image",
                                    fontSize: 14,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(12),
                      child: Image.file(
                        File(_pickedImage!.path),
                        height: size.width * .5,
                        alignment: Alignment.center,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                  if (_pickedImage != null || productnetworkImage != null) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            localImagePicker();
                          },
                          child: CustomText(
                            text: "Pick another image",
                            fontSize: 14,
                            color: Colors.blue,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            removePickedImage();
                          },
                          child: CustomText(
                            text: "remove image",
                            fontSize: 14,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                  SizedBox(height: 25),
                  DropdownButton(
                    hint: Text(_categoryValue ?? "Select Category"),
                    value: _categoryValue,
                    items: AppConstants.categoriesDropDownList,
                    onChanged: (String? value) {
                      setState(() {
                        _categoryValue = value;
                      });
                    },
                  ),
                  SizedBox(height: 25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),

                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _titleEditingController,
                            key: ValueKey("Title"),
                            maxLength: 80,
                            maxLines: 2,
                            minLines: 1,
                            keyboardType: TextInputType.multiline,
                            textInputAction: TextInputAction.newline,
                            decoration: InputDecoration(
                              hintText: "Product Title",
                            ),
                            validator: (value) {
                              return MyValidators.upLoadProductTexts(
                                value: value,
                                toBeRetunedString: "please enter a valid title",
                              );
                            },
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Flexible(
                                flex: 1,
                                child: TextFormField(
                                  controller: _priceEditingController,
                                  key: ValueKey("Price \$"),

                                  keyboardType: TextInputType.number,
                                  inputFormatters: <TextInputFormatter>[
                                    FilteringTextInputFormatter.allow(
                                      RegExp(r'^(\d+)?\.?d{0,2}'),
                                    ),
                                  ],
                                  decoration: InputDecoration(
                                    hintText: "Price",
                                    prefix: CustomText(
                                      text: "\$",
                                      color: Colors.blue,
                                      fontSize: 16,
                                    ),
                                  ),
                                  validator: (value) {
                                    return MyValidators.upLoadProductTexts(
                                      value: value,
                                      toBeRetunedString: "Price is missing",
                                    );
                                  },
                                ),
                              ),
                              SizedBox(width: 10),
                              Flexible(
                                flex: 1,
                                child: TextFormField(
                                  controller: _quantityEditingController,
                                  key: ValueKey("Quantity"),

                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  decoration: InputDecoration(hintText: "Qty"),
                                  validator: (value) {
                                    return MyValidators.upLoadProductTexts(
                                      value: value,
                                      toBeRetunedString: "Quantity is missed",
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          TextFormField(
                            controller: _descriptionEditingController,
                            key: ValueKey("Description"),
                            maxLength: 1000,
                            maxLines: 8,
                            minLines: 5,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: InputDecoration(
                              hintText: "Product Description",
                            ),
                            validator: (value) {
                              return MyValidators.upLoadProductTexts(
                                value: value,
                                toBeRetunedString: "Description is missed",
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: kBottomNavigationBarHeight + 10),
                ],
              ),
            ),
          ),

          bottomSheet: SizedBox(
            height: kBottomNavigationBarHeight + 20,
            child: Material(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(12),
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    icon: Icon(Icons.clear),
                    onPressed: () {},
                    label: CustomText(
                      text: "Clear",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(12),
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    icon: Icon(Icons.upload),
                    onPressed: () {
                      if (isEditing) {
                        _editProduct();
                      } else {
                        _uploadProduct();
                      }
                    },
                    label: CustomText(
                      text: isEditing ? 'Edit Product' : "Upload Product",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void clearForm() {
    _titleEditingController.clear();
    _priceEditingController.clear();
    _descriptionEditingController.clear();
    _quantityEditingController.clear();
  }

  void removePickedImage() {
    setState(() {
      _pickedImage = null;
      productnetworkImage = null;
    });
  }

  Future<void> _uploadProduct() async {
    FocusScope.of(context).unfocus();
    // لازم اتحقق من الصوره قبل ما احفظ البيانات
    if (_pickedImage == null) {
      MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "Make sure to pick up an image",
        function: () {},
      );
      return;
    }
    if (_categoryValue == null) {
      MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "Category is empty",
        function: () {},
      );
      return;
    }

    final isValid = _formKey.currentState!.validate();

    if (isValid) {
      _formKey.currentState!.save();

      try {
        setState(() {
          isLoading = true;
        });
        // productImageUrl = _pickedImage!.path;
        // if (_pickedImage != null) {
        //   final ref = FirebaseStorage.instance
        //       .ref()
        //       .child('ProductsImages')
        //       .child('${productId}.jpg');
        //   await ref.putFile(File(_pickedImage!.path));
        //   productImageUrl = await ref.getDownloadURL();
        // }
        // رفع الصورة على ImgBB
        // استخدم API key بتاعك
        final apiKey = kImgbbApiKey;
        final res = await ImgbbUploader(apiKey).uploadImageFile(
          imageFile: File(_pickedImage!.path),
          name: 'product_${Uuid().v4()}',
          expiration: 0, // ممكن تخلي الصورة تنتهي بعد وقت لو عايز
        );

        if (res == null || res.data?.url == null) {
          throw Exception("Failed to upload to ImgBB");
        }

        productImageUrl = res.data!.displayUrl; // رابط الصورة من ImgBB
        final productId = Uuid().v4();
        await FirebaseFirestore.instance
            .collection(kProducts)
            .doc(productId)
            .set({
              kProductId: productId,
              kProductTitle: _titleEditingController.text.trim(),
              kProductPrice: _priceEditingController.text.trim(),
              kProductImage: productImageUrl,
              kProductCategory: _categoryValue,
              kProductDescription: _descriptionEditingController.text.trim(),
              kProductQuantity: _quantityEditingController.text.trim(),
              kCreatedAt: Timestamp.now(),
            });

        // دي بكدج انا منزلها بتظهر علي هيئه شعار
        Fluttertoast.showToast(
          msg: "Product has been added",
          toastLength: Toast.LENGTH_SHORT,

          textColor: Colors.white,
        );
        //ساعات الـ(widget)  ممكن تكون اتشالت من الشاشة , بس فيه عملية لسه شغالة (زي Future أو async function).
        if (!mounted) return;
        await MyAppMethod.showErrorOrWarningDialog(
          context: context,
          title: "Clear form?",
          isError: false,
          function: () {
            clearForm();
            removePickedImage();
          },
        );
      } on FirebaseException catch (e) {
        await MyAppMethod.showErrorOrWarningDialog(
          context: context,
          title: "An error has been occured ${e.message}",
          function: () {},
        );
      } catch (e) {
        await MyAppMethod.showErrorOrWarningDialog(
          context: context,
          title: "An error has been occured $e",
          function: () {},
        );
      } finally {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _editProduct() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (_pickedImage == null && productnetworkImage == null) {
      MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "Please Pick up an Image",
        function: () {},
      );
      return;
    }

    if (_categoryValue == null) {
      MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "Category is empty",
        function: () {},
      );
      return;
    }

    if (isValid) {
      _formKey.currentState!.save();

      try {
        setState(() {
          isLoading = true;
        });
        if (_pickedImage != null) {
          final apiKey = kImgbbApiKey; // استبدل بمفتاح API الفعلي
          final res = await ImgbbUploader(apiKey).uploadImageFile(
            imageFile: File(_pickedImage!.path),
            name: 'product_${const Uuid().v4()}',
            expiration: 0, // 0 لعدم انتهاء الصلاحية
          );

          if (res == null || res.data?.url == null) {
            throw Exception("فشل رفع الصورة إلى ImgBB");
          }

          productImageUrl = res.data!.displayUrl; // رابط الصورة الجديد
        } else {
          productImageUrl = productnetworkImage; // الاحتفاظ برابط الصورة القديم
        }
        // if (_pickedImage != null) {
        //   final ref = FirebaseStorage.instance
        //       .ref()
        //       .child('ProductsImages')
        //       .child('${widget.productModel!.productId}.jpg');
        //   await ref.putFile(File(_pickedImage!.path));
        //   productImageUrl = await ref.getDownloadURL();
        // }

        await FirebaseFirestore.instance
            .collection(kProducts)
            .doc(widget.productModel!.productId)
            .update({
              kProductId: widget.productModel!.productId,
              kProductTitle: _titleEditingController.text,
              kProductPrice: _priceEditingController.text,
              kProductImage: productImageUrl,
              kProductCategory: _categoryValue,
              kProductDescription: _descriptionEditingController.text,
              kProductQuantity: _quantityEditingController.text,
              kCreatedAt: widget.productModel!.createdAt,
            });

        // دي بكدج انا منزلها بتظهر علي هيئه شعار
        Fluttertoast.showToast(
          msg: "Product has been edited",
          toastLength: Toast.LENGTH_SHORT,

          textColor: Colors.white,
        );
        //ساعات الـ(widget)  ممكن تكون اتشالت من الشاشة , بس فيه عملية لسه شغالة (زي Future أو async function).
        if (!mounted) return;
        await MyAppMethod.showErrorOrWarningDialog(
          context: context,
          title: "Clear form?",
          isError: false,
          function: () {
            clearForm();
            removePickedImage();
          },
        );
      } on FirebaseException catch (e) {
        await MyAppMethod.showErrorOrWarningDialog(
          context: context,
          title: "An error has been occured ${e.message}",
          function: () {},
        );
      } catch (e) {
        await MyAppMethod.showErrorOrWarningDialog(
          context: context,
          title: "An error has been occured $e",
          function: () {},
        );
      } finally {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> localImagePicker() async {
    final ImagePicker picker = ImagePicker();
    await MyAppMethod.imagePickerDialog(
      context: context,
      cameraFun: () async {
        _pickedImage = await picker.pickImage(source: ImageSource.camera);
        setState(() {
          productnetworkImage = null;
        });
      },
      galleryFun: () async {
        _pickedImage = await picker.pickImage(source: ImageSource.gallery);
        setState(() {
          productnetworkImage = null;
        });
      },
      removeFun: () {
        setState(() {
          _pickedImage = null;
        });
      },
    );
  }
}
