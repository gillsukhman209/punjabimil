//
//  MockProfiles.swift
//  PunjabiMil
//

import SwiftUI

enum MockProfiles {

    // MARK: - Gradient Palettes (fallback for profiles without photos)

    private static let gradients: [[Color]] = [
        [Color(hex: "FF6B6B"), Color(hex: "EE5A24")],
        [Color(hex: "7158e2"), Color(hex: "3B3B98")],
        [Color(hex: "3ae374"), Color(hex: "009432")],
        [Color(hex: "17c0eb"), Color(hex: "0652DD")],
        [Color(hex: "ff9ff3"), Color(hex: "f368e0")],
        [Color(hex: "feca57"), Color(hex: "ff9f43")],
        [Color(hex: "48dbfb"), Color(hex: "0abde3")],
        [Color(hex: "ff6b81"), Color(hex: "c44569")],
        [Color(hex: "a29bfe"), Color(hex: "6c5ce7")],
        [Color(hex: "fd79a8"), Color(hex: "e84393")],
        [Color(hex: "55efc4"), Color(hex: "00b894")],
        [Color(hex: "fdcb6e"), Color(hex: "e17055")],
        [Color(hex: "74b9ff"), Color(hex: "0984e3")],
        [Color(hex: "e17055"), Color(hex: "d63031")],
        [Color(hex: "00cec9"), Color(hex: "006266")],
        [Color(hex: "fab1a0"), Color(hex: "e55039")],
        [Color(hex: "81ecec"), Color(hex: "00b5cc")],
        [Color(hex: "dfe6e9"), Color(hex: "b2bec3")],
    ]

    // MARK: - Dating Profiles

