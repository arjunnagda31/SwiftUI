//
//  Untitled.swift
//  SampleSwiftUI
//
//  Created by Arjun Nagda on 24/09/25.
//
import SwiftUI

struct SignUpView : View {
    @StateObject private var signUpVM : SignUpViewModel = SignUpViewModel()
    @FocusState private var focusedField: Field?
    @EnvironmentObject private var appData : AppData

       enum Field {
           case email, password
       }
    var body: some View {
        NavigationStack{
            VStack(spacing:20){
                Text("SignUp")
                    .font(.title)
                TextField("Enter email", text: $signUpVM.strEmail)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8).focused($focusedField, equals: .email)
                SecureField("Enter password", text: $signUpVM.strPassword)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    .focused($focusedField, equals: .password)
                Button(action: {
                    focusedField = nil
                    signUpVM.validateInputs()
                    if signUpVM.showAlert == false {
                        signUpVM.addUser { res in
                            if res {
                              self.appData.currentRoot = .home
                            }
                        }
                    }
                }) {
                    Text("SignUp")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                
            } .padding()
                .alert(isPresented: $signUpVM.showAlert) {
                    Alert(title: Text("Validation"),message: Text("\(signUpVM.strMessage)"), dismissButton: .default(Text("Ok"), ))
                }
        }
    }

  
}
