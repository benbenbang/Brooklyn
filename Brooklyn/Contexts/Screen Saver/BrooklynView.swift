//
//  BrooklynView.swift
//  Brooklyn
//
//  Created by Pedro Carrasco on 30/10/2018.
//  Copyright © 2018 Pedro Carrasco. All rights reserved.
//

import AVKit
import Foundation
import ScreenSaver

// MARK: - BrooklynView

final class BrooklynView: ScreenSaverView {
    // MARK: Local Typealias

    typealias Static = BrooklynView

    // MARK: Constant

    private enum Constant {
        static let backgroundColor = NSColor(red: 0.00, green: 0.01, blue: 0.00, alpha: 1.0)
        static let willStopNotification = Notification.Name("com.apple.screensaver.willstop")
        /// Give WallpaperAgent time to finish tearing down before the host exits,
        /// otherwise macOS 26+ may relaunch the saver right away.
        static let exitDelay: TimeInterval = 2.0
        /// The System Settings thumbnail is about 296 x 184 points.
        static let minimumFullScreenSize = NSSize(width: 400, height: 300)
    }

    // MARK: Outlets

    private let videoLayer = AVPlayerLayer()

    // MARK: Properties

    private let manager = BrooklynManager(mode: .screensaver)
    private lazy var preferences = PreferencesWindowController(windowNibName: PreferencesWindowController.identifier)
    private var willStopObserver: NSObjectProtocol?
    private var isPlaying = false
    private static var isExitScheduled = false

    // MARK: Initialization

    required init?(coder decoder: NSCoder) {
        super.init(coder: decoder)
        configure()
    }

    override init?(frame: NSRect, isPreview: Bool) {
        super.init(frame: frame, isPreview: isPreview)
        configure()
    }

    deinit {
        if let willStopObserver {
            DistributedNotificationCenter.default().removeObserver(willStopObserver)
        }
    }
}

// MARK: - Lifecycle

extension BrooklynView {
    override func startAnimation() {
        guard !isPlaying else { return }
        isPlaying = true
        super.startAnimation()
        videoLayer.player = manager.player
        manager.player.play()
    }

    override func stopAnimation() {
        guard isPlaying else { return }
        isPlaying = false
        manager.player.pause()
        super.stopAnimation()
    }
}

// MARK: - Configuration

private extension BrooklynView {
    func configure() {
        defineLayer()
        setupLayer()
        observeWillStop()
    }

    func defineLayer() {
        wantsLayer = true
        defineVideoLayer()
        layer = videoLayer
    }

    func setupLayer() {
        videoLayer.player = manager.player
    }
}

// MARK: - Define Layers

private extension BrooklynView {
    func defineVideoLayer() {
        videoLayer.frame = bounds
        videoLayer.autoresizingMask = [.layerWidthSizable, .layerHeightSizable]
        videoLayer.needsDisplayOnBoundsChange = true
        videoLayer.contentsGravity = .resizeAspect
        videoLayer.backgroundColor = Constant.backgroundColor.cgColor
    }
}

// MARK: - Sonoma+ Termination

private extension BrooklynView {
    /// Since macOS 14, legacyScreenSaver.appex neither calls `stopAnimation()` nor
    /// releases its views when the screen saver ends. The process lingers, keeps
    /// playing video in the background and keeps stale preferences. Quitting the
    /// host on `willstop` is the community workaround (Apple feedback FB19204084).
    func observeWillStop() {
        willStopObserver = DistributedNotificationCenter.default().addObserver(
            forName: Constant.willStopNotification,
            object: nil,
            queue: .main,
        ) { [weak self] _ in
            self?.handleWillStop()
        }
    }

    func handleWillStop() {
        manager.player.pause()
        isPlaying = false

        guard isHostedByScreenSaverExtension, isFullScreen, !Static.isExitScheduled else { return }
        Static.isExitScheduled = true
        DispatchQueue.main.asyncAfter(deadline: .now() + Constant.exitDelay) {
            exit(0)
        }
    }

    /// True inside legacyScreenSaver.appex, false in the Canvas test app.
    var isHostedByScreenSaverExtension: Bool {
        Bundle.main.bundleURL.pathExtension == "appex"
    }

    /// `isPreview` is unreliable under legacyScreenSaver, so the size tells the
    /// System Settings thumbnail apart from a real display.
    var isFullScreen: Bool {
        bounds.width > Constant.minimumFullScreenSize.width
            && bounds.height > Constant.minimumFullScreenSize.height
    }
}

// MARK: - Preferences

extension BrooklynView {
    override var hasConfigureSheet: Bool {
        true
    }

    override var configureSheet: NSWindow? {
        preferences.window
    }
}
