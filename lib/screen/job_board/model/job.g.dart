// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Job _$JobFromJson(Map<String, dynamic> json) => _Job(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String? ?? '',
  pickup: Address.fromJson(json['pickup'] as Map<String, dynamic>),
  dropOff: Address.fromJson(json['drop_off'] as Map<String, dynamic>),
  datePosted: DateTime.parse(json['date_posted'] as String),
  expectedDeliveryDate: DateTime.parse(
    json['expected_delivery_date'] as String,
  ),
  jobType:
      $enumDecodeNullable(_$JobTypeEnumMap, json['jobType']) ?? JobType.normal,
);

Map<String, dynamic> _$JobToJson(_Job instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'pickup': instance.pickup,
  'drop_off': instance.dropOff,
  'date_posted': instance.datePosted.toIso8601String(),
  'expected_delivery_date': instance.expectedDeliveryDate.toIso8601String(),
  'jobType': _$JobTypeEnumMap[instance.jobType]!,
};

const _$JobTypeEnumMap = {
  JobType.normal: 'normal',
  JobType.accepted: 'accepted',
  JobType.rejected: 'rejected',
};

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  addressLine1: json['addressLine1'] as String? ?? '',
  postcode: json['postcode'] as String? ?? '',
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'addressLine1': instance.addressLine1,
  'postcode': instance.postcode,
};
