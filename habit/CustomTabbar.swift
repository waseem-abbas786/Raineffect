import SwiftUI

enum AppTab: String, CaseIterable, Identifiable {
    case home, search, add, notifications, profile
    var id: String { rawValue }

    var title: String {
        switch self {
        case .home: return "Home"
        case .search: return "Search"
        case .add: return "Add"
        case .notifications: return "Alerts"
        case .profile: return "Profile"
        }
    }

    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .search: return "magnifyingglass"
        case .add: return "plus"
        case .notifications: return "bell.fill"
        case .profile: return "person.fill"
        }
    }
    var color: Color {
        switch self {
        case .home: return .blue.opacity(0.6)
        case .search: return .blue.opacity(0.6)
        case .add: return .blue.opacity(0.6)
        case .notifications: return .blue.opacity(0.6)
        case .profile: return .green.opacity(0.6)
        }
    }
}

struct CustomTabRoot: View {
    @State private var selected: AppTab = .home

    var body: some View {
        ZStack(alignment: .bottom) {

            // screens
            Group {
                switch selected {
                case .home: Screen(title: "Home")
                case .search: Screen(title: "Search")
                case .add: Screen(title: "Add")
                case .notifications: Screen(title: "Alerts")
                case .profile: Screen(title: "Profile")
                }
            }
            .frame(maxWidth: .infinity)
            CustomTabBar(selected: $selected)
                .frame(height: 4)
                .padding(.horizontal, 5)
                .padding(.bottom, 0)
        }
        .ignoresSafeArea(.keyboard)
    }
}


struct CustomTabBar: View {
    @Binding var selected: AppTab
    @Namespace private var tabNS

    var body: some View {
        HStack(spacing: 10) {
            ForEach(AppTab.allCases) { tab in
                tabItem(tab)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .overlay(Capsule().stroke(.white.opacity(0.12), lineWidth: 1))
        .shadow(radius: 12, y: 6)
    }

    private func tabItem(_ tab: AppTab) -> some View {
        let isSelected = (selected == tab)

        return Button {
            withAnimation(.spring(response: 0.38, dampingFraction: 0.85)) {
                selected = tab
            }
        } label: {
            ZStack {
                if isSelected {
                    Capsule()
                        .fill(tab.color)
                        .matchedGeometryEffect(id: "TAB_PILL", in: tabNS)
                }

                HStack(spacing: 8) {
                    // Icon
                    Image(systemName: tab.icon)
                        .font(.system(size: tab == .add ? 18 : 17, weight: .semibold))
                        .symbolRenderingMode(.hierarchical)
                        .foregroundStyle(.white)

                    // Label only when selected
//                    if isSelected {
//                        Text(tab.title)
//                            .font(.system(size: 13, weight: .semibold))
//                            .foregroundStyle(.white)
//                            .transition(.opacity.combined(with: .move(edge: .trailing)))
//                            // Optional: match the label geometry too
//                            .matchedGeometryEffect(id: "TAB_LABEL", in: tabNS)
//                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
            }
            .frame(maxWidth: .infinity)
            .offset(y: isSelected ? -3 : 0)
            .contentShape(Rectangle())
            .opacity(isSelected ? 1 : 0.78)
        }
        .buttonStyle(.plain)
    }
}

// Demo screen
struct Screen: View {
    let title: String
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text(title)
                .font(.system(size: 40, weight: .bold))
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    CustomTabRoot()
}
