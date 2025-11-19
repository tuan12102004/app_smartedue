import 'package:app_smartedu_3220/features/home/domain/entities/slider/item_slider_entity.dart';

class SliderEntity {
  SliderEntity({
    required this.id,
    required this.name,
    required this.desc,
    required this.plainKey,
    required this.items,
  });

  final int? id;
  final String? name;
  final String? desc;
  final String? plainKey;
  final List<ItemSliderEntity> items;
}
