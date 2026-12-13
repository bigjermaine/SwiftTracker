//
//  Extension.swift
//  SwiftTracker
//

import Foundation
import SwiftUI
import Combine

struct TextFieldChrome: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(.tint.opacity(0.45), lineWidth: 1.5)
            )
    }
}

extension View {
    func textFieldChrome() -> some View {
        modifier(TextFieldChrome())
    }

    func hideKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
}

extension String {
    func currencyFormatting() -> String {
        guard var value = Double(self) else { return self }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = .current
        formatter.maximumFractionDigits = 2
        formatter.minimumFractionDigits = 2

        if value >= 1_000_000 {
            value /= 1_000_000
            return (formatter.string(from: NSNumber(value: value)) ?? self) + " (M)"
        }
        return formatter.string(from: NSNumber(value: value)) ?? self
    }

    func toDouble() -> Double? {
        let formatter = NumberFormatter()
        formatter.locale = .current
        return formatter.number(from: self)?.doubleValue
            ?? Double(replacingOccurrences(of: ",", with: "."))
    }
}

extension Double {
    var currencyText: String {
        String(self).currencyFormatting()
    }
}

extension Publishers {
    static var keyboardHeight: AnyPublisher<CGFloat, Never> {
        let willShow = NotificationCenter.default
            .publisher(for: UIApplication.keyboardWillShowNotification)
            .map { notification -> CGFloat in
                (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect)?.height ?? 0
            }
        let willHide = NotificationCenter.default
            .publisher(for: UIApplication.keyboardWillHideNotification)
            .map { _ in CGFloat(0) }
        return MergeMany(willShow, willHide).eraseToAnyPublisher()
    }
}
