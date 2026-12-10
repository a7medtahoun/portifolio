import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../models/showcase_config.dart';
import 'showcase_stores.dart';

class ShowcaseConfigs {
  ShowcaseConfigs._();

  static final trainings = ShowcaseConfig(
    title: AppStrings.trainingsTitle,
    icon: Icons.work_history_rounded,
    store: ShowcaseStores.trainings,
    addLabel: AppStrings.addTraining,
    editLabel: AppStrings.editTraining,
    nameLabel: AppStrings.trainingName,
    imageLabel: AppStrings.trainingImage,
    emptyText: AppStrings.emptyTrainings,
    withGithub: false,
  );

  static final projects = ShowcaseConfig(
    title: AppStrings.mobProjectsTitle,
    icon: Icons.rocket_launch_rounded,
    store: ShowcaseStores.projects,
    addLabel: AppStrings.addProject,
    editLabel: AppStrings.editProject,
    nameLabel: AppStrings.projectName,
    imageLabel: AppStrings.projectImage,
    emptyText: AppStrings.emptyMobProjects,
    withGithub: true,
  );
}