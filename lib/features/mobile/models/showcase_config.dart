import 'package:flutter/material.dart';
import '../../../core/data/json_list_store.dart';
import 'showcase_item.dart';

class ShowcaseConfig {
  ShowcaseConfig({
    required this.title,
    required this.icon,
    required this.store,
    required this.addLabel,
    required this.editLabel,
    required this.nameLabel,
    required this.imageLabel,
    required this.emptyText,
    required this.withGithub,
  });

  final String title;
  final IconData icon;
  final JsonListStore<ShowcaseItem> store;
  final String addLabel;
  final String editLabel;
  final String nameLabel;
  final String imageLabel;
  final String emptyText;
  final bool withGithub;
}