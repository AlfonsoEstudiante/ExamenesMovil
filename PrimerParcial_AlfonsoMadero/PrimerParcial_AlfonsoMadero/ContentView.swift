//
//  ContentView.swift
//  PrimerParcial_AlfonsoMadero
//
//  Created by win603 on 15/09/25.
//

import SwiftUI

struct ContentView: View {
    @State private var animacion: Bool = true
    
    var body: some View {
        VStack {
            Text("Tarjeta de Crédito")
                .font(.title)
            
            ScrollView(.vertical, showsIndicators: false){
                Tarjeta(titulo: "NU", imagen: "nu", wifi: "wifi", numero: "2234 5678 9012", nombre: "Teresa Lisette Rico Soto", boton: "lock")
                    .frame(width: 300)
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .offset(y: -15)
                
                Tarjeta(titulo: "Mercado Pago", imagen: "mercadopago", wifi: "wifi", numero: "1234 5678 9012", nombre: "Andrea Sosa Salazar", boton: "lock")
                    .frame(width: 300)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .offset(y: -35)
                
                Tarjeta(titulo: "Banamex", imagen: "banamex", wifi: "wifi", numero: "7823 2345 2343", nombre: "Carla Sosa Salazar", boton: "lock")
                    .frame(width: 300)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .offset(y: -55)
                
                Tarjeta(titulo: "Stori", imagen: "stori", wifi: "wifi", numero: "1235 6343 6342", nombre: "Marco Sosa Salazar", boton: "lock")
                    .frame(width: 300)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .offset(y: -75)
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Hey Banco").fontWeight(.heavy).padding(.vertical, 5).foregroundColor(.white)
                        Image("heybanco")
                            .resizable()
                            .scaledToFill()
                            .frame(height: 5)
                        
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        
                        Image("wifi")
                            .resizable()
                            .scaledToFill()
                            .frame(height: 5)
                    }
                    
                    Text("1231 5433 1234").padding(.vertical, 5).foregroundColor(.white)
                    
                    Text("Alfonso Madero Benitez").padding(.vertical, 5).foregroundColor(.white)
                    
                    HStack {
                        Button(action: {
                        }) {
                            Image(systemName: "lock").foregroundColor(.white)
                            Text("Bloquear").foregroundColor(.white)
                            
                            Spacer()
                            
                            VStack{
                                Circle()
                                    .fill(Color.blue).frame(width: 20, height: 20)
                                    .overlay(Circle()
                                        .fill(Color.green).frame(width: 20, height: 20).offset(x: -15))
                                Text("Mastercard").foregroundColor(.white)
                            }
                        }
                            
                    }
                        
                }.frame(width: 300)
                    .padding()
                    .background(Color.black)
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .offset(y: -95)
            }
        }
        .padding()
    }
}

struct Tarjeta: View {
    let titulo: String
    let imagen: String
    let wifi: String
    let numero: String
    let nombre: String
    let boton: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(titulo).fontWeight(.heavy).padding(.vertical, 5).foregroundColor(.white)
                Image(imagen)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 5)
                
                Spacer()
                Spacer()
                Spacer()
                Spacer()
                Spacer()
                Spacer()
                Spacer()
                
                Image(wifi)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 5)
            }
            
            Text(numero).padding(.vertical, 5).foregroundColor(.white)
            
            Text(nombre).padding(.vertical, 5).foregroundColor(.white)
            
            HStack {
                Button(action: {
                }) {
                    Image(systemName: boton).foregroundColor(.white)
                    Text("Bloquear").foregroundColor(.white)
                    
                    Spacer()
                    
                    Circle()
                        .fill(Color.black).frame(height: 50)
                        .overlay(Text("VISA").foregroundColor(.white))
                }
                    
            }
                
        }
    }
}

#Preview {
    ContentView()
}
