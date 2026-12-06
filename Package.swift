// swift-tools-version: 5.9
import PackageDescription
import AppleProductTypes

let package = Package(
    name: "ToneGenTest",
    platforms: [
        .iOS("16.0")
    ],
    products: [
        .iOSApplication(
            name: "ToneGenTest",
            targets: ["AppModule"],
            bundleIdentifier: "com.theawesomelima.ToneGenTest",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .asset("AppIcon"),
            accentColor: .presetColor(.blue),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ],
            capabilities: [
                .microphone(purposeString: "Used for audio pitch and tone analysis.")
            ]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/AudioKit/AudioKit.git", "5.7.2"..<"6.0.0"),
        .package(url: "https://github.com/AudioKit/SoundpipeAudioKit.git", "5.7.4"..<"6.0.0"),
        .package(url: "https://github.com/alladinian/Tuna.git", "0.9.1"..<"1.0.0")
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            dependencies: [
                .product(name: "AudioKit", package: "AudioKit"),
                .product(name: "SoundpipeAudioKit", package: "SoundpipeAudioKit"),
                .product(name: "Tuna", package: "Tuna")
            ],
            path: "ToneGenTest",
            exclude: ["Info.plist"],
            resources: [
                .process("Assets.xcassets")
            ]
        )
    ]
)
