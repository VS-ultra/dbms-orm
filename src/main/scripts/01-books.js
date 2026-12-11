
const books = db.getSiblingDB("BookStore").getCollection("Books");


printjson(books.find({ title: "1984" }).pretty().toArray());

printjson(books.find({ publishingYear: { $lt: 1950 } }).pretty().toArray());
