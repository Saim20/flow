import 'dart:math' as math;

import 'package:draw_graph/draw_graph.dart';
import 'package:draw_graph/models/feature.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:upturn_linker/src/models/sales.dart';

class VisualizationView extends StatefulWidget {
  const VisualizationView({super.key});

  static const String routeName = '/visualization';

  @override
  State<VisualizationView> createState() => _VisualizationViewState();
}

class _VisualizationViewState extends State<VisualizationView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: Supabase.instance.client.rest
            .from('sales')
            .select()
            .lte('id', '6')
            .count(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          List<SalesEntry> entries = [];
          double maxTotalSales = 0;
          double maxGrossSales = 0;
          for (var map in snapshot.data!.data) {
            entries.add(SalesEntry.fromMap(map));
            maxTotalSales = math.max(
                maxTotalSales, SalesEntry.fromMap(map).totalSales.toDouble());
            maxGrossSales = math.max(
                maxGrossSales, SalesEntry.fromMap(map).grossSales.toDouble());
          }
          List<Feature> features = [
            Feature(
              data: entries.map((e) {
                return e.totalSales / maxTotalSales;
              }).toList(),
              color: Colors.blue,
              title: 'Total Sales',
            ),
            Feature(
              data: entries.map((e) {
                return e.grossSales.toDouble() / maxGrossSales;
              }).toList(),
              color: Colors.red,
              title: 'Gross Sales ',
            ),
          ];
          return LineGraph(
            features: features,
            size: const Size(900, 400),
            labelX: const ['1', '2', '3', '4', '5', '6'],
            labelY: [
              '0',
              '${(maxTotalSales * 1 / 5).ceil()}',
              '${(maxTotalSales * 2 / 5).ceil()}',
              '${(maxTotalSales * 3 / 5).ceil()}',
              '${(maxTotalSales * 4 / 5).ceil()}',
              '${(maxTotalSales * 5 / 5).ceil()}'
            ],
            showDescription: true,
            graphColor: Colors.white,
            graphOpacity: 0.2,
            // verticalFeatureDirection: true,
            descriptionHeight: 130,
          );
        },
      ),
    );
  }
}
