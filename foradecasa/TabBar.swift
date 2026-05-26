//
//  tabbar.swift
//  foradecasa
//
//  Created by Michel de Oliveira Silva on 19/05/26.
//

import SwiftUI
import SwiftData

struct TabBar: View {
    
    @State var posts:[Post] = [
        Post(
            user: User(
                name: "Luisa Simões",
                username: "@luisa",
                profilepic: "luisapic"
            ),
            placeName: "Café com Dengo - Rosarinho",
            type: ["Café"],
            tag: [],
            review: "O lugar é muito fofo, lembra uma casa de vó. Tem parte interna com ar-condicionado e externa, e você pode entrar com seu pet em ambas. Além disso, na parte de trás do café há algumas lojinhas muito boas para visitar depois do lanche. Destaque para a torta de chocolate com leite ninho e geleia de morango, além dos deliciosos pastéis de galinha caipira.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 4,
            pictures: ["vilaamizade1", "vilaamizade2", "vilaamizade3", "vilaamizade4"]
        ),

        Post(
            user: User(
                name: "Rafael Tiago Mata",
                username: "@rafael",
                profilepic: "rafaelpic"
            ),
            placeName: "Motche Restô",
            type: ["Café"],
            tag: ["Café da Manhã", "Café da Tarde", "Almoço", "Familiar", "Elegante"],
            review: "O ambiente é muito agradável, na Zona Norte do Recife, com decoração aconchegante. Os atendentes são gentis, a comida é gostosa e o lugar é ótimo para conversar.",
            ratingFood: 5,
            ratingDrinks: 4,
            ratingService: 5,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Rebecca Sophia",
                username: "@rebecca"
            ),
            placeName: "RU - Várzea",
            type: ["Restaurante"],
            tag: [],
            review: "Se você quer comer sem balança, uma comida no precinho, relativamente saborosa, próxima da faculdade, acessível a pé e com todos os seus amigos, este é o lugar.",
            ratingFood: 3,
            ratingDrinks: nil,
            ratingService: 3,
            ratingPrice: 5,
            pictures: nil
        ),

