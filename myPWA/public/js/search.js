const container = document.querySelector('#cards-container');
const searchInput = document.querySelector('.wide-search-box input');
const searchButton = document.querySelector('.wide-search-box button');
const sortSelect = document.querySelector('#sort-select');
const genreSelect = document.querySelector('#genre-filter');
const queryTerm = document.querySelector('#query-term');

let allgames = [];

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

function applyFilters() {
  const searchTerm = searchInput.value.trim().toLowerCase(); //getting the search terms and filters from input
  const selectedGenre = genreSelect.value; 
  const sortBy = sortSelect.value; 

  let filtered = [...allgames]; //creates a 'shallow' copy of the allGames array that was made before, so the filters can be applied.

  //filtering and sorting th arrays
  if (searchTerm) {
    filtered = filtered.filter(game =>
      game.title.toLowerCase().includes(searchTerm) 
    );
  }

  if (selectedGenre !== 'all') {
    filtered = filtered.filter(game =>
      game.genres.toLowerCase().includes(selectedGenre)
    );
  }

  filtered.sort((card_comp_1, card_comp_2) => {
    if (sortBy === 'popularity') 
      return (card_comp_2.popularity)- (card_comp_1.popularity); //tripple equals because in js tripple equal checks for both the value and type
    if (sortBy === 'rating') 
      return (card_comp_2.rating)- (card_comp_1.rating); //sortby function: Js.org. (2025). sortBy() | collect.js. [online] Available at: https://collect.js.org/api/sortby.html [Accessed 26 Nov. 2025].
    if (sortBy === 'release_date') 
      return new Date(card_comp_2.release_date) -new Date(card_comp_1.release_date); //new Date: Mozilla.org. (2025). Date() constructor - JavaScript | MDN. [online] Available at: https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Date/Date [Accessed 23 Nov. 2025].
    return 0;
  });
    //using the code to make cards clickable here so that it works on only the filtered cards.
    container.innerHTML = filtered.map(renderCard).join(''); //makes games into an array of objects and runs rendergame on each one.
    const cards = document.querySelectorAll('.card');
    for (const card of cards) { //goes through every card and makes them clickable
      card.addEventListener('click', () => {
        const id = card.getAttribute('data-id');
        if (id) {
          window.location.href = `/game.html?id=${id}`; //redirects to this url (game.js)
        }
      });
    }
  queryTerm.textContent = searchTerm || 'All Games';
}

function loadGames() {
  fetch('/api/games')
    .then(response => response.json())
    .then(games => {
      allgames = games;
      applyFilters();
    })
    .catch(err => { //catching erors
      console.error('failed to load games:', err);
      container.innerHTML = '<p>failed to load games.</p>'; //innerHTML, changing stuff in html from java
    });
}

document.addEventListener('DOMContentLoaded', loadGames);
searchButton.addEventListener('click', applyFilters);
searchInput.addEventListener('keypress', e => {
  if (e.key === 'Enter') applyFilters();
});

sortSelect.addEventListener('change', applyFilters);
genreSelect.addEventListener('change', applyFilters);
