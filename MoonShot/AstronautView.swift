//
//  AstronautView.swift
//  MoonShot
//
//  Created by Mohsin khan on 24/08/2025.
//

import SwiftUI

struct AstronautView: View {
    let astronaut: Astronaut
    var body: some View {
        ScrollView{
            VStack{
                Image(astronaut.id)
                    .resizable()
                    .scaledToFit()
                    .clipShape(.capsule)
                Text(astronaut.description)
                    .padding(10)
            }
        }
        .background(.darkBackground)
        .navigationTitle(astronaut.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let astronauts : [String : Astronaut] = Bundle.main.decode("astronauts.json")
  return  AstronautView(astronaut: astronauts["armstrong"]!)
        .preferredColorScheme(.dark)
}
