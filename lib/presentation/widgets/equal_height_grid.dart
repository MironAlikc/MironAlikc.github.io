import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Сітка, де всі картки в одному ряду мають однакову висоту.
///
/// Розкладка у два проходи: спершу кожна картка міряється за своїм вмістом,
/// потім усі картки ряду розтягуються до висоти найвищої.
/// (IntrinsicHeight тут не підходить: він рахує висоту тексту неточно
/// й дає «overflowed by N pixels».)
///
/// Усередині картки замість Spacer використовуйте
/// `Column(mainAxisAlignment: MainAxisAlignment.spaceBetween)`:
/// на першому проході висота не обмежена, і Spacer там не працює.
class EqualHeightGrid extends MultiChildRenderObjectWidget {
  const EqualHeightGrid({
    super.key,
    required super.children,
    required this.columnsFor,
    this.gap = 24,
  });

  /// Кількість колонок для доступної ширини.
  final int Function(double width) columnsFor;
  final double gap;

  @override
  RenderEqualHeightGrid createRenderObject(BuildContext context) =>
      RenderEqualHeightGrid(columnsFor: columnsFor, gap: gap);

  @override
  void updateRenderObject(BuildContext context, RenderEqualHeightGrid renderObject) {
    renderObject
      ..columnsFor = columnsFor
      ..gap = gap;
  }
}

class _GridParentData extends ContainerBoxParentData<RenderBox> {}

class RenderEqualHeightGrid extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _GridParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _GridParentData> {
  RenderEqualHeightGrid({required int Function(double) columnsFor, required double gap})
      : _columnsFor = columnsFor,
        _gap = gap;

  int Function(double) _columnsFor;
  set columnsFor(int Function(double) value) {
    if (identical(value, _columnsFor)) return;
    _columnsFor = value;
    markNeedsLayout();
  }

  double _gap;
  set gap(double value) {
    if (value == _gap) return;
    _gap = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _GridParentData) child.parentData = _GridParentData();
  }

  @override
  void performLayout() {
    final width = constraints.maxWidth;
    final children = getChildrenAsList();
    if (children.isEmpty) {
      size = constraints.constrain(Size(width, 0));
      return;
    }

    final columns = _columnsFor(width).clamp(1, children.length);
    final cellWidth = (width - _gap * (columns - 1)) / columns;

    var y = 0.0;
    for (var start = 0; start < children.length; start += columns) {
      final row = children.sublist(start, math.min(start + columns, children.length));

      // 1-й прохід: природна висота кожної картки.
      var rowHeight = 0.0;
      for (final child in row) {
        child.layout(BoxConstraints.tightFor(width: cellWidth), parentUsesSize: true);
        rowHeight = math.max(rowHeight, child.size.height);
      }

      // 2-й прохід: усі картки ряду — однакової висоти.
      for (var i = 0; i < row.length; i++) {
        final child = row[i];
        child.layout(BoxConstraints.tightFor(width: cellWidth, height: rowHeight));
        (child.parentData! as _GridParentData).offset = Offset(i * (cellWidth + _gap), y);
      }

      y += rowHeight;
      if (start + columns < children.length) y += _gap;
    }

    size = constraints.constrain(Size(width, y));
  }

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
