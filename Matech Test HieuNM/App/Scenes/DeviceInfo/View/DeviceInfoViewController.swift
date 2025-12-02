//
//  DeviceInfoViewController.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//

import UIKit
import RxSwift
import RxCocoa

final class DeviceInfoViewController: UIViewController {

    private let runBtn = UIButton(type: .system)
    private let stopBtn = UIButton(type: .system)
    private let logTextView = UITextView()

    private let viewModel = DeviceInfoViewModel()
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
    }

    private func setupUI() {
        view.backgroundColor = .white
        title = "Test 1"
        runBtn.setTitle("Run", for: .normal)
        stopBtn.setTitle("Stop", for: .normal)
        logTextView.isEditable = false
        logTextView.font = .systemFont(ofSize: 14)

        let stack = UIStackView(arrangedSubviews: [runBtn, stopBtn, logTextView])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -16)
        ])
    }

    private func bindViewModel() {
        runBtn.rx.tap.bind { [weak self] in
            self?.viewModel.start()
        }.disposed(by: disposeBag)

        stopBtn.rx.tap.bind { [weak self] in
            self?.viewModel.stop()
        }.disposed(by: disposeBag)

        viewModel.entries
            .asObservable()
            .observe(on: MainScheduler.instance)
            .bind { [weak self] array in
                let text = array.map { "\($0.type): \($0.value)" }.joined(separator: "\n")
                self?.logTextView.text = text
            }.disposed(by: disposeBag)

        viewModel.logs
            .observe(on: MainScheduler.instance)
            .bind { [weak self] log in
                self?.logTextView.text += "\n\(log)"
            }.disposed(by: disposeBag)
    }
}
