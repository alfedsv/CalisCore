//
//  SceneCache.swift
//  CalisCore
//
//  Created by  Alexander Fedoseev on 11.12.2026.
//

import Foundation
import RealityKit

final class SceneCache {

    static let shared = SceneCache()

    private var cache: [String: Entity] = [:]
    private let lock = NSLock()
    private var isLoading = false
    private var pendingCompletions: [() -> Void] = []

    private init() {}

    // MARK: - Preload (бандл)

    func preload(names: Set<String>, completion: (() -> Void)? = nil) {
        lock.lock()

        let missing = names.filter { cache[$0] == nil }
        if missing.isEmpty {
            lock.unlock()
            DispatchQueue.main.async { completion?() }
            return
        }

        if let completion = completion {
            pendingCompletions.append(completion)
        }

        if isLoading {
            lock.unlock()
            return
        }

        isLoading = true
        lock.unlock()

        Task.detached(priority: .userInitiated) { [weak self] in
            guard let self = self else { return }

            var loaded: [String: Entity] = [:]
            for name in missing {
                if let entity = await self.loadEntity(named: name) {
                    loaded[name] = entity
                } else {
                    print("❌ Не удалось загрузить сцену \(name) из бандла.")
                }
            }

            self.store(loaded)
        }
    }

    private func loadEntity(named name: String) async -> Entity? {
        // 1. Check if the iOS version is 18.0 or newer
        if #available(iOS 18.0, *) {
            do {
                // Use the modern async initializer
                return try await Entity(named: name, in: .main)
            } catch {
                print("⚠️ Entity(named: \"\(name)\"): \(error)")
                return nil
            }
        } else {
            // 2. Fallback for older iOS versions
            // Older APIs like Entity.load are available for previous versions.
            // Note: Entity.load is a synchronous, throwing initializer.
            do {
                return try Entity.load(named: name, in: .main)
            } catch {
                print("⚠️ Entity.load(named: \"\(name)\"): \(error)")
                return nil
            }
        }
    }

    // MARK: - Access

    func scene(named name: String) -> Entity? {
        lock.lock()
        defer { lock.unlock() }
        return cache[name]
    }

    private func store(_ loaded: [String: Entity]) {
        lock.lock()
        for (key, value) in loaded {
            cache[key] = value
        }
        isLoading = false
        let callbacks = pendingCompletions
        pendingCompletions.removeAll()
        lock.unlock()

        DispatchQueue.main.async {
            callbacks.forEach { $0() }
        }
    }
}
