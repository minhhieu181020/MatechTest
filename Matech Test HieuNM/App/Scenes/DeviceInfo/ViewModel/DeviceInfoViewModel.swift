import RxSwift
import RxCocoa
import UIKit

final class DeviceInfoViewModel {

    let entries = BehaviorRelay<[DeviceInfoEntry]>(value: [])
    let logs = PublishRelay<String>()

    private let disposeBag = DisposeBag()
    private var isRunning = false
    private let scheduler = ConcurrentDispatchQueueScheduler(qos: .background)

    func start() {
        guard !isRunning else { return }
        isRunning = true
        logs.accept("Started polling...")

        // Lấy Storage mỗi 3s
        Observable<Int>.interval(.seconds(3), scheduler: scheduler)
            .takeWhile { [weak self] _ in self?.isRunning ?? false }
            .flatMap { _ in DeviceInfoService.fetchFreeStorage() }
            .observe(on: MainScheduler.asyncInstance)  // Đảm bảo sự kiện được xử lý trên Main Thread
            .subscribe(onNext: { [weak self] value in
                self?.appendEntry(type: "Storage", value: value)
            }).disposed(by: disposeBag)

        // Lấy Battery mỗi 6s
        Observable<Int>.interval(.seconds(6), scheduler: scheduler)
            .takeWhile { [weak self] _ in self?.isRunning ?? false }
            .flatMap { _ in DeviceInfoService.fetchBattery() }
            .observe(on: MainScheduler.asyncInstance)  // Đảm bảo sự kiện được xử lý trên Main Thread
            .subscribe(onNext: { [weak self] value in
                self?.appendEntry(type: "Battery", value: value)
            }).disposed(by: disposeBag)
    }

    func stop() {
        isRunning = false
        logs.accept("Stopped")
    }

    private func appendEntry(type: String, value: String) {
        var current = entries.value
        current.append(DeviceInfoEntry(type: type, value: value))
        if current.count <= 5 {
            entries.accept(current)
        }
        if current.count >= 5 {
            DeviceInfoService.uploadToServer(current)
                .subscribe(onSuccess: { [weak self] _ in
                    self?.logs.accept("Uploaded \(current.count) items to mock API. Resetting...")
                    self?.entries.accept([]) // reset mảng
                }, onFailure: { error in
                    // Nếu upload thất bại, hiển thị lỗi
                    self.logs.accept("Upload failed: \(error.localizedDescription)")
                    print("Upload failed: \(error.localizedDescription)")
                }).disposed(by: disposeBag)
        }
    }
}

