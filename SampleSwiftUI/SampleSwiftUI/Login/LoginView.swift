//
//  LoginView.swift
//  SampleSwiftUI
//
//  Created by Arjun Nagda on 24/09/25.
//


import SwiftUI

struct LoginView: View {
    @StateObject private var loginVM : LoginViewModel = LoginViewModel()
    @EnvironmentObject private var appData : AppData
    @FocusState private var focusedField: Field?

       enum Field {
           case email, password
       }
    var body: some View {
        NavigationStack{
            VStack(spacing:20){
                Text("Login")
                    .font(.title)
                TextField("Enter email", text: $loginVM.strEmail)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8).focused($focusedField, equals: .email)
                SecureField("Enter password", text: $loginVM.strPassword)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    .focused($focusedField, equals: .password)
                Button(action: {
                    focusedField = nil
                    loginVM.validateInputs()
                    if loginVM.showAlert == false {
                        loginVM.checkUser { res in
                            if res {
                                self.appData.currentRoot = .home
                            }
                        }
                    }
                }) {
                    Text("Login")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                NavigationLink(destination: SignUpView()){
                    Text("SignUp")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .background(Color.green)
                        .cornerRadius(8)
                }
               
                
            } .padding()
                .alert(isPresented: $loginVM.showAlert) {
                    Alert(title: Text("Validation"),message: Text("\(loginVM.strMessage)"), dismissButton: .default(Text("Ok"), ))
                }
        }
    }

  
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
