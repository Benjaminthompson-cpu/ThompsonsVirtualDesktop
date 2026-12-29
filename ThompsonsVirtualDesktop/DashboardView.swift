import SwiftUI

struct DashboardView: View {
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
                            Text("2 virtual machines planned").font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "ellipsis")
                            .foregroundStyle(.secondary)
                    }
                    machineCard(name: "Windows 11", detail: "Microsoft Windows", icon: "pc", tint: .blue, status: "Not configured")
                    machineCard(name: "Ubuntu Linux", detail: "Linux desktop", icon: "terminal", tint: .orange, status: "Not configured")
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Getting started", systemImage: "info.circle")
                            .font(.headline)
                        Text("This is the first interface preview. Virtual machine support is not connected yet, so these cards do not start Windows or Linux.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 18))
                }
                .padding()
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private func machineCard(name: String, detail: String, icon: String, tint: Color, status: String) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(tint)
                    .frame(width: 48, height: 48)
                    .background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
                Spacer()
                Text(status)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(.quaternary, in: Capsule())
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(name).font(.title3.bold())
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
            Button(action: {}) {
                Text("Coming soon")
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.bordered)
            .disabled(true)
        }
        .padding()
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20))
    }
}
