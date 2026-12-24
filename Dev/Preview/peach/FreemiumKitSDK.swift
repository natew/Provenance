import Combine
import SwiftUI

// FreemiumKitSDK ships only as a closed iOS binary, so the browser preview has no
// purchases. The tier is whatever the app sets with overrideForDebug(purchasedTier:),
// as in its own simulator builds. No store, paywall or purchase status is shown.
public final class FreemiumKit: ObservableObject {
    public static let shared = FreemiumKit()

    @Published public private(set) var purchasedTier: Int?
    @Published public private(set) var purchasesLoaded = true
    public var hasPurchased: Bool { purchasedTier != nil }

    public func overrideForDebug(purchasedTier: Int?) {
        self.purchasedTier = purchasedTier
    }
}

public struct PaidFeatureView<UnlockedView: View, LockedView: View>: View {
    @ObservedObject private var kit = FreemiumKit.shared
    private let tier: Int
    private let isFree: (() -> Bool)?
    private let unlockedView: () -> UnlockedView
    private let lockedView: () -> LockedView

    public init(
        unlocksAtTier: Int = 1,
        showPaywallOnPressIfLocked: Bool = true,
        freeIf: (() -> Bool)? = nil,
        @ViewBuilder unlockedView: @escaping () -> UnlockedView,
        @ViewBuilder lockedView: @escaping () -> LockedView,
        onPaywallAppear: (() -> Void)? = nil,
        onPaywallDisappear: (() -> Void)? = nil
    ) {
        tier = unlocksAtTier
        isFree = freeIf
        self.unlockedView = unlockedView
        self.lockedView = lockedView
    }

    public var body: some View {
        if isFree?() == true || (kit.purchasedTier ?? 0) >= tier {
            unlockedView()
        } else {
            lockedView()
        }
    }
}

public struct PaidStatusView: View {
    public enum DecorativeIcon: String {
        case laurel, star, crown, trophy, rosette, shield, diamond, flame
        case key, bolt, checkmark, infinity, hexagon, seal, wind
    }

    public enum Style: Equatable {
        case plain
        case decorative(
            icon: DecorativeIcon,
            foregroundColor: Color = .white,
            backgroundColor: Color = .accentColor
        )
    }

    public init(
        style: Style,
        preselectedTier: Int = 1,
        onPaywallAppear: (() -> Void)? = nil,
        onPaywallDisappear: (() -> Void)? = nil
    ) {}

    public var body: some View { EmptyView() }
}

extension View {
    public func paywall(
        isPresented: Binding<Bool>,
        preselectedTier: Int = 1,
        nonDismissable: Bool = false,
        onAppear: (() -> Void)? = nil,
        onDisappear: (() -> Void)? = nil
    ) -> some View {
        self
    }
}
