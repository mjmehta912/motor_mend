// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthUserImpl _$$AuthUserImplFromJson(Map<String, dynamic> json) =>
    _$AuthUserImpl(
      fullName: json['fullName'] as String,
      userType: (json['userType'] as num).toInt(),
      token: json['token'] as String,
      customerId: json['customerId'] as String?,
    );

Map<String, dynamic> _$$AuthUserImplToJson(_$AuthUserImpl instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'userType': instance.userType,
      'token': instance.token,
      'customerId': instance.customerId,
    };
