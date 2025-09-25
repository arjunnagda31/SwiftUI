
//
//  Untitled.swift
//  SampleSwiftUI
//
//  Created by Arjun Nagda on 24/09/25.
//

import SwiftUI
import FirebaseFirestore

class LoginViewModel : ObservableObject {

    @Published  var strEmail :String = ""
    @Published  var strPassword  :String = ""
    @Published  var showAlert  :Bool = false
    @Published  var isLoggedIn  :Bool = false
    @Published  var strMessage : String = ""
    
    
    func checkUser(completion: @escaping (Bool) -> Void) {
        let db = Firestore.firestore()
        
        db.collection("Users").whereField("email", isEqualTo: self.strEmail).whereField("password", isEqualTo: self.strPassword).getDocuments { snap, err in
            if snap?.documents.count ?? 0 > 0
            {
//                self.strMessage = "logged in"
//                self.showAlert = true
                self.isLoggedIn = true
                completion(true)
            }else  {
                self.strMessage = "Email or password incorrect!"
                self.showAlert = true
                self.isLoggedIn = false
                completion(false)
            }
        }
    }
    
    func validateInputs()  {
        if strEmail.isEmpty  {
            strMessage = "Email cannot be empty."
            showAlert = true
        }else if strPassword.isEmpty  {
            strMessage = "Password cannot be empty."
            showAlert = true
        } else if !isValidEmail(strEmail) {
            strMessage = "Please enter a valid email address."
            showAlert = true
        } else if strPassword.count < 6 {
            strMessage = "Password must be at least 6 characters long."
            showAlert = true
        } else {
            showAlert = false
        }
    }
    private func isValidEmail(_ email: String) -> Bool {
        let emailFormat = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailFormat)
        return emailPredicate.evaluate(with: email)
    }
}
