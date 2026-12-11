db.getSiblingDB("BookStore").getCollection("Books").insertMany([
    {
        id: 1,
        title: "To Kill a Mockingbird",
        publishingYear: 1960,
        authorName: "Harper Lee",
        price: 10.99,
        amountOfPages: 281
    },
    {
        id: 2,
        title: "1984",
        publishingYear: 1949,
        authorName: "George Orwell",
        price: 9.99,
        amountOfPages: 328
    }
]);
