//
//  BrooklynView.swift
//  Brooklyn
//
//  Created by Pedro Carrasco on 30/10/2018.
//  Copyright © 2018 Pedro Carrasco. All rights reserved.
//

import AVKit
import Foundation
import os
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
    private static let log = Logger(subsystem: "oedrommcarrasco.brooklyn", category: "view")

    // MARK: Initialization

    required init?(coder decoder: NSCoder) {
        super.init(coder: decoder)
        Static.log.info("init(coder:) frame=\(NSStringFromRect(self.frame), privacy: .public)")
        configure()
    }

    override init?(frame: NSRect, isPreview: Bool) {
        super.init(frame: frame, isPreview: isPreview)
        Static.log.info("init frame=\(NSStringFromRect(frame), privacy: .public) isPreview=\(isPreview, privacy: .public)")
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

    /// The video is a sublayer of the view's own backing layer, not the backing layer
    /// itself. macOS 26+ creates the view at one size and resizes it later (System
    /// Settings thumbnail, lock screen); a replaced backing layer kept its init-time
    /// geometry there and the video ended up off-centre.
    func defineLayer() {
        wantsLayer = true
        layer?.backgroundColor = Constant.backgroundColor.cgColor
        defineVideoLayer()
        layer?.addSublayer(videoLayer)
    }

    func setupLayer() {
        videoLayer.player = manager.player
    }
}

// MARK: - Define Layers

private extension BrooklynView {
    func defineVideoLayer() {
        videoLayer.frame = bounds
        videoLayer.videoGravity = .resizeAspect
        videoLayer.backgroundColor = Constant.backgroundColor.cgColor
    }

    /// Keeps the video layer exactly on the view, without the implicit animation.
    func fitVideoLayer() {
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        videoLayer.frame = bounds
        CATransaction.commit()
    }
}

// MARK: - Layout

extension BrooklynView {
    override func setFrameSize(_ newSize: NSSize) {
        super.setFrameSize(newSize)
        fitVideoLayer()
    }

    override func layout() {
        super.layout()
        fitVideoLayer()
    }

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        fitVideoLayer()
        Static.log.info("moved to window bounds=\(NSStringFromRect(self.bounds), privacy: .public) window=\(self.window.map { NSStringFromRect($0.frame) } ?? "nil", privacy: .public)")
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
        Static.log.info("willstop bounds=\(NSStringFromRect(self.bounds), privacy: .public) fullScreen=\(self.isFullScreen, privacy: .public)")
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
        Static.log.info("hasConfigureSheet")
        return true
    }

    override var configureSheet: NSWindow? {
        let window = preferences.window
        Static.log.info("configureSheet window=\(window.map { NSStringFromRect($0.frame) } ?? "nil", privacy: .public)")
        return window
    }
}
