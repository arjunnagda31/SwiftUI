//
//  Untitled.swift
//  SampleSwiftUI
//
//  Created by Arjun Nagda on 24/09/25.
//

import SwiftUI
import FirebaseFirestore
 
class SignUpViewModel : ObservableObject {
    @Published  var strName :String = ""
    @Published  var strEmail :String = ""
    @Published var strPassword  :String = ""
    @Published var showAlert  :Bool = false
    @Published var strMessage : String = ""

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
//               strMessage = "Signup successful!"
               showAlert = false
           }
    }
    private func isValidEmail(_ email: String) -> Bool {
           let emailFormat = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
           let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailFormat)
           return emailPredicate.evaluate(with: email)
       }
    
    func addUser(completion : @escaping (Bool) -> Void) {
           let db = Firestore.firestore()
        
        db.collection("Users").whereField("email", isEqualTo: self.strEmail).getDocuments { snap, err in
            if snap?.documents.count ?? 0 > 0{
                self.strMessage = "Email alreday exist!"
                self.showAlert = true
                completion(false)
            }else{
                let userData: [String: Any] = [
                    "name": self.strName,
                   "email": self.strEmail,
                   "password": self.strPassword
               ]

               db.collection("Users").addDocument(data: userData) { error in
                   if let error = error {
                       print("Error adding user: \(error.localizedDescription)")
                       completion(false)

                   } else {
                       print("User added successfully")
//                       self.strMessage = "SignUp successfully!"
//                       self.showAlert = true
                       completion(true)

                   }
               }
            }
        }
           
       }
}
