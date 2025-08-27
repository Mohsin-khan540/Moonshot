//
//  ContentView.swift
//  MoonShot
//
//  Created by Mohsin khan on 20/08/2025.
//

import SwiftUI



struct ContentView: View {
    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json")
    let missions: [Mission] = Bundle.main.decode("missions.json")
    
    let columns = [
        GridItem(.adaptive(minimum: 150))
    ]
    
    @State private var ShowList = false
    
    var body: some View {
        NavigationStack{
            Group{
                if ShowList{
                    List(missions) { mission in
                        NavigationLink {
                            _MissionView(mission: mission, astronauts: astronauts)
                        } label: {
                            HStack(spacing: 16) {
                                Image(mission.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                                    .padding(4)
                                
                                VStack(alignment: .leading) {
                                    Text(mission.displayName)
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                    Text(mission.formattedLaunchDate)
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.7))
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .listRowBackground(Color.darkBackground) // keep dark theme
                    }
                    .scrollContentBackground(.hidden) // hides default list background
                }else{
                    
                    ScrollView{
                        LazyVGrid(columns : columns){
                            ForEach(missions) { mission in
                                NavigationLink {
                                    _MissionView(mission: mission, astronauts: astronauts)
                                }label: {
                                    VStack{
                                        Image(mission.image)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 100, height: 100)
                                            .padding()
                                        VStack{
                                            Text(mission.displayName)
                                                .font(.headline)
                                                .foregroundStyle(.white)
                                            Text(mission.formattedLaunchDate)
                                                .font(.caption)
                                                .foregroundStyle(.white)
                                        }
                                        .padding(.vertical)
                                        .frame(maxWidth: .infinity)
                                        .background(.lightBackground)
                                    }
                                    .clipShape(.rect(cornerRadius: 10))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(.lightBackground)
                                        
                                    )
                                }
                            }
                        }
                        .padding([.horizontal, .bottom])
                    }
                }
            }
            
                .navigationTitle("MoonShot")
                .background(.darkBackground)
                .preferredColorScheme(.dark)
                .toolbar{
                    Button(ShowList ? "show scroll" : "Show List"){
                        ShowList.toggle()
                    }
                }
                
        }
    }
}

#Preview {
    ContentView()
}