    static let datingProfiles: [UserProfile] = [
        UserProfile(
            id: "d1",
            name: "Simran",
            age: 24,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Toronto, ON",
            bio: "Chai in one hand, ambition in the other",
            prompts: [
                (question: "My go-to order at a Punjabi restaurant is...", answer: "Butter chicken with extra naan — no judgment please"),
                (question: "A perfect Sunday looks like...", answer: "Gurdwara in the morning, brunch with friends, evening drive with Sidhu Moose Wala on blast")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 3,
            photoName: "model_1",
            gradientColors: gradients[0]
        ),
        UserProfile(
            id: "d2",
            name: "Harleen",
            age: 27,
            gender: "Woman",
            religion: "Sikh",
            region: "Indian Punjab",
            city: "Vancouver, BC",
            bio: "Software engineer by day, bhangra dancer by night",
            prompts: [
                (question: "The way to my heart is...", answer: "Making aloo parathas at 2am after a night out"),
                (question: "I'm looking for someone who...", answer: "Can keep up with my mom's questions at family dinners")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: false,
            distance: 8,
            photoName: "model_3",
            gradientColors: gradients[1]
        ),
        UserProfile(
            id: "d3",
            name: "Jasleen",
            age: 25,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Brampton, ON",
            bio: "Yes I'm from Brampton, no I won't apologize for it",
            prompts: [
                (question: "My most controversial opinion is...", answer: "Rajma chawal > butter chicken. I said what I said."),
                (question: "A perfect date looks like...", answer: "Night market food crawl followed by stargazing")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 5,
            photoName: "model_2",
            gradientColors: gradients[2]
        ),
        UserProfile(
            id: "d4",
            name: "Navneet",
            age: 26,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "London, UK",
            bio: "Building my startup and my atta dough simultaneously",
            prompts: [
                (question: "The way to my heart is...", answer: "Good chai and even better conversation"),
                (question: "I geek out on...", answer: "Startup podcasts, Punjabi rap, and finding the best daal in the city")
            ],
            intent: .dating,
            isVerified: false,
            isOnline: true,
            distance: 12,
            photoName: "model_5",
            gradientColors: gradients[3]
        ),
        UserProfile(
            id: "d5",
            name: "Preet",
            age: 23,
            gender: "Woman",
            religion: "Hindu",
            region: "Indian Punjab",
            city: "Surrey, BC",
            bio: "Med school survivor | Dog mom | Paratha enthusiast",
            prompts: [
                (question: "My go-to order at a Punjabi restaurant is...", answer: "Chole bhature with extra onions and green chutney"),
                (question: "A random fact about me is...", answer: "I can name every contestant from Love is Blind Season 1-7")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: false,
            distance: 15,
            photoName: "model_3",
            gradientColors: gradients[4]
        ),
        UserProfile(
            id: "d6",
            name: "Gurleen",
            age: 25,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Mississauga, ON",
            bio: "Lawyer in the streets, karaoke queen in the sheets",
            prompts: [
                (question: "I'm looking for someone who...", answer: "Has their own goals but still makes time for spontaneous adventures"),
                (question: "My love language is...", answer: "Quality time — and by that I mean road trips with snacks")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 7,
            photoName: "model_4",
            gradientColors: gradients[5]
        ),
        UserProfile(
            id: "d7",
            name: "Manpreet",
            age: 28,
            gender: "Woman",
            religion: "Sikh",
            region: "Indian Punjab",
            city: "Calgary, AB",
            bio: "Finance girlie who actually knows how to cook",
            prompts: [
                (question: "My most controversial opinion is...", answer: "Tandoori pizza is actually elite and I'll die on this hill"),
                (question: "A perfect Sunday looks like...", answer: "Farmers market → cooking together → movie marathon")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: false,
            distance: 20,
            photoName: "model_6",
            gradientColors: gradients[6]
        ),
        UserProfile(
            id: "d8",
            name: "Amanpreet",
            age: 24,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Toronto, ON",
            bio: "Graphic designer | Always overdressed | Chai snob",
            prompts: [
                (question: "The way to my heart is...", answer: "Remembering my coffee order after the first date"),
                (question: "I geek out on...", answer: "Typography, thrift shopping, and Punjabi wedding choreography")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 2,
            photoName: "model_5",
            gradientColors: gradients[7]
        ),
        UserProfile(
            id: "d9",
            name: "Japneet",
            age: 26,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Birmingham, UK",
            bio: "Dentist | Pilates girlie | Will cook you daal",
            prompts: [
                (question: "A perfect date looks like...", answer: "Trying that new restaurant neither of us can pronounce"),
                (question: "My love language is...", answer: "Acts of service — I'll rearrange your apartment AND make you chai")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: false,
            distance: 10,
            photoName: "model_1",
            gradientColors: gradients[8]
        ),
        UserProfile(
            id: "d10",
            name: "Ravneet",
            age: 25,
            gender: "Woman",
            religion: "Sikh",
            region: "Indian Punjab",
            city: "New York, NY",
            bio: "From Chandigarh to Manhattan | Foodie | Night owl",
            prompts: [
                (question: "A random fact about me is...", answer: "I moved to NYC with two suitcases and a pressure cooker"),
                (question: "I'm looking for someone who...", answer: "Can handle my mom's FaceTime calls during dinner")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 6,
            photoName: "model_6",
            gradientColors: gradients[9]
        ),
        UserProfile(
            id: "d11",
            name: "Prabhjot",
            age: 27,
            gender: "Woman",
            religion: "Hindu",
            region: "Diaspora Born",
            city: "Houston, TX",
            bio: "Engineer | Weekend painter | Biryani defender",
            prompts: [
                (question: "My most controversial opinion is...", answer: "Biryani is a Punjabi dish and I have the receipts"),
                (question: "The way to my heart is...", answer: "Being genuinely kind — to waiters, to strangers, to everyone")
            ],
            intent: .dating,
            isVerified: false,
            isOnline: false,
            distance: 18,
            photoName: "model_2",
            gradientColors: gradients[10]
        ),
        UserProfile(
            id: "d12",
            name: "Kirandeep",
            age: 23,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Chicago, IL",
            bio: "Teacher by day | TikToker by night | Always hungry",
            prompts: [
                (question: "A perfect Sunday looks like...", answer: "Sleeping in, then showing up to nani's house for Sunday lunch"),
                (question: "My go-to order at a Punjabi restaurant is...", answer: "Paneer tikka and mango lassi — the classics never miss")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 4,
            photoName: "model_4",
            gradientColors: gradients[11]
        ),
        UserProfile(
            id: "d13",
            name: "Dilpreet",
            age: 29,
            gender: "Woman",
            religion: "Sikh",
            region: "Indian Punjab",
            city: "Toronto, ON",
            bio: "Architect | Travel addict | My mom thinks I'm perfect",
            prompts: [
                (question: "I geek out on...", answer: "Building design, Punjabi history, and finding hidden gem restaurants"),
                (question: "A perfect date looks like...", answer: "Walking through the city with no plan and seeing where we end up")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: false,
            distance: 9,
            photoName: "model_3",
            gradientColors: gradients[12]
        ),
        UserProfile(
            id: "d14",
            name: "Komalpreet",
            age: 26,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Los Angeles, CA",
            bio: "Product manager | Hot yoga | Eternal optimist",
            prompts: [
                (question: "My love language is...", answer: "Words of affirmation and surprise trip planning"),
                (question: "A random fact about me is...", answer: "I've been to 23 countries but still think Punjab has the best food")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 11,
            photoName: "model_5",
            gradientColors: gradients[13]
        ),
        UserProfile(
            id: "d15",
            name: "Sukhleen",
            age: 25,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Toronto, ON",
            bio: "Building things that matter | Yoga | Late night drives",
            prompts: [
                (question: "The way to my heart is...", answer: "Deep conversations at 2am over masala chai"),
                (question: "I'm looking for someone who...", answer: "Has dreams bigger than their comfort zone")
            ],
            intent: .dating,
            isVerified: true,
            isOnline: true,
            distance: 1,
            photoName: "model_6",
            gradientColors: gradients[14]
        ),
    ]

    // MARK: - Friends Profiles

    static let friendsProfiles: [UserProfile] = [
        UserProfile(
            id: "f1",
            name: "Rupinder",
            age: 25,
            gender: "Woman",
            religion: "Sikh",
            region: "Indian Punjab",
            city: "Toronto, ON",
            bio: "New to Toronto | Looking for my girl squad",
            prompts: [
                (question: "I'm looking for friends who...", answer: "Want to explore the city and try every dosa spot"),
                (question: "On weekends you'll find me...", answer: "At a cute cafe or hunting for street food")
            ],
            intent: .friends,
            isVerified: true,
            isOnline: true,
            distance: 5,
            photoName: "model_1",
            gradientColors: gradients[15]
        ),
        UserProfile(
            id: "f2",
            name: "Nimrat",
            age: 24,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Brampton, ON",
            bio: "Need a gym buddy and a brunch buddy (same person pls)",
            prompts: [
                (question: "I'm looking for friends who...", answer: "Actually show up when they say they will"),
                (question: "My ideal friend hangout is...", answer: "Hot girl walks followed by rewarding ourselves with shawarma")
            ],
            intent: .friends,
            isVerified: true,
            isOnline: true,
            distance: 8,
            photoName: "model_2",
            gradientColors: gradients[16]
        ),
        UserProfile(
            id: "f3",
            name: "Mehak",
            age: 27,
            gender: "Woman",
            religion: "Hindu",
            region: "Diaspora Born",
            city: "Mississauga, ON",
            bio: "Moved back from the US | Rebuilding my friend circle",
            prompts: [
                (question: "On weekends you'll find me...", answer: "At a board game cafe or trying to organize a girls' night"),
                (question: "I'm looking for friends who...", answer: "Are down for spontaneous plans and deep conversations")
            ],
            intent: .friends,
            isVerified: false,
            isOnline: false,
            distance: 12,
            photoName: "model_4",
            gradientColors: gradients[0]
        ),
        UserProfile(
            id: "f4",
            name: "Bani",
            age: 23,
            gender: "Woman",
            religion: "Sikh",
            region: "Diaspora Born",
            city: "Toronto, ON",
            bio: "Photographer looking for adventure partners",
            prompts: [
                (question: "My ideal friend hangout is...", answer: "Golden hour photoshoots at random Toronto spots"),
                (question: "I'm looking for friends who...", answer: "Don't mind being my impromptu models")
            ],
            intent: .friends,
            isVerified: true,
            isOnline: true,
            distance: 3,
            photoName: "model_5",
            gradientColors: gradients[2]
        ),
        UserProfile(
            id: "f5",
            name: "Amandeep",
            age: 26,
            gender: "Woman",
            religion: "Sikh",
            region: "Indian Punjab",
            city: "Vancouver, BC",
            bio: "Startup founder | Need friends outside of work",
            prompts: [
                (question: "On weekends you'll find me...", answer: "Hiking Grouse Mountain or at a craft brewery"),
                (question: "I'm looking for friends who...", answer: "Have ambition but also know how to have fun")
            ],
            intent: .friends,
            isVerified: true,
            isOnline: false,
            distance: 15,
            photoName: "model_6",
            gradientColors: gradients[4]
        ),
    ]
}
