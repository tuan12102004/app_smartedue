import 'package:app_smartedu_3220/common/blocs/paginator/paginator_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/usecase/search_and_get_all_customer_usecase.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/usecase/get_order_list_usecase.dart';
import 'package:app_smartedu_3220/features/post/domain/entity/post_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/features/product/domain/usecase/get_product_by_catalog_usecase.dart';
import 'package:app_smartedu_3220/features/school/domain/entities/school_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/usecase/get_list_transactions_usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  DioClient get dioClient => DioClient();

  @lazySingleton
  SharedPrefsService sharedPrefsService(SharedPreferences prefs) =>
      SharedPrefsService(prefs: prefs);

  @factoryMethod
  SelectBloc<bool> get selectBoolBloc => SelectBloc<bool>();

  @factoryMethod
  SelectBloc<DateTime> get selectDateBloc => SelectBloc<DateTime>();

  @factoryMethod
  SelectBloc<int> get selectIntBloc => SelectBloc<int>();

  @factoryMethod
  SelectBloc<Set<String>> get selectSetBloc => SelectBloc<Set<String>>();

  @factoryMethod
  SelectBloc<String> get selectStringBloc => SelectBloc<String>();

  @factoryMethod
  PaginatorBloc<CatalogEntity, NoParam> get catalogBloc =>
      PaginatorBloc<CatalogEntity, NoParam>();

  @factoryMethod
  PaginatorBloc<NotiEntity, NoParam> get notiPagiBloc =>
      PaginatorBloc<NotiEntity, NoParam>();

  @factoryMethod
  PaginatorBloc<SupportEntity, String> get supportPagiBloc =>
      PaginatorBloc<SupportEntity, String>();

  @factoryMethod
  PaginatorBloc<PostEntity, String> get postPagiBloc =>
      PaginatorBloc<PostEntity, String>();

  @factoryMethod
  PaginatorBloc<ProductEntity, GetProductByCatalogParam> get productBloc =>
      PaginatorBloc<ProductEntity, GetProductByCatalogParam>();

  @factoryMethod
  PaginatorBloc<OrderEntity, GetOrderListParam> get orderBloc =>
      PaginatorBloc<OrderEntity, GetOrderListParam>();

  @factoryMethod
  PaginatorBloc<TransactionEntity, GetListTransactionsParams>
  get transactionBloc =>
      PaginatorBloc<TransactionEntity, GetListTransactionsParams>();

  @factoryMethod
  PaginatorBloc<SchoolEntity, NoParam> get schoolBloc =>
      PaginatorBloc<SchoolEntity, NoParam>();

  @factoryMethod
  PaginatorBloc<CustomerEntity, SearchAndGetAllCustomerParams>
  get customerBloc =>
      PaginatorBloc<CustomerEntity, SearchAndGetAllCustomerParams>();
}
