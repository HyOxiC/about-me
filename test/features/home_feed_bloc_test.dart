import 'package:about_me/core/experiments/analytics_sink.dart';
import 'package:about_me/core/experiments/experiment_service.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/features/home_feed/application/home_feed_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomeFeedBloc', () {
    blocTest<HomeFeedBloc, HomeFeedState>(
      'moves drops before editorial when dropsFirst is forced',
      build: () {
        final experiments =
            ExperimentService()..overrideVariant(HomeFeedExperiment.dropsFirst);
        return HomeFeedBloc(
          feedRepository: const FixtureFeedRepository(),
          experimentService: experiments,
          analytics: DebugConsoleAnalyticsSink(),
        );
      },
      act: (bloc) => bloc.add(const HomeFeedRequested()),
      verify: (bloc) {
        expect(bloc.state.variant, HomeFeedExperiment.dropsFirst);
        expect(bloc.state.sections.first, isA<DropRowSection>());
      },
    );

    blocTest<HomeFeedBloc, HomeFeedState>(
      'records section impressions once',
      build:
          () => HomeFeedBloc(
            feedRepository: const FixtureFeedRepository(),
            experimentService: ExperimentService(),
            analytics: DebugConsoleAnalyticsSink(),
          ),
      act: (bloc) {
        bloc
          ..add(const HomeFeedSectionImpressed('hero'))
          ..add(const HomeFeedSectionImpressed('hero'));
      },
      verify: (bloc) {
        expect(bloc.state.impressedSectionIds, {'hero'});
      },
    );

    blocTest<HomeFeedBloc, HomeFeedState>(
      'switches to scanning mode on fast scroll',
      build:
          () => HomeFeedBloc(
            feedRepository: const FixtureFeedRepository(),
            experimentService: ExperimentService(),
            analytics: DebugConsoleAnalyticsSink(),
          ),
      act: (bloc) {
        final now = DateTime(2026, 5, 10);
        bloc
          ..add(HomeFeedScrolled(0, now))
          ..add(
            HomeFeedScrolled(240, now.add(const Duration(milliseconds: 50))),
          );
      },
      verify: (bloc) => expect(bloc.state.mode, BrowsingMode.scanning),
    );
  });
}
