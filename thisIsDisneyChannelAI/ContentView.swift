//
//  ContentView.swift
//  thisIsDisneyChannelAI
//
//  Created by Letícia Rodrigues on 14/08/26.
//

import SwiftUI
import Vision
internal import AVFAudio


struct ContentView: View {
    let backgroundColor = Color.white
    
    @State private var cameraManager = CameraManager()
    
    var body: some View {
        ZStack{
            backgroundColor
            GeometryReader { geometry in
                ZStack {
                    if let frame = cameraManager.currentFrame {
                        ZStack{
                            Image(
                                decorative: frame,
                                scale: 1,
                                orientation: .upMirrored
                            )
                            .resizable()
                            .scaledToFill()
                            .frame(
                                width: geometry.size.width,
                                height: geometry.size.height
                            )
                            .clipped()
                            
//                            if cameraManager.handAnalyzer.detectedPose == "aberto" {
//                                ZStack{
//                                    Rectangle()
//                                        .fill(.black)
//                                        .blendMode(.colorDodge)
//                                    Rectangle()
//                                        .fill(.red)
//                                        .blendMode(.multiply)
//                                }
//                                .opacity(Double(cameraManager.handAnalyzer.handDist)/10.0)
//                                .ignoresSafeArea(.all)
//                                .onAppear(perform: {
//                                    audioPlayer?.play()
//                                    audioPlayer?.numberOfLoops = 100
//                                })
//                                .onDisappear{
//                                    audioPlayer?.pause()
//                                }
//                            }
                        }
                        .ignoresSafeArea(.all)
                        
                    } else {
                        Color.black
                        ProgressView("Ligando câmera...")
                            .tint(.white)
                            .foregroundColor(.white)
                    }
                }
            }
            .ignoresSafeArea()
        }.padding()
    }
}
