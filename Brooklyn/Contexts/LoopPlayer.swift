//
//  LoopPlayer.swift
//  Brooklyn
//
//  Created by Pedro Carrasco on 23/02/2019.
//  Copyright © 2019 Pedro Carrasco. All rights reserved.
//

import AVFoundation

// MARK: - LoopPlayer

final class LoopPlayer: AVQueuePlayer {
    // MARK: Private Properties

    /// Items queued by this player. The end-of-item notification is global, so
    /// without this filter every LoopPlayer (System Settings preview, each display)
    /// would re-queue items for the others and the queues would grow forever.
    private let ownedItems = NSHashTable<AVPlayerItem>.weakObjects()

    // MARK: Lifecycle

    init(items: [Animation], numberOfLoops: Int, shouldRandomize: Bool) {
        let items = (shouldRandomize ? items.shuffled() : items)
            .reduce(into: [AVPlayerItem]()) {
                guard let item = AVPlayerItem(video: $1, extension: .mp4, for: LoopPlayer.self) else { return }
                $0.append(contentsOf: Array(copy: item, count: numberOfLoops))
            }
            .prepareForQueue()

        super.init(items: items)
        items.forEach { ownedItems.add($0) }
        observe()
    }

    override init() {
        super.init()
    }

    deinit {
        unobserve()
    }
}

// MARK: - Actions

extension LoopPlayer {
    func play(_ animation: Animation) {
        guard let item = AVPlayerItem(video: animation, extension: .mp4, for: LoopPlayer.self) else { return }
        actionAtItemEnd = .none
        removeAllItems()
        ownedItems.removeAllObjects()
        for item in [item].prepareForQueue() {
            ownedItems.add(item)
            insert(item, after: items().last)
        }
        actionAtItemEnd = .advance
    }
}

// MARK: - Observers

private extension LoopPlayer {
    func observe() {
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(playerItemDidFinish(_:)),
                                               name: AVPlayerItem.didPlayToEndTimeNotification,
                                               object: nil)
    }

    func unobserve() {
        NotificationCenter.default.removeObserver(self,
                                                  name: AVPlayerItem.didPlayToEndTimeNotification,
                                                  object: nil)
    }

    @objc
    func playerItemDidFinish(_ notification: Notification) {
        guard let finishedItem = notification.object as? AVPlayerItem,
              ownedItems.contains(finishedItem) else { return }
        ownedItems.remove(finishedItem)

        // Re-queue a copy of the item that just finished, so the queue keeps rotating
        // in the same order whether or not the player already advanced.
        guard let itemCopy = finishedItem.copy() as? AVPlayerItem else { return }
        ownedItems.add(itemCopy)
        insert(itemCopy, after: items().last)
    }
}

// MARK: - AVPlayerItems' Utils

private extension Array where Element: AVPlayerItem {
    func prepareForQueue() -> [AVPlayerItem] {
        if count == 1, let itemCopy = first?.copy() as? AVPlayerItem {
            return self + [itemCopy]
        }

        return self
    }

    init(copy item: Element, count: Int) {
        let elements = [Int](0 ... count).compactMap { _ in item.copy() as? Element }
        self.init(elements)
    }
}
