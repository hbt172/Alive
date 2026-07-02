import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../viewmodels/home_viewmodel.dart';
import '../../widgets/home_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().loadStreams();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Consumer<HomeViewModel>(
          builder: (context, viewModel, _) {
            if(viewModel.selectedNavIndex == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HomeHeader(),
                  HomeTabBar(
                    tabs: viewModel.tabs,
                    selectedIndex: viewModel.selectedTabIndex,
                    onTabSelected: viewModel.selectTab,
                  ),
                  RegionFilterBar(
                    regions: viewModel.regions,
                    selectedIndex: viewModel.selectedRegionIndex,
                    onRegionSelected: viewModel.selectRegion,
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: _buildStreamGrid(viewModel),
                  ),
                ],
              );
            }
            if(viewModel.selectedNavIndex == 1) {
              return Center(child: Text("Party Screen"));
            }

            if(viewModel.selectedNavIndex == 2) {
              return Center(child: Text("Go Live Screen"));
            }

            if(viewModel.selectedNavIndex == 3) {
              return Center(child: Text("Chats Screen"));
            }
            if(viewModel.selectedNavIndex == 4) {
              return Center(child: Text("Profile Screen"));
            }



            return Container();

          },
        ),
      ),
      bottomNavigationBar: Consumer<HomeViewModel>(
        builder: (context, viewModel, _) {
          return AliveBottomNavBar(
            selectedIndex: viewModel.selectedNavIndex,
            onItemSelected: viewModel.selectNavItem,
          );
        },
      ),
    );
  }

  Widget _buildStreamGrid(HomeViewModel viewModel) {
    if (viewModel.status == HomeStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.lightGreen),
      );
    }

    if (viewModel.status == HomeStatus.error) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(viewModel.errorMessage ?? 'Something went wrong'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: viewModel.loadStreams,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (viewModel.streams.isEmpty) {
      return const Center(child: Text('No streams available'));
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: viewModel.streams.length,
      itemBuilder: (context, index) {
        return StreamCard(stream: viewModel.streams[index]);
      },
    );
  }
}
