==========================
iOS SwiftUI Architecture
==========================

Component-level architecture view (``comp_arc``) describing how the native
SwiftUI presentation layer integrates with ``SharedAquariumControl.framework``
across :need:`INT__kmp_shared_bridge`.

.. comp_arc:: iOS SwiftUI & KMP Bridge Architecture
   :id: COMP_ARC__ios__swiftui_kmp_bridge_architecture
   :view_type: static
   :status: valid
   :belongs_to: MOD__ios
   :uses: INT__kmp_shared_bridge
   :fulfils: SW_REQ__ios__app_navigation_shell, SW_REQ__ios__kmp_di_and_flow_bridge, SW_REQ__ios__ui_server_profile_management, SW_REQ__ios__ui_overview_dashboard, SW_REQ__ios__ui_balling_manager, SW_REQ__ios__ui_feed_manager, SW_REQ__ios__ui_refill_manager
   :version: 1

   ``aquariumcontrol-ios`` follows a protocol-driven SwiftUI architecture in
   which all networking, authentication, local profile storage, and domain
   validation reside inside the shared Kotlin Multiplatform framework
   (:need:`COMP__android__shared_kmp`), leaving Swift purely responsible for
   reactive presentation and user interaction:

   .. uml:: diagrams/ios_kmp_architecture.puml
      :align: center

   * **App Shell & Caching** (``AquariumControlApp``, ``MainView``) — hosts a
     ``NavigationSplitView`` with sidebar live overview + ``TopicMenuView`` and
     caches ``@Observable`` feature providers in ``@State`` to prevent
     re-instantiation during SwiftUI re-renders.
   * **Protocol-Driven Testability** — every feature view is generic over a
     ``*DataProvider`` protocol (e.g. ``OverviewDataProvider``,
     ``HistoryDataProvider``), allowing production KMP providers to be swapped
     for deterministic ``*MockData`` implementations in ``PreviewSnapshots``
     and ``XCTest`` snapshot suites.
   * **KMP Bridge Layer** (``DependencyInjection.shared``,
     ``FlowCollector<T>``, ``PagedHistoryGetData<Event>``) — creates the KMP
     ``IosComponent`` graph via ``IosComponentFactoryKt.createIosComponent()``,
     bridges Kotlin ``StateFlow`` emissions to ``@MainActor`` Swift properties,
     and queries date-paged Balling, feed, and refill logs through KMP
     ``HistoryRepository`` (zero direct ``URLSession`` HTTP calls remain in
     Swift).
