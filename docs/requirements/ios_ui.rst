======================================
iOS Presentation & Bridge Requirements
======================================

Capability-level software requirements (``sw_req``) allocated 1:1 across the
twelve SwiftUI and KMP-bridge components under :need:`MOD__ios`.

.. sw_req:: Provide Split-View Navigation Shell and Cached Providers
   :id: SW_REQ__ios__app_navigation_shell
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__app_shell
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``AquariumControlApp`` and ``MainView`` shall host a ``NavigationSplitView``
   combining the active controller header, live overview card, and
   ``TopicMenuView`` sidebar, caching ``@Observable`` feature providers in
   ``@State`` and gating action topics until a controller profile is selected.

.. sw_req:: Bridge KMP Repositories, Coroutine Flows, and Paged History
   :id: SW_REQ__ios__kmp_di_and_flow_bridge
   :reqtype: Interface
   :safety: none
   :security: YES
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__library_bridge
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Library/`` shall instantiate ``IosComponent`` through
   ``DependencyInjection.shared``, bridge Kotlin ``StateFlow`` updates onto
   ``@MainActor`` via ``FlowCollector<T>``, delegate date-paged history lookups
   in ``PagedHistoryGetData`` to KMP ``HistoryRepository`` methods without
   direct Swift HTTP calls, and provide reusable SwiftUI input and chart helper
   views.

.. sw_req:: Manage Multiple Controller Profiles and Default Selection
   :id: SW_REQ__ios__ui_server_profile_management
   :reqtype: Functional
   :safety: none
   :security: YES
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__server_profile
   :derived_from: SYS_REQ__api__authenticate_requests
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``ServerProfile/`` shall allow operators to list, select, create, edit,
   delete, and designate a default controller connection profile via KMP
   ``ServerProfileRepository`` and ``SessionManager``, providing distinct
   inline per-row selection (``Select``/``Active``) and icon-based edit
   controls and enforcing a maximum controller profile name length of
   12 characters.

.. sw_req:: Display Live Aquarium Overview Card with Refresh Support
   :id: SW_REQ__ios__ui_overview_dashboard
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__overview
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Overview/`` shall render live water temperature, pH, conductivity, water
   level, heating state, and ventilation state from ``OverviewGetData`` as a
   two-row, six-tile layout with symbols, Light and Dark mode styling,
   status-colored borders (red when heating is on, blue when ventilation is on,
   green when water level is high, and yellow when water level is low), an
   update timestamp, and pull-to-refresh support.

.. sw_req:: Visualize 24-Hour Sensor and Actuator Telemetry Charts
   :id: SW_REQ__ios__ui_timedata_charts
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__timedata
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``TimeDataSeries/`` shall observe ``TimeDataSeriesGetData`` and plot 24-hour
   temperature, pH, humidity, main tank level, actuator, and conductivity
   charts using Swift Charts with pull-to-refresh support.

.. sw_req:: Display, Edit, and Execute Balling Dosing Profiles and History
   :id: SW_REQ__ios__ui_balling_manager
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__balling
   :derived_from: SYS_REQ__api__expose_telemetry_and_config, SYS_REQ__mineral__execute_manual_dosing
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Balling/`` shall list configured Balling dosing pumps, allow editing
   per-pump dosing volumes and triggering immediate manual execution of the
   currently edited profile through ``BallingAdjustDosingView``, and present
   KMP-paged dosing event history through ``BallingHistoryView`` including each
   entry's ``aborted`` status rendered as ``no`` (``false``) or ``yes``
   (``true``).

.. sw_req:: Manage Feed Profiles, Phase Chart, Execution, Schedule, and History
   :id: SW_REQ__ios__ui_feed_manager
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__feed
   :derived_from: SYS_REQ__api__expose_telemetry_and_config, SYS_REQ__food__execute_remote_profile
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Feed/`` shall present a single unified feed profile list with inline
   ``Execute``, ``Schedule``, and icon-based edit actions, enable creating feed
   profiles with alphanumeric names of at most 12 characters and editing
   10-phase feed profiles with a Swift Charts preview, trigger immediate remote
   feed execution, add and remove feed schedule entries, and browse KMP-paged
   feeding history including each entry's ``aborted`` status rendered as ``no``
   (``false``) or ``yes`` (``true``).

.. sw_req:: Configure Heating Thresholds and Display Daily Heating Statistics
   :id: SW_REQ__ios__ui_heating_manager
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__heating
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Heating/`` shall configure heating switch-on and switch-off temperature
   thresholds with KMP sanity-check feedback (``HeatingControlView``) and plot
   daily heating statistics (``HeatingStatsView``).

.. sw_req:: Configure Surface Ventilation Thresholds with Validation Feedback
   :id: SW_REQ__ios__ui_ventilation_manager
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__ventilation
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Ventilation/`` shall configure surface ventilation switch-on and
   switch-off temperature thresholds through ``VentilationControlView`` and
   surface validation errors whenever KMP sanity checks fail.

.. sw_req:: Display Refill State, Remote Controls, and Refill History
   :id: SW_REQ__ios__ui_refill_manager
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__refill
   :derived_from: SYS_REQ__water__reset_errors_remotely, SYS_REQ__water__start_remotely, SYS_REQ__water__stop_remotely
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Refill/`` shall render the live refill controller state banner, dispatch
   remote ``start``, ``stop``, and ``reset`` commands with confirmation or
   error alerts, and present KMP-paged refill history including each entry's
   ``aborted`` status rendered as ``no`` (``false``) or ``yes`` (``true``).

.. sw_req:: Configure Daily Actuator Operation Schedules
   :id: SW_REQ__ios__ui_schedule_manager
   :reqtype: Functional
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__schedule
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``Schedule/`` shall display and edit daily operation time windows and active
   flags for Balling, refill, ventilation, and heating through ``ScheduleView``
   and ``ScheduleItemView``.

.. sw_req:: Display Application Version, Disclaimer, and Demo Link
   :id: SW_REQ__ios__ui_info_view
   :reqtype: Operational
   :safety: none
   :security: NO
   :status: valid
   :repo: aquariumcontrol-ios
   :satisfied_by: COMP__ios__info
   :derived_from: SYS_REQ__api__expose_telemetry_and_config
   :verification_method: unit_test
   :tags: needs_impl, needs_utest
   :version: 1

   ``InfoView`` shall display the application marketing version and build
   number, warranty disclaimer, and a link to the demonstration video.
