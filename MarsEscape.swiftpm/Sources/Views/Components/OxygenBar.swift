import SwiftUI

struct OxygenBar: View {
    @Environment(GameState.self) private var game
    
    private var barColor: Color {
        if game.oxygenFraction > 0.5 { return .cyan }
        if game.oxygenFraction > 0.25 { return .yellow }
        return .red
    }
    
    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    Image(systemName: "lungs.fill")
                        .font(.system(size: 10))
                        .foregroundStyle(barColor)
                    
                    Text("O₂")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.6))
                    
                    Spacer()
                    
                    Text("\(Int(game.oxygen))%")
                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                        .foregroundStyle(barColor)
                        .contentTransition(.numericText())
                }
                
                // Progress bar
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(.white.opacity(0.1))
                        
                        RoundedRectangle(cornerRadius: 3)
                            .fill(barColor)
                            .frame(width: max(0, geo.size.width * game.oxygenFraction))
                            .shadow(color: barColor.opacity(0.5), radius: 4)
                    }
                }
                .frame(height: 6)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Oxygen level")
        .accessibilityValue("\(Int(game.oxygen)) percent")
        .accessibilityAddTraits(.updatesFrequently)
    }
}
