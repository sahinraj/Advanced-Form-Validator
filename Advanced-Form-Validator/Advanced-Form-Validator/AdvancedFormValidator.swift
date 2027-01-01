import Foundation

struct AdvancedFormValidator {
    let validators: [Validator]

    var isValid: Bool {
        validators.allSatisfy { $0.isValid }
    }

    func validateAll() -> Bool {
        var valid = true
        for validator in validators {
            if !validator.validate() { valid = false }
        }
        return valid
    }
}
