import SwiftUI

struct GeometeryReader: View {
    let icons = [
          "flame.fill",
          "heart.fill",
          "bolt.fill",
          "star.fill",
          "leaf.fill",
          "moon.fill",
          "cloud.fill",
          "sun.max.fill",
          "drop.fill"
      ]
    func getPercentage (geo: GeometryProxy) -> Double {
        let maxdis = UIScreen.main.bounds.width / 2
        let currentX = geo.frame(in: .global).midX
        return Double(1 - (currentX / maxdis))
    }

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 15) {
                ForEach(icons.indices, id: \.self) { index in
                    GeometryReader { geo in
                        RoundedRectangle(cornerRadius: 10)
                            .fill(
                                LinearGradient(colors: [Color.black, Color.blue], startPoint: .bottomTrailing, endPoint: .bottomLeading)
                            )
                            .overlay {
                                Image(systemName: icons[index])
                                    .font(.system(size: 60))
                                    .foregroundStyle(.white)
                            }
                            .overlay(alignment: .topTrailing) {
                                Image(systemName: "checkmark.seal.fill")
                                    .font(.system(size: 22))
                                    .foregroundStyle(.green)
                                    .padding(10)
                            }
                            .overlay(alignment: .bottomLeading) {
                                Image(systemName: "heart.fill")
                                    .font(.system(size: 20))
                                    .foregroundStyle(.red)
                                    .padding(10)
                            }
                            .overlay(alignment: .bottomLeading) {
                                Image(systemName: "heart.fill")
                                    .font(.system(size: 20))
                                    .foregroundStyle(.red)
                                    .padding(10)
                            }

                            .rotation3DEffect(
                                Angle(degrees: getPercentage(geo: geo) * 10),
                                axis: (x: 0, y: 1, z: 0)
                            )
                    }
                    .frame(width: 300, height: 250)
                }
            }
        }
    }
}

#Preview {
    GeometeryReader()
}
