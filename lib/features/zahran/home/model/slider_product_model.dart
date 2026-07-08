class ProductsResponseModel {
  final bool? success;
  final int? statusCode;
  final String? message;
  final ProductsDataModel? data;
  final dynamic errors;

  const ProductsResponseModel({
    this.success,
    this.statusCode,
    this.message,
    this.data,
    this.errors,
  });

  factory ProductsResponseModel.fromJson(Map<String, dynamic> json) {
    return ProductsResponseModel(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      message: json['message'] as String?,
      data: json['data'] is Map<String, dynamic>
          ? ProductsDataModel.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      errors: json['errors'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'status_code': statusCode,
      'message': message,
      'data': data?.toJson(),
      'errors': errors,
    };
  }

  ProductsResponseModel copyWith({
    bool? success,
    int? statusCode,
    String? message,
    ProductsDataModel? data,
    dynamic errors,
  }) {
    return ProductsResponseModel(
      success: success ?? this.success,
      statusCode: statusCode ?? this.statusCode,
      message: message ?? this.message,
      data: data ?? this.data,
      errors: errors ?? this.errors,
    );
  }
}

class ProductsDataModel {
  final List<ProductModel> data;
  final PaginationMetaModel? meta;

  const ProductsDataModel({
    this.data = const [],
    this.meta,
  });

  factory ProductsDataModel.fromJson(Map<String, dynamic> json) {
    return ProductsDataModel(
      data: (json['data'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList() ??
          const [],
      meta: json['meta'] is Map<String, dynamic>
          ? PaginationMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((item) => item.toJson()).toList(),
      'meta': meta?.toJson(),
    };
  }

  ProductsDataModel copyWith({
    List<ProductModel>? data,
    PaginationMetaModel? meta,
  }) {
    return ProductsDataModel(
      data: data ?? this.data,
      meta: meta ?? this.meta,
    );
  }
}

class PaginationMetaModel {
  final int? total;
  final int? currentPage;
  final int? itemsPerPage;
  final int? totalPages;

  const PaginationMetaModel({
    this.total,
    this.currentPage,
    this.itemsPerPage,
    this.totalPages,
  });

  factory PaginationMetaModel.fromJson(Map<String, dynamic> json) {
    return PaginationMetaModel(
      total: json['total'] as int?,
      currentPage: json['current_page'] as int?,
      itemsPerPage: json['items_per_page'] as int?,
      totalPages: json['total_pages'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'current_page': currentPage,
      'items_per_page': itemsPerPage,
      'total_pages': totalPages,
    };
  }

  PaginationMetaModel copyWith({
    int? total,
    int? currentPage,
    int? itemsPerPage,
    int? totalPages,
  }) {
    return PaginationMetaModel(
      total: total ?? this.total,
      currentPage: currentPage ?? this.currentPage,
      itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      totalPages: totalPages ?? this.totalPages,
    );
  }
}

class ProductModel {
  final int? id;
  final String? name;
  final String? slug;
  final num? price;
  final bool? isVariation;
  final bool? isDiscountFixed;
  final num? discount;
  final num? rating;
  final String? mainImage;
  final String? sizeChart;
  final String? description;
  final String? specifications;
  final int? isPackage;
  final String? details;
  final BrandModel? brand;
  final List<CategoryModel> categories;
  final List<TagModel> tags;
  final List<ProductVariantModel> products;

  const ProductModel({
    this.id,
    this.name,
    this.slug,
    this.price,
    this.isVariation,
    this.isDiscountFixed,
    this.discount,
    this.rating,
    this.mainImage,
    this.sizeChart,
    this.description,
    this.specifications,
    this.isPackage,
    this.details,
    this.brand,
    this.categories = const [],
    this.tags = const [],
    this.products = const [],
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      price: json['price'] as num?,
      isVariation: json['is_variation'] as bool?,
      isDiscountFixed: json['is_discount_fixed'] as bool?,
      discount: json['discount'] as num?,
      rating: json['rating'] as num?,
      mainImage: json['main_image'] as String?,
      sizeChart: json['size_chart'] as String?,
      description: json['description'] as String?,
      specifications: json['specifications'] as String?,
      isPackage: json['is_package'] as int?,
      details: json['details'] as String?,
      brand: json['brand'] is Map<String, dynamic>
          ? BrandModel.fromJson(json['brand'] as Map<String, dynamic>)
          : null,
      categories: (json['categories'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(CategoryModel.fromJson)
          .toList() ??
          const [],
      tags: (json['tags'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(TagModel.fromJson)
          .toList() ??
          const [],
      products: (json['products'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(ProductVariantModel.fromJson)
          .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'price': price,
      'is_variation': isVariation,
      'is_discount_fixed': isDiscountFixed,
      'discount': discount,
      'rating': rating,
      'main_image': mainImage,
      'size_chart': sizeChart,
      'description': description,
      'specifications': specifications,
      'is_package': isPackage,
      'details': details,
      'brand': brand?.toJson(),
      'categories': categories.map((item) => item.toJson()).toList(),
      'tags': tags.map((item) => item.toJson()).toList(),
      'products': products.map((item) => item.toJson()).toList(),
    };
  }

  ProductModel copyWith({
    int? id,
    String? name,
    String? slug,
    num? price,
    bool? isVariation,
    bool? isDiscountFixed,
    num? discount,
    num? rating,
    String? mainImage,
    String? sizeChart,
    String? description,
    String? specifications,
    int? isPackage,
    String? details,
    BrandModel? brand,
    List<CategoryModel>? categories,
    List<TagModel>? tags,
    List<ProductVariantModel>? products,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      price: price ?? this.price,
      isVariation: isVariation ?? this.isVariation,
      isDiscountFixed: isDiscountFixed ?? this.isDiscountFixed,
      discount: discount ?? this.discount,
      rating: rating ?? this.rating,
      mainImage: mainImage ?? this.mainImage,
      sizeChart: sizeChart ?? this.sizeChart,
      description: description ?? this.description,
      specifications: specifications ?? this.specifications,
      isPackage: isPackage ?? this.isPackage,
      details: details ?? this.details,
      brand: brand ?? this.brand,
      categories: categories ?? this.categories,
      tags: tags ?? this.tags,
      products: products ?? this.products,
    );
  }
}

class BrandModel {
  final String? slug;
  final String? name;
  final String? image;
  final int? productsCount;

  const BrandModel({
    this.slug,
    this.name,
    this.image,
    this.productsCount,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      slug: json['slug'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      productsCount: json['products_count'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'image': image,
      'products_count': productsCount,
    };
  }

  BrandModel copyWith({
    String? slug,
    String? name,
    String? image,
    int? productsCount,
  }) {
    return BrandModel(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      image: image ?? this.image,
      productsCount: productsCount ?? this.productsCount,
    );
  }
}

class CategoryModel {
  final String? slug;
  final String? name;
  final String? description;
  final String? image;
  final int? productsCount;

  const CategoryModel({
    this.slug,
    this.name,
    this.description,
    this.image,
    this.productsCount,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      slug: json['slug'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      productsCount: json['products_count'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'description': description,
      'image': image,
      'products_count': productsCount,
    };
  }

  CategoryModel copyWith({
    String? slug,
    String? name,
    String? description,
    String? image,
    int? productsCount,
  }) {
    return CategoryModel(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      image: image ?? this.image,
      productsCount: productsCount ?? this.productsCount,
    );
  }
}

class TagModel {
  final String? slug;
  final String? name;
  final String? description;
  final String? image;
  final int? productsCount;

  const TagModel({
    this.slug,
    this.name,
    this.description,
    this.image,
    this.productsCount,
  });

  factory TagModel.fromJson(Map<String, dynamic> json) {
    return TagModel(
      slug: json['slug'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      productsCount: json['products_count'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'description': description,
      'image': image,
      'products_count': productsCount,
    };
  }

  TagModel copyWith({
    String? slug,
    String? name,
    String? description,
    String? image,
    int? productsCount,
  }) {
    return TagModel(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      image: image ?? this.image,
      productsCount: productsCount ?? this.productsCount,
    );
  }
}

class ProductVariantModel {
  final int? id;
  final String? name;
  final String? slug;
  final num? price;
  final num? discountedPrice;
  final bool? isDiscountFixed;
  final num? discount;
  final List<StockModel> stock;
  final int? purchaseCount;
  final String? brandName;
  final List<CategoryModel> categories;
  final num? rating;
  final String? saleUnit;
  final int? isPackage;
  final String? quantityLimit;
  final String? taxType;
  final num? orderTax;
  final int? mainProductId;
  final List<dynamic> images;
  final String? mainImage;
  final List<dynamic> variationTypes;
  final int? shippableProduct;
  final int? returnable;
  final ReviewsModel? reviews;

  const ProductVariantModel({
    this.id,
    this.name,
    this.slug,
    this.price,
    this.discountedPrice,
    this.isDiscountFixed,
    this.discount,
    this.stock = const [],
    this.purchaseCount,
    this.brandName,
    this.categories = const [],
    this.rating,
    this.saleUnit,
    this.isPackage,
    this.quantityLimit,
    this.taxType,
    this.orderTax,
    this.mainProductId,
    this.images = const [],
    this.mainImage,
    this.variationTypes = const [],
    this.shippableProduct,
    this.returnable,
    this.reviews,
  });

  factory ProductVariantModel.fromJson(Map<String, dynamic> json) {
    return ProductVariantModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      price: json['price'] as num?,
      discountedPrice: json['discounted_price'] as num?,
      isDiscountFixed: json['is_discount_fixed'] as bool?,
      discount: json['discount'] as num?,
      stock: (json['stock'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(StockModel.fromJson)
          .toList() ??
          const [],
      purchaseCount: json['purchase_count'] as int?,
      brandName: json['brand_name'] as String?,
      categories: (json['categories'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(CategoryModel.fromJson)
          .toList() ??
          const [],
      rating: json['rating'] as num?,
      saleUnit: json['sale_unit'] as String?,
      isPackage: json['is_package'] as int?,
      quantityLimit: json['quantity_limit'] as String?,
      taxType: json['tax_type'] as String?,
      orderTax: json['order_tax'] as num?,
      mainProductId: json['main_product_id'] as int?,
      images: json['images'] is List<dynamic>
          ? json['images'] as List<dynamic>
          : const [],
      mainImage: json['main_image'] as String?,
      variationTypes: json['variation_types'] is List<dynamic>
          ? json['variation_types'] as List<dynamic>
          : const [],
      shippableProduct: json['shippable_product'] as int?,
      returnable: json['returnable'] as int?,
      reviews: json['reviews'] is Map<String, dynamic>
          ? ReviewsModel.fromJson(json['reviews'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'price': price,
      'discounted_price': discountedPrice,
      'is_discount_fixed': isDiscountFixed,
      'discount': discount,
      'stock': stock.map((item) => item.toJson()).toList(),
      'purchase_count': purchaseCount,
      'brand_name': brandName,
      'categories': categories.map((item) => item.toJson()).toList(),
      'rating': rating,
      'sale_unit': saleUnit,
      'is_package': isPackage,
      'quantity_limit': quantityLimit,
      'tax_type': taxType,
      'order_tax': orderTax,
      'main_product_id': mainProductId,
      'images': images,
      'main_image': mainImage,
      'variation_types': variationTypes,
      'shippable_product': shippableProduct,
      'returnable': returnable,
      'reviews': reviews?.toJson(),
    };
  }

  ProductVariantModel copyWith({
    int? id,
    String? name,
    String? slug,
    num? price,
    num? discountedPrice,
    bool? isDiscountFixed,
    num? discount,
    List<StockModel>? stock,
    int? purchaseCount,
    String? brandName,
    List<CategoryModel>? categories,
    num? rating,
    String? saleUnit,
    int? isPackage,
    String? quantityLimit,
    String? taxType,
    num? orderTax,
    int? mainProductId,
    List<dynamic>? images,
    String? mainImage,
    List<dynamic>? variationTypes,
    int? shippableProduct,
    int? returnable,
    ReviewsModel? reviews,
  }) {
    return ProductVariantModel(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      price: price ?? this.price,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      isDiscountFixed: isDiscountFixed ?? this.isDiscountFixed,
      discount: discount ?? this.discount,
      stock: stock ?? this.stock,
      purchaseCount: purchaseCount ?? this.purchaseCount,
      brandName: brandName ?? this.brandName,
      categories: categories ?? this.categories,
      rating: rating ?? this.rating,
      saleUnit: saleUnit ?? this.saleUnit,
      isPackage: isPackage ?? this.isPackage,
      quantityLimit: quantityLimit ?? this.quantityLimit,
      taxType: taxType ?? this.taxType,
      orderTax: orderTax ?? this.orderTax,
      mainProductId: mainProductId ?? this.mainProductId,
      images: images ?? this.images,
      mainImage: mainImage ?? this.mainImage,
      variationTypes: variationTypes ?? this.variationTypes,
      shippableProduct: shippableProduct ?? this.shippableProduct,
      returnable: returnable ?? this.returnable,
      reviews: reviews ?? this.reviews,
    );
  }
}

class StockModel {
  final int? id;
  final int? warehouseId;
  final int? quantity;

  const StockModel({
    this.id,
    this.warehouseId,
    this.quantity,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'] as int?,
      warehouseId: json['warehouse_id'] as int?,
      quantity: json['quantity'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'warehouse_id': warehouseId,
      'quantity': quantity,
    };
  }

  StockModel copyWith({
    int? id,
    int? warehouseId,
    int? quantity,
  }) {
    return StockModel(
      id: id ?? this.id,
      warehouseId: warehouseId ?? this.warehouseId,
      quantity: quantity ?? this.quantity,
    );
  }
}

class ReviewsModel {
  final List<dynamic> data;

  const ReviewsModel({
    this.data = const [],
  });

  factory ReviewsModel.fromJson(Map<String, dynamic> json) {
    return ReviewsModel(
      data: json['data'] is List<dynamic>
          ? json['data'] as List<dynamic>
          : const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
    };
  }

  ReviewsModel copyWith({
    List<dynamic>? data,
  }) {
    return ReviewsModel(
      data: data ?? this.data,
    );
  }
}
