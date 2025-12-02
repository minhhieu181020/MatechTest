//
//  UserListViewController.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//

import UIKit
import RxSwift
import RxCocoa

final class UserListViewController: UIViewController {

    private let tableView = UITableView()
    private let viewModel = UserListViewModel()
    private let disposeBag = DisposeBag()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Test 2"
        setupTableView()
        bindTableView()
    }

    private func setupTableView() {
        tableView.register(UserCell.self, forCellReuseIdentifier: "UserCell")
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 120
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func bindTableView() {
        viewModel.users.bind(to: tableView.rx.items(cellIdentifier: "UserCell", cellType: UserCell.self)) { [weak self] row, user, cell in
            cell.configure(with: user)
            cell.changeStatusBtn.rx.tap.bind {
                self?.viewModel.toggleStatus(for: user.id)
            }.disposed(by: cell.disposeBag)
        }.disposed(by: disposeBag)
    }
}
