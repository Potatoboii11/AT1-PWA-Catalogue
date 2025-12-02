//importing modules
const express = require("express"); //Express server for https requests
const path = require("path"); //node module for file paths
const sqlite3 = require('sqlite3').verbose(); //driver to 'query'(request) data
const app = express(); //creates an instance for the exrpess server

app.use(express.static(path.join(__dirname, "public"))); //tells express to work for every static file inside /public


const dbPath = path.join(__dirname, '.database', 'datasource.db'); //builds a path to my database
const db = new sqlite3.Database(dbPath, (err) => { //starts the database connection.
  if (err) {
    console.error('failed to open database:', err.message);
  } else {
    console.log('connected to SQLite database at', dbPath);
  }
});


app.get('/api/games', (request, response) => {
    const sql = 'SELECT * FROM games ORDER BY title'; //runs sql query to get all the games, I decided to do it in order of title since this is for home page
    db.all(sql, (err, rows) => {
      if (err) {
        console.error('Internal Server error'); 
      }
      response.json(rows);
    });
  }
);

app.get("/", function (request, response) {
  response.sendFile(path.join(__dirname, "public/index.html")); //whenever sombody visits the root url (base address), index.html is run (home page)
});

app.get('/api/games/:gameID', (req, res) => { //gets only one game using the gameID of the game through the URL
  const gameID = req.params.gameID;
  const sql = 'SELECT * FROM games WHERE gameID = ?';
  db.get(sql, [gameID], (err, row) => {
    if (err) {
      console.error('Internal Server error');
    }
    if (!row) { //!x returns true when x is false, meaning when no row, then the if statement runs.
      console.error('Game not found');
    }
    res.json(row);
  });
});

app.listen(8000, () => console.log("Server is running on Port 8000, visit http://localhost:8000/ or http://127.0.0.1:8000 to access your website") ); //starts the express server