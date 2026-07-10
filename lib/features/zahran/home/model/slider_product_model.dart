class ProductsModel {
  ProductsModel({
    this.success,
    this.statusCode,
    this.message,
    this.data,
    this.errors,
  });

  final bool? success;
  final int? statusCode;
  final String? message;
  final ProductsData? data;
  final dynamic errors;

  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    return ProductsModel(
      success: json['success'] as bool?,
      statusCode: _toInt(json['status_code']),
      message: json['message'] as String?,
      data: json['data'] is Map<String, dynamic>
          ? ProductsData.fromJson(json['data'] as Map<String, dynamic>)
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
}

class ProductsData {
  ProductsData({
    this.data = const [],
    this.meta,
  });

  final List<ProductData> data;
  final Meta? meta;

  factory ProductsData.fromJson(Map<String, dynamic> json) {
    return ProductsData(
      data: (json['data'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(ProductData.fromJson)
              .toList() ??
          const [],
      meta: json['meta'] is Map<String, dynamic>
          ? Meta.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((item) => item.toJson()).toList(),
      'meta': meta?.toJson(),
    };
  }
}

class ProductData {
  ProductData({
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

  final int? id;
  final String? name;
  final String? slug;
  final double? price;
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
  final Brand? brand;
  final List<CategoryData> categories;
  final List<TagData> tags;
  final List<ProductVariant> products;

  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
      id: _toInt(json['id']),
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      price: _toDouble(json['price']),
      isVariation: json['is_variation'] as bool?,
      isDiscountFixed: json['is_discount_fixed'] as bool?,
      discount: json['discount'] as num?,
      rating: json['rating'] as num?,
      mainImage: json['main_image'] as String?,
      sizeChart: json['size_chart'] as String?,
      description: json['description'] as String?,
      specifications: json['specifications'] as String?,
      isPackage: _toInt(json['is_package']),
      details: json['details'] as String?,
      brand: json['brand'] is Map<String, dynamic>
          ? Brand.fromJson(json['brand'] as Map<String, dynamic>)
          : null,
      categories: (json['categories'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(CategoryData.fromJson)
              .toList() ??
          const [],
      tags: (json['tags'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(TagData.fromJson)
              .toList() ??
          const [],
      products: (json['products'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(ProductVariant.fromJson)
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
}

class Brand {
  Brand({
    this.slug,
    this.name,
    this.image,
    this.productsCount,
  });

  final String? slug;
  final String? name;
  final String? image;///Todo i want this image in my slider
  final int? productsCount;

  factory Brand.fromJson(Map<String, dynamic> json) {
    return Brand(
      slug: json['slug'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
      productsCount: _toInt(json['products_count']),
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
}

class CategoryData {
  CategoryData({
    this.slug,
    this.name,
    this.description,
    this.image,
    this.productsCount,
  });

  final String? slug;
  final String? name;
  final String? description;
  final String? image;
  final int? productsCount;

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      slug: json['slug'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      productsCount: _toInt(json['products_count']),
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
}

class TagData extends CategoryData {
  TagData({
    super.slug,
    super.name,
    super.description,
    super.image,
    super.productsCount,
  });

  factory TagData.fromJson(Map<String, dynamic> json) {
    return TagData(
      slug: json['slug'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      productsCount: _toInt(json['products_count']),
    );
  }
}

class ProductVariant {
  ProductVariant({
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

  final int? id;
  final String? name;
  final String? slug;
  final double? price;
  final double? discountedPrice;
  final bool? isDiscountFixed;
  final num? discount;
  final List<Stock> stock;
  final int? purchaseCount;
  final String? brandName;
  final List<CategoryData> categories;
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
  final Reviews? reviews;

  factory ProductVariant.fromJson(Map<String, dynamic> json) {
    return ProductVariant(
      id: _toInt(json['id']),
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      price: _toDouble(json['price']),
      discountedPrice: _toDouble(json['discounted_price']),
      isDiscountFixed: json['is_discount_fixed'] as bool?,
      discount: json['discount'] as num?,
      stock: (json['stock'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(Stock.fromJson)
              .toList() ??
          const [],
      purchaseCount: _toInt(json['purchase_count']),
      brandName: json['brand_name'] as String?,
      categories: (json['categories'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(CategoryData.fromJson)
              .toList() ??
          const [],
      rating: json['rating'] as num?,
      saleUnit: json['sale_unit'] as String?,
      isPackage: _toInt(json['is_package']),
      quantityLimit: json['quantity_limit'] as String?,
      taxType: json['tax_type'] as String?,
      orderTax: json['order_tax'] as num?,
      mainProductId: _toInt(json['main_product_id']),
      images: json['images'] is List<dynamic>
          ? json['images'] as List<dynamic>
          : const [],
      mainImage: json['main_image'] as String?,
      variationTypes: json['variation_types'] is List<dynamic>
          ? json['variation_types'] as List<dynamic>
          : const [],
      shippableProduct: _toInt(json['shippable_product']),
      returnable: _toInt(json['returnable']),
      reviews: json['reviews'] is Map<String, dynamic>
          ? Reviews.fromJson(json['reviews'] as Map<String, dynamic>)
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
}

class Stock {
  Stock({
    this.id,
    this.warehouseId,
    this.quantity,
  });

  final int? id;
  final int? warehouseId;
  final int? quantity;

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      id: _toInt(json['id']),
      warehouseId: _toInt(json['warehouse_id']),
      quantity: _toInt(json['quantity']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'warehouse_id': warehouseId,
      'quantity': quantity,
    };
  }
}

class Reviews {
  Reviews({
    this.data = const [],
  });

  final List<dynamic> data;

  factory Reviews.fromJson(Map<String, dynamic> json) {
    return Reviews(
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
}

class Meta {
  Meta({
    this.total,
    this.currentPage,
    this.itemsPerPage,
    this.totalPages,
  });

  final int? total;
  final int? currentPage;
  final int? itemsPerPage;
  final int? totalPages;

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      total: _toInt(json['total']),
      currentPage: _toInt(json['current_page']),
      itemsPerPage: _toInt(json['items_per_page']),
      totalPages: _toInt(json['total_pages']),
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
}

int? _toInt(dynamic value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  if (value is String) {
    return int.tryParse(value);
  }
  return null;
}

double? _toDouble(dynamic value) {
  if (value is double) {
    return value;
  }
  if (value is num) {
    return value.toDouble();
  }
  if (value is String) {
    return double.tryParse(value);
  }
  return null;
}
