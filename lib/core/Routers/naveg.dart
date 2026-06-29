import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void pushTo(BuildContext context, String page, {Object? extre}) {
  context.push(page, extra: extre);
}

void pushReplacement(BuildContext context, String page, {Object? extra}) {
  context.pushReplacement(page, extra: extra);
}

void pushBase(BuildContext context, String page) {
  context.go(page);
}

void pop(BuildContext context) {
  context.pop();
}
