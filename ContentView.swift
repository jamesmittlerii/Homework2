import SwiftUI
import OrderedCollections

func doprint()
{
    
    let names: OrderedDictionary = ["Anna": 17 , "Alex": 19, "Brian": 31, "Jack": 21, "Jill": 66]
    
    let greetings = ["Good morning", "Good day", "Good afternoon", "Good evening", "Good night"]
    
    for (name, age) in names {
        
        let randomInt = Int.random(in: 0..<5)
        print("\(greetings[randomInt]), \(name)! Happy \(age)th Birthday!")
        
        switch age {
        case Int.min..<18:
            print("You're a child!")
            
        case 18...25:
            print("You're a young adult")
            
        case 26...65:
            print("You're an adult!")
        case 66...Int.max:
            print("You're a senior!")
            
        default:
            print("no clue!?")
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundColor(.accentColor)
           let _ = doprint()
            Text("Hello, world!")
        }
    }
}
