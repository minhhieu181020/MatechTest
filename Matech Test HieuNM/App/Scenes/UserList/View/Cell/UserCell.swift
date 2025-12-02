//
//  UserCell.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//


import UIKit
import RxSwift

final class UserCell: UITableViewCell {
    
    let nameLabel = UILabel()
    let ageLabel = UILabel()
    let genderLabel = UILabel()
    let descriptionLabel = UILabel()
    let changeStatusBtn = UIButton(type: .system)
    var disposeBag = DisposeBag()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        disposeBag = DisposeBag()
    }

    func configure(with user: User) {
        nameLabel.text = user.name
        ageLabel.text = "Age: \(user.age)"
        genderLabel.text = " --- Gender: \(user.gender)"
        descriptionLabel.text = user.introduce
        let color: UIColor = user.isActive ? .systemBlue : .systemGray
        changeStatusBtn.setTitle("Change Status", for: .normal)
        changeStatusBtn.backgroundColor = color
    }

    private func setupUI() {
        nameLabel.font = .boldSystemFont(ofSize: 16)
        descriptionLabel.numberOfLines = 0
        changeStatusBtn.setTitleColor(.white, for: .normal)
        changeStatusBtn.layer.cornerRadius = 8
        changeStatusBtn.clipsToBounds = true
        let stackHor = UIStackView(arrangedSubviews: [ageLabel, genderLabel])
        let stack = UIStackView(arrangedSubviews: [nameLabel, stackHor, descriptionLabel, changeStatusBtn])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
}
