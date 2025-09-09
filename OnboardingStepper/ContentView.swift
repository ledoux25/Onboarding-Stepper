//
//  ContentView.swift
//  OnboardingStepper
//
//  Created by Sanguo Joseph Ledoux on 9/8/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showBack = false
    @State private var showFinish = false
    @State private var steppeCount = 0
    var body: some View {
        VStack(alignment: .center) {
            Spacer()
            Text("Animated Stepper")
                .font(.title)
            Spacer()
            ZStack {
                Color.green
                    .frame(
                        width: 26 * Double(steppeCount + 1),
                        height: 26,
                        alignment: .leading
                    )
                    .clipShape(.rect(cornerRadius: 25))
                    .offset(x: -25 + Double(steppeCount * 13))

                HStack(spacing: 15) {

                    ForEach(0..<3, id: \.self) { id in
                        Circle()
                            .frame(width: 10, height: 10)
                            .foregroundStyle(
                                steppeCount >= id ? .white : .gray.opacity(0.4)
                            )
                    }
                }

            }.padding(.bottom, 10)
            HStack {
                if showBack {
                    Button("Back") {

                        withAnimation(
                            .bouncy(duration: 0.32, extraBounce: 0.09)
                        ) {
                            steppeCount -= 1
                            if showFinish {
                                showFinish = false
                                return
                            }

                            showBack = false
                        }

                    }
                    .foregroundStyle(.black)
                    .fontWeight(.medium)
                    .padding(.vertical, 20)
                    .frame(maxWidth: 100)
                    .background(.gray.opacity(0.1))
                    .clipShape(.rect(cornerRadius: 25))
                    .transition(
                        .asymmetric(
                            insertion: .slide,
                            removal: .offset(x: -120)
                        )
                    )
                }
                Button {
                    withAnimation(.bouncy(duration: 0.32, extraBounce: 0.15)) {
                        steppeCount += 1
                        if showBack {
                            showFinish = true
                        }

                        showBack = true

                    }

                } label: {
                    HStack {
                        if showFinish {
                            Image(systemName: "checkmark.circle.fill")
                                .transition(
                                    .asymmetric(
                                        insertion: .scale,
                                        removal: .scale
                                    )
                                )
                        }
                        Text(showFinish ? "Finish" : "Continue")
                            .fontWeight(.medium)
                            .transition(.slide)
                    }
                }
                .foregroundStyle(.white)
                .padding(.vertical, 20)
                .frame(maxWidth: .infinity)
                .background(.blue)
                .clipShape(.rect(cornerRadius: 25))
                .animation(
                    .bouncy(duration: 0.32, extraBounce: 0.15),
                    value: showBack
                )
            }

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
