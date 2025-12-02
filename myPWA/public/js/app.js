const container = document.querySelector('#cards-container'); //points to my cards.container in the html file so app.js can input it

const searchNavButton = document.querySelector('#search-nav-button'); //directing search button function to search button in the nav bar

function renderCard(game) {
  const {title,cover_image, rating,popularity, gameID} = game;
  const userRating = localStorage.getItem(`rating-${gameID}`); //checks if the user gave the game a rating
  return ` 
    <div class="card" data-id="${gameID}"> <!-- $() allows to embed variables and skip concattenation, equivelent to f{} in python -->
      <img class="card-image" src="${cover_image}" alt="Cover for ${title}"/>
      <div class="card-overlay">
        <div class="card-content">
          <h1 class="card-name">${title}</h1>
          <p class="card-popularity">Plays: ${popularity}</p>
          <p class="card-rating">Rating: ${rating}
            ${userRating ? `<br><span style="color:#14E6DD;">Your Rating: ${'★'.repeat(userRating)}</span>` : ''} <!--Displays number of stars as user has rated it, if they have rated it -->
          </p> 
        </div>
      </div>
    </div>
  `;
}

function loadGames() {
  fetch('/api/games') //requests backend route for all games from sql database
    .then(response =>response.json()) //converts raw response to array since Json is written in arrays
    .then(games =>{
      container.innerHTML = games.map(renderCard).join(''); //makes games into an array of objects and runs rendergame on each one.
      const cards = document.querySelectorAll('.card');
      for (const card of cards) { //goes through every card and makes them clickable
        card.addEventListener('click', () => {
          const id = card.getAttribute('data-id');
          if (id) {
            window.location.href = `/game.html?id=${id}`; //redirects to this url (game.js)
          }
        });
      }
    })
    .catch(err => { //catching erors
      console.error('failed to load games:', err);
      container.innerHTML = '<p>failed to load games.</p>';
    });
}

document.addEventListener('DOMContentLoaded', loadGames); //calling functions


if (searchNavButton) {//function for button to go to search page
  searchNavButton.addEventListener('click', () => {
    window.location.href = '/search.html'; //redirects to search page
  });
}