        Post(
            user: User(
                name: "MAJU",
                username: "@maju"
            ),
            placeName: "Recanto Paraibano - Casa Forte",
            type: ["Restaurante"],
            tag: [],
            review: "Eu amo, é o restaurante-bar que eu sempre vou. Acho o atendimento ótimo, a comida realmente boa e as bebidas uma delícia. Eu não bebo álcool, então a experiência acaba sendo mais barata para mim.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Elena Pimentel",
                username: "@elena"
            ),
            placeName: "O Jardim",
            type: ["Restaurante"],
            tag: [],
            review: "Comida deliciosa e muito bem servida. Os pratos têm ótima relação entre preço e sabor. Os drinks são diferentes e gostosos, além de um ótimo happy hour. O lugar também é aconchegante, mas em dias de chuva algumas mesas externas podem incomodar.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Luísa Simões",
                username: "@luisa"
            ),
            placeName: "Vila Amizade - Casa Forte/Graças",
            type: ["Café"],
            tag: [],
            review: "Gosto muito do Vila Amizade. O ambiente é aconchegante e o cardápio tem muitas opções. Já fui nas unidades de Casa Forte e Graças, mas ainda prefiro a de Casa Forte, que fica na praça. Eles têm parceria com sorveteria e você pode pedir o croissant com sorvete por cima. Amo os hambúrgueres, as tortas e a massa folheada de frutas vermelhas.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Laryssa",
                username: "@laryssa"
            ),
            placeName: "Chalé Karaoke Bar",
            type: ["Bar"],
            tag: [],
            review: "É um lugar com preço ok, comida boa e sempre muito animado, geralmente com bastante gente.",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Danilo Lira",
                username: "@danilo"
            ),
            placeName: "Café Celeste",
            type: ["Café"],
            tag: ["Café da Manhã", "Café da Tarde", "Almoço"],
            review: "Café ótimo para conversar, ler ou trabalhar remotamente. Tem open de água e café, além de um atendimento excelente.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Emanuele Ferreira",
                username: "@emanuele"
            ),
            placeName: "A Vida é Bela Café",
            type: ["Café"],
            tag: ["Almoço", "Café da Manhã", "Café da Tarde", "Descolado"],
            review: "",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Rene",
                username: "@rene"
            ),
            placeName: "Lima",
            type: ["Restaurante"],
            tag: ["Almoço", "Casual", "Cultural", "Descolado", "Jantar", "Tem opções vegetarianas", "Temático"],
            review: "Amo comer lá. Tudo é muito gostoso, os preços são justos e com Duo Gourmet vale muito a pena.",
            ratingFood: 5,
            ratingDrinks: 4,
            ratingService: 5,
            ratingPrice: 5,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Juliana",
                username: "@juliana"
            ),
            placeName: "Samadhi",
            type: ["Restaurante"],
            tag: ["Almoço", "Casual", "Descolado", "Jovem", "Romântico", "Tem opções vegetarianas", "Jantar"],
            review: "",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Douglas Araújo",
                username: "@douglas"
            ),
            placeName: "Forneria 1121",
            type: ["Restaurante"],
            tag: ["Almoço", "Casual", "Familiar"],
            review: "Comida muito boa, principalmente as deep dishes. Também fazem rodízios de drinks e petiscos com ótimo custo-benefício. Apenas o ar-condicionado não sustenta muito quando o lugar está cheio.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 4,
            ratingPrice: 5,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Flavia",
                username: "@flavia"
            ),
            placeName: "Boteco do Bêu Praia",
            type: ["Bar"],
            tag: ["Cultural", "Almoço"],
            review: "",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Suelen",
                username: "@suelen"
            ),
            placeName: "Coco Bambu",
            type: ["Restaurante"],
            tag: ["Almoço", "Jantar"],
            review: "Ambiente aconchegante, músicas agradáveis, pessoas educadas, ótimo atendimento e comida maravilhosa.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 3,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Luiz Ferreira",
                username: "@luiz"
            ),
            placeName: "Livraria do Jardim",
            type: ["Rolê / Festa / Vida Noturna"],
            tag: ["Alternativo", "Café da Tarde", "Cultural", "Elegante"],
            review: "Muito bom para ver livros, explorar as páginas e passar no Café Celeste para tomar um cappuccino. É carinho, mas gostoso.",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 5,
            ratingPrice: 3,
            pictures: nil
        ),

        Post(
            user: User(
                name: "João Matheus",
                username: "@joao"
            ),
            placeName: "Bacabelha",
            type: ["Bar"],
            tag: ["Descolado", "Alternativo", "Casual"],
            review: "",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Gabriel",
                username: "@gabriel"
            ),
            placeName: "Pico",
            type: ["Bar"],
            tag: ["Alternativo", "Casual", "Descolado", "Jovem", "Romântico"],
            review: "O Pico é um lugar calmo e aconchegante para reunir a galera. Tem drinks, petiscos e rolês interessantes, como noites de filme.",
            ratingFood: 4,
            ratingDrinks: 5,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "José Gabriel",
                username: "@josegabriel"
            ),
            placeName: "Iraq (Casa de Evandro)",
            type: ["Rolê / Festa / Vida Noturna"],
            tag: ["Alternativo", "Descolado", "LGBTQIA+"],
            review: "Ingressos baratos e um espaço importante para a cena alternativa de Pernambuco. A estrutura pode afastar quem prefere lugares mais confortáveis, mas a variedade de rolês compensa.",
            ratingFood: nil,
            ratingDrinks: 4,
            ratingService: 3,
            ratingPrice: 5,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Heloísa",
                username: "@heloisa"
            ),
            placeName: "Loa Restô",
            type: ["Bar"],
            tag: ["Alternativo", "Jovem", "Street Food"],
            review: "O Loa Restô é perfeito para sair com amigos. A vibe é leve e jovem, com comida gostosa, bebidas acessíveis e DJs animando o ambiente. Em dias muito quentes, o espaço pode ficar abafado.",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Emanuele Ferreira",
                username: "@emanuele"
            ),
            placeName: "Saltim Café e Tal",
            type: ["Café"],
            tag: ["Café da Manhã", "Café da Tarde"],
            review: "",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Maria",
                username: "@maria"
            ),
            placeName: "Vero",
            type: ["Café"],
            tag: ["Café da Tarde"],
            review: "Ambiente confortável.",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Zhey",
                username: "@zhey"
            ),
            placeName: "AMP 213",
            type: ["Restaurante"],
            tag: ["Casual"],
            review: "Bistrô simples, mas que vale muito a pena pelo ambiente.",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Ana",
                username: "@ana"
            ),
            placeName: "Paju Bar",
            type: ["Bar"],
            tag: ["Descolado", "LGBTQIA+", "Jovem", "Casual"],
            review: "Ambiente aconchegante e seguro, com karaokê nas quintas-feiras.",
            ratingFood: 4,
            ratingDrinks: 5,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Debora Lemos",
                username: "@debora"
            ),
            placeName: "Barchef Boteco",
            type: ["Bar"],
            tag: ["Elegante", "Casual"],
            review: "Os drinks têm valor elevado, mas são deliciosos e de qualidade. O atendimento é rápido, os petiscos são saborosos e o ambiente é ótimo para conversar.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 3,
            pictures: nil
        ),

        Post(
            user: User(
                name: "João Vitor Moraes de Andrade",
                username: "@joaovitor"
            ),
            placeName: "Seu Tito",
            type: ["Restaurante"],
            tag: ["Jovem", "Casual"],
            review: "",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Vinicius",
                username: "@vinicius"
            ),
            placeName: "Rock & Ribs",
            type: ["Bar"],
            tag: ["Casual", "Temático"],
            review: "Happy hour justo e com horário muito bom.",
            ratingFood: 4,
            ratingDrinks: 4,
            ratingService: 4,
            ratingPrice: 5,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Taiza Caitano",
                username: "@taiza"
            ),
            placeName: "Yuni Coffee & Bar",
            type: ["Rolê / Festa / Vida Noturna"],
            tag: ["Descolado", "Jovem", "LGBTQIA+", "Temático"],
            review: "Eu amo o Yuni. O lugar mistura comidas asiáticas, brasileiras e karaokê.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Sara",
                username: "@sara"
            ),
            placeName: "Anjo Solto",
            type: ["Restaurante"],
            tag: ["Elegante", "Jantar", "Romântico"],
            review: "Lugar confortável e bonito, com variedade de vinhos e pratos sofisticados. O sabor faz valer o preço.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 3,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Patrick",
                username: "@patrick"
            ),
            placeName: "Entre Amigos O Bode",
            type: ["Restaurante"],
            tag: ["Jantar", "Regional"],
            review: "O espaço é ótimo, com áreas interna e externa climatizadas. Atendimento atencioso, comida variada e drinks gostosos. Fica em uma ótima localização, perto da praia de Boa Viagem.",
            ratingFood: 5,
            ratingDrinks: 5,
            ratingService: 5,
            ratingPrice: 4,
            pictures: nil
        ),

        Post(
            user: User(
                name: "Gabriel Belo",
                username: "@gabrielbelo"
            ),
            placeName: "OriSushi",
            type: ["Restaurante"],
            tag: ["Jantar", "Romântico"],
            review: "",
            ratingFood: 5,
            ratingDrinks: 4,
            ratingService: 5,
            ratingPrice: 3,
            pictures: nil
        )
    ]

    var body: some View {
        
        TabView {
            Tab("Feed", systemImage: "text.quote") {
                Feed(postsList: $posts)
            }


            Tab("Add", systemImage: "square.and.pencil") {
                AddPost(postsList: $posts)
            }


            Tab("Profile", systemImage: "person.crop.circle.fill") {
                Profile()

            }
            
            Tab("Adicionar planta", systemImage: "plus", role: .search) {
                AddPost(postsList: $posts)                        }

        }
        .modelContainer(for: Post.self)
    }
}

#Preview {
    TabBar()
}
