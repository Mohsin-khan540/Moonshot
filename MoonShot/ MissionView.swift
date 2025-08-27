//
//   MissionView.swift
//  MoonShot
//
//  Created by Mohsin khan on 23/08/2025.
//

import SwiftUI

// i have create own struct for crew

struct CrewScrollView : View {
    let crew: [ _MissionView.CrewMember ]
    var body: some View{
        ScrollView(.horizontal , showsIndicators: false){
            HStack{
                ForEach(crew , id : \.role) {crewMember in
                    NavigationLink{
                       AstronautView(astronaut: crewMember.astronaut)
                    }label : {
                        HStack{
                            Image(crewMember.astronaut.id)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 140, height: 80)
                                .clipShape(.capsule)
                                .overlay(
                                    Capsule()
                                        .strokeBorder(.white , lineWidth : 1)
                                )
                        }
                        VStack{
                            Text(crewMember.astronaut.name)
                                .foregroundStyle(.white)
                                .font(.headline)
                            
                            Text(crewMember.role)
                                .foregroundStyle(.white.opacity(0.6))
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

// i have create own struct for divider

struct DividerView : View {
    var body: some View{
        Rectangle()
            .frame(height: 2)
            .foregroundStyle(.lightBackground)
            .padding(.vertical)
    }
}

// this is a main missionview

struct _MissionView: View {
    struct CrewMember {
        let role: String
        let astronaut: Astronaut
    }
    
    let crew : [CrewMember]
    let mission: Mission
    var body: some View {
        ScrollView{
            VStack{
                Image(mission.image)
                    .resizable()
                    .scaledToFit()
                    .containerRelativeFrame(.horizontal) { width, axis in
                   width * 0.6
                    }
                Text(mission.formattedLaunchDate)
                    .font(.headline)
                    .foregroundStyle(.white)
             
                   DividerView()
                    .padding(.top)
                VStack(alignment: .leading){
                    Text("Mission Highlights")
                        .font(.largeTitle.bold())
                        .padding(.bottom, 5)

                        Text(mission.description)
                    
                  DividerView()
                    
                    Text("Crew")
                        .font(.largeTitle.bold())
                    
                }
                .padding(.horizontal)
                
              CrewScrollView(crew: crew)
            }
            .padding(.bottom)
        }
        .navigationTitle(mission.displayName)
        .navigationBarTitleDisplayMode(.inline)
        .background(.darkBackground)
          
    }
    init (mission: Mission , astronauts : [String : Astronaut]){
        self.mission = mission
        self.crew = mission.crew.map{member in
            if let astronaut = astronauts[member.name] {
                return CrewMember(role: member.role, astronaut: astronaut)
            }else{
                fatalError("missing \(member.name)")
            }
        }
    }
}

#Preview {
    let missions : [Mission] = Bundle.main.decode("missions.json")
    
    let astronauts : [String : Astronaut]  =  Bundle.main.decode("astronauts.json")
  
    _MissionView(mission: missions[0] , astronauts: astronauts)
        .preferredColorScheme(.dark)
}
