import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:tm_2025_weather/core/models/config.dart';

part 'config_state.dart';

@singleton
class ConfigCubit extends Cubit<ConfigState> {
  ConfigCubit() : super(ConfigLoaded(config: Config()));

  randomizeColor() {
    const colors = [
      Colors.amber,
      Colors.black,
      Colors.blue,
      Colors.brown,
      Colors.cyan,
      Colors.deepOrange,
      Colors.deepPurple,
      Colors.green,
      Colors.indigo,
      Colors.pink,
      Colors.purple,
      Colors.deepPurple,
      Colors.red,
    ];

    int index = Random().nextInt(colors.length);
    updateColor(color: colors[index]);
  }

  updateColor({required Color color}) {
    emit(ConfigLoaded(config: Config(primaryColor: color)));
  }

  refreshConfig() {}
}
