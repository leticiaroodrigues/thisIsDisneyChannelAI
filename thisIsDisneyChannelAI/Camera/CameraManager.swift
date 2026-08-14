    //
    //  CameraManager.swift
    //  pixeledKissesAI
    //
    //  Created by Letícia Rodrigues on 14/08/26.
    //

import AVFoundation
import Observation
import CoreImage

import Vision
import CoreML

@Observable
class CameraManager: NSObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    
    let session = AVCaptureSession()
    
    var currentFrame: CGImage?
    
//    var handAnalyzer = HandAnalyzer()
    
    let handPoseRequest = VNDetectHumanHandPoseRequest()
    
    private let context = CIContext()
    
    override init() {
        super.init()
        setupCamera()
    }
    
    private func setupCamera() {
        
        guard let device = AVCaptureDevice.default(
            .builtInWideAngleCamera,
            for: .video,
            position: .front
        ) else {
            print("Nenhuma câmera encontrada!")
            return
        }
        
        do {
            
            let captureDeviceInput = try AVCaptureDeviceInput(
                device: device
            )
            
            if session.canAddInput(captureDeviceInput) {
                session.addInput(captureDeviceInput)
            }
            
            let videoOutput = AVCaptureVideoDataOutput()
            
            videoOutput.videoSettings = [
                kCVPixelBufferPixelFormatTypeKey as String:
                    kCVPixelFormatType_32BGRA
            ]
            
            let queue = DispatchQueue(
                label: "com.handPose.camera.queue"
            )
            
            videoOutput.setSampleBufferDelegate(
                self,
                queue: queue
            )
            
            if session.canAddOutput(videoOutput) {
                session.addOutput(videoOutput)
            }
            
            Task.detached {
                await self.session.startRunning()
            }
            
        } catch {
            print(
                "Erro ao iniciar a sessão de captura: \(error)"
            )
        }
    }
    
    func captureOutput(
        _ output: AVCaptureOutput,
        didOutput sampleBuffer: CMSampleBuffer,
        from connection: AVCaptureConnection
    ) {
        
        guard let pixelBuffer =
                CMSampleBufferGetImageBuffer(sampleBuffer)
        else {
            return
        }
        
            // IMAGEM NORMAL
        let ciImage = CIImage(
            cvPixelBuffer: pixelBuffer
        )
        
        guard let cgImage = context.createCGImage(
            ciImage,
            from: ciImage.extent
        ) else {
            return
        }
        
            // PRIMEIRO: analisa a mão
//        handAnalyzer.processFrame(pixelBuffer)
        
//        let handPosition = handAnalyzer.handDist
        
            // DEPOIS: decide qual imagem mostrar
        DispatchQueue.main.async {
                self.currentFrame = cgImage
            }
    }
}
