import UIKit

// MARK: - Claude Theme Colors

extension UIColor {
    static let claudeBackground = UIColor(red: 0.97, green: 0.95, blue: 0.91, alpha: 1.0) // Warm beige
    static let claudeOrange = UIColor(red: 0.82, green: 0.45, blue: 0.29, alpha: 1.0) // Claude orange
    static let claudeText = UIColor(red: 0.13, green: 0.10, blue: 0.08, alpha: 1.0) // Dark brown
    static let claudeSecondaryText = UIColor(red: 0.45, green: 0.42, blue: 0.38, alpha: 1.0) // Muted brown
}

class ViewController: UIViewController {

    // MARK: - UI Components

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Charlotte's Web"
        label.font = UIFont.systemFont(ofSize: 36, weight: .semibold)
        label.textAlignment = .center
        label.textColor = .claudeText
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "A clean, modern iOS app with Claude's signature design aesthetic"
        label.font = UIFont.systemFont(ofSize: 17)
        label.textAlignment = .center
        label.textColor = .claudeSecondaryText
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let actionButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Get Started", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        button.backgroundColor = .claudeOrange
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
    }

    // MARK: - Setup

    private func setupUI() {
        title = "Charlotte's Web"
        view.backgroundColor = .claudeBackground

        // Configure navigation bar with Claude theme
        navigationController?.navigationBar.backgroundColor = .claudeBackground
        navigationController?.navigationBar.titleTextAttributes = [
            .foregroundColor: UIColor.claudeText
        ]

        view.addSubview(titleLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(actionButton)

        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -80),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),

            actionButton.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 40),
            actionButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            actionButton.widthAnchor.constraint(equalToConstant: 180),
            actionButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }

    private func setupActions() {
        actionButton.addTarget(self, action: #selector(handleActionButtonTap), for: .touchUpInside)
    }

    // MARK: - Actions

    @objc private func handleActionButtonTap() {
        let alert = UIAlertController(
            title: "Hello!",
            message: "You tapped the Get Started button. This is where you'd navigate to your main feature.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
