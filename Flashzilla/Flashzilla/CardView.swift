//
//  CardView.swift
//  Flashzilla
//
//  Created by Kelsey Steven on 12/10/26.
//

import SwiftUI


struct CardView: View {
    @Environment(\.accessibilityDifferentiateWithoutColor) var accessibilityDifferentiateWithoutColor
    @Environment(\.accessibilityVoiceOverEnabled) var accessibilityVoiceOverEnabled

    let card: Card
    var removal: (() -> Void)? = nil
    var reAdd: (() -> Void)? = nil

    
    @State private var isShowingAnswer = false
    @State private var dragEndedEarly = false
    @State private var offset = CGSize.zero
    
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(accessibilityDifferentiateWithoutColor
                    ? .white
                    : .white.opacity(1 - Double(abs(offset.width / 50)))
                )
                .background(
                    accessibilityDifferentiateWithoutColor
                    ? nil
                    : RoundedRectangle(cornerRadius: 25)
                        .fill(offset.width > 0 && !dragEndedEarly
                              ? .green
                              : .red)
                )
                .shadow(radius: 10)

            VStack {
                if accessibilityVoiceOverEnabled {
                        Text(isShowingAnswer ? card.answer : card.prompt)
                            .font(.largeTitle)
                            .foregroundStyle(.black)
                    } else {
                        Text(card.prompt)
                            .font(.largeTitle)
                            .foregroundStyle(.black)

                        if isShowingAnswer {
                            Text(card.answer)
                                .font(.title)
                                .foregroundStyle(.secondary)
                        }
                    }
            }
            .padding(20)
            .multilineTextAlignment(.center)
        }
        .frame(width: 450, height: 250)
        .rotationEffect(.degrees(offset.width / 5.0))
        .offset(x: offset.width * 5)
        .opacity(2 - Double(abs(offset.width / 50)))
        .accessibilityAddTraits(.isButton)
        .gesture(
            DragGesture()
                .onChanged { gesture in
                    offset = gesture.translation
                    dragEndedEarly = false
                }
                .onEnded { _ in
                    if abs(offset.width) > 100 {
                        if offset.width > 0 {
                            removal?()
                        } else {
                            reAdd?()
                        }
                        dragEndedEarly = false
                    } else {
                        offset = .zero
                        dragEndedEarly = true
                    }
                }
        )
        .onTapGesture {
            isShowingAnswer.toggle()
        }
        .animation(.bouncy, value: offset)
    }
}

#Preview {
    CardView(card: Card(prompt: "Who played the 13th Doctor in Doctor Who?",
                        answer: "Jodie Whittaker"))
}
