import SwiftUI

struct FeatureDetailView: View {
    let feature: FeatureItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                header

                if feature.id == "overview" {
                    Button {
                    } label: {
                        Label("Red Button", systemImage: "circle.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .tint(.red)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Next steps")
                        .font(.headline)

                    ForEach(feature.bullets, id: \.self) { bullet in
                        Label(bullet, systemImage: "checkmark.circle.fill")
                            .labelStyle(.titleAndIcon)
                            .foregroundStyle(.primary)
                    }
                }
                .padding()
                .background(.background)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .shadow(color: .black.opacity(0.08), radius: 16, y: 8)
            }
            .padding()
            .frame(maxWidth: 720, alignment: .leading)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(feature.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: feature.symbol)
                .font(.system(size: 42, weight: .semibold))
                .foregroundStyle(tintColor)
                .frame(width: 72, height: 72)
                .background(tintColor.opacity(0.14))
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            Text(feature.title)
                .font(.largeTitle.bold())

            Text(feature.subtitle)
                .font(.title3)
                .foregroundStyle(.secondary)
        }
    }

    private var tintColor: Color {
        switch feature.tint {
        case "indigo":
            return .indigo
        case "orange":
            return .orange
        default:
            return .teal
        }
    }
}

#Preview {
    NavigationStack {
        FeatureDetailView(feature: FeatureItem.samples[0])
    }
}
