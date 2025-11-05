import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/home_provider.dart';
import '../widgets/track_list_item.dart';
import '../widgets/section_header.dart';
import '../../../../core/constants/app_constants.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendedTracks = ref.watch(recommendedTracksProvider);
    final topCharts = ref.watch(topChartsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.home),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Implement notifications
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(recommendedTracksProvider);
          ref.invalidate(topChartsProvider);
        },
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSizes.md),
            ),
            
            // Recommended Section
            SliverToBoxAdapter(
              child: SectionHeader(
                title: AppStrings.recommended,
                onViewAll: () {
                  // TODO: Navigate to full list
                },
              ),
            ),
            recommendedTracks.when(
              data: (tracks) {
                if (tracks.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(AppSizes.lg),
                        child: Text('No recommended tracks'),
                      ),
                    ),
                  );
                }
                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index >= tracks.length) return null;
                      return TrackListItem(track: tracks[index]);
                    },
                    childCount: tracks.length > 5 ? 5 : tracks.length,
                  ),
                );
              },
              loading: () => const SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSizes.lg),
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
              error: (error, stack) => SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.lg),
                    child: Column(
                      children: [
                        Text('Error: ${error.toString()}'),
                        const SizedBox(height: AppSizes.md),
                        ElevatedButton(
                          onPressed: () {
                            ref.invalidate(recommendedTracksProvider);
                          },
                          child: const Text(AppStrings.retry),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSizes.lg),
            ),

            // Top Charts Section
            SliverToBoxAdapter(
              child: SectionHeader(
                title: AppStrings.topCharts,
                onViewAll: () {
                  // TODO: Navigate to full list
                },
              ),
            ),
            topCharts.when(
              data: (tracks) {
                if (tracks.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(AppSizes.lg),
                        child: Text('No top charts'),
                      ),
                    ),
                  );
                }
                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index >= tracks.length) return null;
                      return TrackListItem(track: tracks[index]);
                    },
                    childCount: tracks.length > 10 ? 10 : tracks.length,
                  ),
                );
              },
              loading: () => const SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSizes.lg),
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
              error: (error, stack) => SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.lg),
                    child: Column(
                      children: [
                        Text('Error: ${error.toString()}'),
                        const SizedBox(height: AppSizes.md),
                        ElevatedButton(
                          onPressed: () {
                            ref.invalidate(topChartsProvider);
                          },
                          child: const Text(AppStrings.retry),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSizes.xxl),
            ),
          ],
        ),
      ),
    );
  }
}
