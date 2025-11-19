import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/order/data/models/order/order_model.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/cart_item.dart';
import 'package:injectable/injectable.dart';

abstract interface class OrderRemoteDatasource {
  Future<List<OrderModel>> getOrderList({
    required int page,
    required int limit,
    required List<String>? status,
    required String? keyword,
  });

  Future<OrderModel> getOrderDetail({required int id});

  Future<bool> addNewOrder({
    required int idCustomer,
    required List<CartItem> cartItems,
  });
}

@Injectable(as: OrderRemoteDatasource)
class OrderRemoteDatasourceImpl implements OrderRemoteDatasource {
  final DioClient dioClient;

  OrderRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<List<OrderModel>> getOrderList({
    required int page,
    required int limit,
    required List<String>? status,
    required String? keyword,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.orders,
        DioMethod.get,
        param: {
          'limit': limit,
          'page': page,
          'order_type': "PRODUCT",
          if (keyword != null) 'keyword': keyword,
          if (status != null)
            for (int i = 0; i < status.length; i++) ...{
              'status[$i]': status[i],
            },
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<OrderModel>>.fromJson(
        res.data,
        (rawJson) => List<OrderModel>.from(
          ((rawJson as Map<String, dynamic>)['orders'] as List<dynamic>).map(
            (el) => OrderModel.fromJson(el),
          ),
        ),
      );

      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<OrderModel> getOrderDetail({required int id}) async {
    try {
      final res = await dioClient.request(
        "${ApiUrls.orders}/$id",
        DioMethod.get,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<OrderModel>.fromJson(
        res.data,
        (rawJson) => OrderModel.fromJson(rawJson as Map<String, dynamic>),
      );

      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<bool> addNewOrder({
    required int idCustomer,
    required List<CartItem> cartItems,
  }) async {
    try {
      List<Map<String, dynamic>> products = [];

      if (cartItems.isNotEmpty) {
        for (var pro in cartItems) {
          products.add({
            'product_id': pro.product.id,
            'product_variation_id': pro.selectedVariation.id,
            'quantity': 1,
          });
        }
      }
      final res = await dioClient.request(
        ApiUrls.orders,
        DioMethod.post,
        param: {
          'customer_id': idCustomer,
          if (products.isNotEmpty) 'products': products,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }
}
