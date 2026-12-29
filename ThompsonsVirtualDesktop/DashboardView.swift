import SwiftUI

struct DashboardView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    private let machines: [Machine] = [
        Machine(name: "Windows 11", detail: "Windows ARM / x64 emulation", icon: "pc", tint: .blue),
        Machine(name: "Ubuntu Linux", detail: "Linux desktop emulation", icon: "terminal", tint: .orange),
        Machine(name: "macOS", detail: "Compatibility to be investigated", icon: "apple.logo", tint: .primary)
    ]

    private var columns: [GridItem] {
        [GridItem(.flexible(), spacing: 14)]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("THOMPSONS")
                            .font(.caption.weight(.bold))
                            .tracking(2)
                            .foregroundStyle(.secondary)
                        Text("Virtual Desktop")
                            .font(.largeTitle.bold())
                        Text("Your computers, in one place.")
                            .foregroundStyle(.secondary)
                    }

                    HStack(spacing: 12) {
                        Image(systemName: "desktopcomputer")
                            .font(.title2)
                            .foregroundStyle(.blue)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("My machines").font(.headline)
                            Text("3 systems planned").font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "ellipsis")
                            .foregroundStyle(.secondary)
                    }

                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(machines) { machine in
                            machineCard(machine)
                        }
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Label("Development status", systemImage: "info.circle")
                            .font(.headline)
                        Text("These are planned virtual machines. The emulation engine is not connected yet, so none of these cards can boot an operating system at this stage.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text("The layout uses the available screen width, so it can adapt between compact and expanded displays.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 18))
                }
                .padding()
                .frame(maxWidth: horizontalSizeClass == .regular ? 760 : .infinity)
                .frame(maxWidth: .infinity)
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private func machineCard(_ machine: Machine) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: machine.icon)
                    .font(.title2)
                    .foregroundStyle(machine.tint)
                    .frame(width: 48, height: 48)
                    .background(machine.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
                Spacer()
                Text("Planned")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(.quaternary, in: Capsule())
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(machine.name).font(.title3.bold())
                Text(machine.detail).font(.subheadline).foregroundStyle(.secondary)
            }
            Button(action: {}) {
                Text("Engine not connected")
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.bordered)
            .disabled(true)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20))
    }
}

private struct Machine: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let icon: String
    let tint: Color
}
