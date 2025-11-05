import 'package:flutter/material.dart';

import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/layouts/responsive_layout.dart';
import 'layouts/customer_edit_mobile.dart';

class CustomerEditInfoPage extends StatelessWidget {
  const CustomerEditInfoPage({
    super.key,
    required this.id,
    this.name,
    this.email,
    this.gender,
    this.birthday,
    this.customerType,
    this.city,
    this.ward,
    this.area,
    this.unit,
    this.school,
    this.position,
    this.request,
    this.note,
    this.phone,
  });

  final int id;
  final String? phone;
  final String? name;
  final String? email;
  final String? gender;
  final String? birthday;
  final String? customerType;
  final String? city;
  final String? ward;
  final String? area;
  final String? unit;
  final String? school;
  final String? position;
  final String? request;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: CustomerEditMobile(
            id: id,
            name: name,
            phone: phone,
            email: email,
            gender: gender,
            birthday: birthday,
            customerType: customerType,
            city: city,
            ward: ward,
            area: area,
            unit: unit,
            school: school,
            position: position,
            request: request,
            note: note,
          ),
          tablet: const Placeholder(),
          desktop: const Placeholder(),
        ),
      ),
    );
  }
}
