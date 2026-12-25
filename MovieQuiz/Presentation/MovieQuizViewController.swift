
import UIKit

    final class MovieQuizViewController: UIViewController,MovieQuizViewControllerProtocol {
        @IBOutlet private var imageView: UIImageView!
        @IBOutlet private var textLabel: UILabel!
        @IBOutlet private var counterLabel: UILabel!
        @IBOutlet private var activityIndicator: UIActivityIndicatorView!
        @IBOutlet private var yesButton: UIButton!
        @IBOutlet private var noButton: UIButton!

        private var presenter: MovieQuizPresenter!
        private lazy var alertPresenter = AlertPresenter(viewController: self)

        // MARK: - Lifecycle

        override func viewDidLoad() {
            super.viewDidLoad()
            imageView.layer.cornerRadius = 20
            
            imageView.isAccessibilityElement = true
            imageView.accessibilityIdentifier = "Poster"
            textLabel.accessibilityIdentifier = "Question"
            counterLabel.accessibilityIdentifier = "Index"
            yesButton.accessibilityIdentifier = "Yes"
            noButton.accessibilityIdentifier = "No"
            
            showLoadingIndicator()
            presenter = MovieQuizPresenter(viewController: self)
        }

        // MARK: - Actions

        @IBAction private func yesButtonClicked(_ sender: UIButton) {
            presenter.yesButtonClicked()
        }
        
        @IBAction private func noButtonClicked(_ sender: UIButton) {
            presenter.noButtonClicked()
        }

        // MARK: - Private functions

        func show(quiz step: QuizStepViewModel) {
            imageView.layer.borderColor = UIColor.clear.cgColor
            imageView.image = UIImage(data: step.image) ?? UIImage()
            textLabel.text = step.text
            counterLabel.text = step.counter
        }

        func show(quiz result: QuizResultsViewModel) {
            let alertModel = AlertModel(
                title: result.title,
                message: result.text,
                buttonText: result.buttonText,
                completion: { [weak self] in
                    self?.presenter.restartGame()
                }
            )
            alertPresenter.show(alertModel: alertModel)
            
        }
        func highlightImageBorder(isCorrectAnswer: Bool) {
            imageView.layer.masksToBounds = true
            imageView.layer.borderWidth = 8
            imageView.layer.borderColor = isCorrectAnswer ? UIColor.ypGreenIOS.cgColor : UIColor.ypRedIOS.cgColor
        }

        func showLoadingIndicator() {
            activityIndicator.isHidden = false
            activityIndicator.startAnimating()
        }

        func hideLoadingIndicator() {
            activityIndicator.isHidden = true
        }

        func showNetworkError(message: String) {
            let alertModel = AlertModel(title: "Ошибка",
                                        message: message,
                                        buttonText: "Попробовать ещё раз",
                                        completion: { [weak self] in
                self?.presenter.retryLoading()
            }
            )
            alertPresenter.show(alertModel: alertModel)
        }
    }


