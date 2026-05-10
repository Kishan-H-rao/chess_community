import 'package:flutter/material.dart';

import 'members_page.dart';
import 'pending_requests_page.dart';

class CommunityManagementPage extends StatefulWidget {
  final String communityId;

  const CommunityManagementPage({
    Key? key,
    required this.communityId,
  }) : super(key: key);

  @override
  State<CommunityManagementPage> createState() => _CommunityManagementPageState();
}

class _CommunityManagementPageState extends State<CommunityManagementPage>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Management'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(
              icon: Icon(Icons.hourglass_empty),
              text: 'Pending',
            ),
            Tab(
              icon: Icon(Icons.people),
              text: 'Members',
            ),
            Tab(
              icon: Icon(Icons.block),
              text: 'Rejected',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Pending Requests Tab
          PendingRequestsPage(communityId: widget.communityId),

          // Members Tab
          MembersPage(
            communityId: widget.communityId,
            isAdmin: true,
          ),

          // Rejected Members Tab
          RejectedMembersTab(communityId: widget.communityId),
        ],
      ),
    );
  }
}

class RejectedMembersTab extends StatefulWidget {
  final String communityId;

  const RejectedMembersTab({
    Key? key,
    required this.communityId,
  }) : super(key: key);

  @override
  State<RejectedMembersTab> createState() => _RejectedMembersTabState();
}

class _RejectedMembersTabState extends State<RejectedMembersTab> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.block, size: 48, color: Colors.grey),
          const SizedBox(height: 16),
          const Text('No rejected members'),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {});
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Refresh'),
          ),
        ],
      ),
    );
  }
}
