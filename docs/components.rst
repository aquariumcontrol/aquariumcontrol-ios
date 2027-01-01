==================
iOS App Components
==================

Software module (``sw_mod`` / ``MOD__``) and SwiftUI feature-folder component
inventory (``comp`` / ``COMP__``) for ``aquariumcontrol-ios``. All networking,
authentication, persistence, and domain validation are delegated across
:need:`INT__kmp_shared_bridge` to ``SharedAquariumControl.framework``
(:need:`COMP__android__shared_kmp`).

.. sw_mod:: AquariumControl iOS Application
   :id: MOD__ios
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: YES
   :consists_of: COMP__ios__app_shell, COMP__ios__library_bridge, COMP__ios__server_profile, COMP__ios__overview, COMP__ios__timedata, COMP__ios__balling, COMP__ios__feed, COMP__ios__heating, COMP__ios__ventilation, COMP__ios__refill, COMP__ios__schedule, COMP__ios__info
   :uses: INT__kmp_shared_bridge
   :version: 1

   Native SwiftUI iOS client built with Xcode and Swift Observation
   (``@Observable``), delegating all REST API transport, credential storage,
   and domain validation to ``SharedAquariumControl.framework`` via
   :need:`INT__kmp_shared_bridge`.

.. comp:: iOS Application Shell & Topic Navigation
   :id: COMP__ios__app_shell
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Application entry point (``AquariumControlApp``), split-view navigation shell
   (``MainView``) caching ``@Observable`` feature data providers, and sidebar
   topic navigation (``Topic/``).

.. comp:: iOS KMP Bridge, History Paging & Reusable UI Library
   :id: COMP__ios__library_bridge
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: YES
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Shared Swift library (``Library/``) hosting the ``DependencyInjection``
   singleton wrapping ``IosComponentFactoryKt.createIosComponent()``,
   ``FlowCollector<T>`` bridging Kotlin ``StateFlow`` streams onto
   ``@MainActor``, generic KMP-backed ``PagedHistoryGetData`` /
   ``PagedHistoryView``, and reusable SwiftUI controls (section headers,
   range sliders, numeric input fields, and date formatters).

.. comp:: iOS Server Profile Management UI
   :id: COMP__ios__server_profile
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: YES
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Multi-controller profile listing, selection, creation, editing, deletion,
   and default-profile assignment (``ServerProfile/``), backed by KMP
   ``ServerProfileRepository`` and ``SessionManager``.

.. comp:: iOS Live Overview Dashboard UI
   :id: COMP__ios__overview
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Sidebar live overview card (``Overview/``) presenting a two-row, six-tile
   dashboard with SF Symbols for water temperature, pH, conductivity, water
   level, heating state, and ventilation state—including status-colored tile
   borders, Light/Dark mode support, an update timestamp, and pull-to-refresh
   / double-tap refresh.

.. comp:: iOS 24-Hour Time-Series Telemetry UI
   :id: COMP__ios__timedata
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Historical 24-hour sensor and actuator charts built with Apple Swift Charts
   (``TimeDataSeries/``) covering water/ambient temperature, pH, humidity,
   main tank level, actuators, and conductivity.

.. comp:: iOS Balling Mineral Dosing UI
   :id: COMP__ios__balling
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Balling dosing overview, per-pump dosing volume editor, and KMP-paged
   dosing event history (``Balling/``).

.. comp:: iOS Automated Feeding & Schedule UI
   :id: COMP__ios__feed
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Feed profile browser, profile creation, 10-phase timeline editor with Swift
   Charts visualization, immediate remote profile execution, feed schedule
   creation/removal, and KMP-paged feed history (``Feed/``).

.. comp:: iOS Heating Configuration & Statistics UI
   :id: COMP__ios__heating
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Heating temperature range controls with KMP sanity-check feedback and daily
   heating energy/runtime statistics charts (``Heating/``).

.. comp:: iOS Surface Ventilation Configuration UI
   :id: COMP__ios__ventilation
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Surface ventilation switch-on and switch-off temperature range configuration
   with KMP sanity-check validation feedback (``Ventilation/``).

.. comp:: iOS Fresh Water Refill Monitoring & Control UI
   :id: COMP__ios__refill
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Live refill controller state banner, remote ``start``/``stop``/``reset``
   command controls with status alerts, and KMP-paged refill history
   (``Refill/``).

.. comp:: iOS Actuator Schedule Configuration UI
   :id: COMP__ios__schedule
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :uses: INT__kmp_shared_bridge
   :version: 1

   Daily actuator active-window configuration UI for Balling, refill,
   ventilation, and heating (``Schedule/``).

.. comp:: iOS Application Information View
   :id: COMP__ios__info
   :repo: aquariumcontrol-ios
   :language: swift
   :status: valid
   :safety: none
   :security: NO
   :belongs_to: FEAT__remote_ui
   :version: 1

   Application metadata view (``InfoView.swift``) showing marketing version,
   build number, legal disclaimer, and demonstration video link.
