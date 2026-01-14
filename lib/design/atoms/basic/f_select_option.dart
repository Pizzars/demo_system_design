import 'package:flutter/material.dart';



class SelectOption<T> {
  final String label;
  final T value;
  final IconData? icon;
  final Color? iconColor;
  final String? description;
  final bool enabled;

  const SelectOption({
    this.label = '',
    required this.value,
    this.icon,
    this.iconColor,
    this.description,
    this.enabled = true,
  });

  
  const SelectOption.simple({
    required this.label,
    required this.value,
  }) : icon = null,
       iconColor = null,
       description = null,
       enabled = true;

  
  const SelectOption.withIcon({
    required this.label,
    required this.value,
    required this.icon,
    this.iconColor,
    this.description,
    this.enabled = true,
  });

  factory SelectOption.fromJson(Map<String, dynamic> json) => SelectOption<T>(
        label: json['label'] as String? ?? '',
        value: json['value'] as T,
        description: json['description'] as String?,
        enabled: json['enabled'] as bool? ?? true,
      );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['label'] = label;
    data['value'] = value;
    if (description != null) data['description'] = description;
    data['enabled'] = enabled;
    return data;
  }

  SelectOption<T> copyWith({
    String? label,
    T? value,
    IconData? icon,
    Color? iconColor,
    String? description,
    bool? enabled,
  }) {
    return SelectOption<T>(
      label: label ?? this.label,
      value: value ?? this.value,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      description: description ?? this.description,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SelectOption<T> && 
           other.value == value &&
           other.label == label;
  }

  @override
  int get hashCode => value.hashCode ^ label.hashCode;

  @override
  String toString() => 'SelectOption(label: $label, value: $value, enabled: $enabled)';
}
