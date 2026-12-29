import SwiftUI

struct DashboardView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @AppStorage("emulationJITEnabled") private var jitEnabled = false

    private let machines: [Machine] = [
        Machine(name: "Windows 11", detail: "Windows ARM / x64 emulation", icon: "pc", tint: .blue),
        Machine(name: "Ubuntu Linux", detail: "Linux desktop emulation", icon: "terminal", tint: .orange),
        Machine(name: "Android", detail: "Android x86 / ARM emulation", icon: "apps.iphone", tint: .green),
        Machine(name: "SteamOS", detail: "Steam gaming-focused Linux — compatibility to be tested", icon: "gamecontroller", tint: .indigo),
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
                            Text("\(machines.count) systems planned").font(.caption).foregroundStyle(.secondary)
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

                    jitSettingsCard

                    VStack(alignment: .leading, spacing: 8) {
                        Label("Development status", systemImage: "info.circle")
                            .font(.headline)
                        Text("These are planned virtual machines. Android and Linux are promising emulation targets. SteamOS is experimental on iPhone because it expects PC-class graphics and hardware support. The emulation engine is not connected yet, so none of these cards can boot an operating system at this stage.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text("The JIT choice is saved on this device, but will not affect emulation until a compatible engine is integrated.")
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

    private var jitSettingsCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label("Emulation performance", systemImage: "speedometer")
                .font(.headline)

            Picker("JIT mode", selection: $jitEnabled) {
                Text("Without JIT").tag(false)
                Text("With JIT").tag(true)
            }
            .pickerStyle(.segmented)

            Label(
                jitEnabled ? "JIT requested — faster when permitted" : "JIT off — compatible slow mode",
                systemImage: jitEnabled ? "bolt.fill" : "tortoise"
            )
            .font(.subheadline.weight(.medium))
            .foregroundStyle(jitEnabled ? .orange : .secondary)

            Text("With JIT may require a separate, supported JIT-enabling method. Selecting it here does not grant iOS permission or activate JIT by itself.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 18))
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
