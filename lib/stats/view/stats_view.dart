import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/l10n/l10n.dart';
import 'package:flutter_todos/stats/stats.dart';

class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.statsAppBarTitle)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<StatsBloc, StatsState>(
              builder: (context, state) {
                switch (state.status) {
                  case StatsStatus.initial:
                    return const SizedBox();
                  case StatsStatus.loading:
                    return const CircularProgressIndicator();
                  case StatsStatus.success:
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            l10n.statsCompletedTodosText,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Text(
                            '${state.completedTodos}',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            l10n.statsActiveTodosText,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Text(
                            '${state.activeTodos}',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                      ],
                    );
                  case StatsStatus.failure:
                    return const SizedBox();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
