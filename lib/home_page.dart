import 'package:flutter/material.dart';
import 'package:basket_score/main_view_model.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _buildTeam(
    BuildContext context,
    AppLocalizations texts,
    MainViewModel viewModel,
    int team,
    String teamLabel,
  ) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            teamLabel,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => viewModel.addPoints(team, 1),
            child: Text(texts.freeThrow),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => viewModel.addPoints(team, 2),
            child: Text(texts.twoPoints),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => viewModel.addPoints(team, 3),
            child: Text(texts.threePoints),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final viewModel = Provider.of<MainViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(texts.appTitle),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              '${viewModel.scoreTeam1}  x  ${viewModel.scoreTeam2}',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 40),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildTeam(context, texts, viewModel, 1, texts.team1),
                _buildTeam(context, texts, viewModel, 2, texts.team2),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: viewModel.canUndo ? viewModel.undoLastShot : null,
              child: Text(texts.undoLastShot),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: viewModel.resetScore,
              child: Text(texts.resetScore),
            ),
          ],
        ),
      ),
    );
  }
}
