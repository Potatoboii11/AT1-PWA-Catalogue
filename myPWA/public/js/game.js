const detailsContainer = document.querySelector('#game-details');

function getGameId() {
  const params = new URLSearchParams(window.location.search);
  return params.get('id');
}

const searchNavButton = document.querySelector('#search-nav-button');

function fmtPop(popularity) { //formatting popularity to suffix K instead of 000
  if (popularity == null) return 'N/A';
  if (popularity >= 1000) return Math.round(popularity / 1000) + 'K';
  return popularity.toString();
}

function renderGame(game) {
  const {title, cover_image, rating, popularity, release_date, genres, platforms, developer, description, gameID} = game;
  const coverImage = document.querySelector('#game-cover');
  coverImage.src = cover_image;
  coverImage.alt = `Cover for ${title}`;
  
  //made diferently to renderCard because its format.
  detailsContainer.innerHTML = `
    <h2>${game.title}</h2>
    <p><strong>Plays:</strong> ${game.popularity}</p>
    <p class="card-rating">Rating: ${game.rating}</p>
    <p><strong>Release Date:</strong> ${game.release_date}</p>
    <p><strong>Genres:</strong> ${game.genres}</p>
    <p><strong>Platforms:</strong> ${game.platforms}</p>
    <p><strong>Developer:</strong> ${game.developer}</p>
    <p>${game.description}</p>
  `;
}

const ratingDropdown = document.querySelector('#viewer-rating');

ratingDropdown.addEventListener('change', () => {
  const value = ratingDropdown.value;
  const gameId = getGameId();
  if (value && gameId) {
    localStorage.setItem(`rating-${gameId}`, value); //setting the item as local storage
  }
});

function loadGame() {
  const id = getGameId();
  const savedRating = localStorage.getItem(`rating-${id}`);
  if (!id) {
    detailsContainer.innerHTML = '<p>No game selected.</p>'; //catching error
    return;
  }
  if (savedRating) {
    ratingDropdown.value = savedRating;
  }
  fetch(`/api/games/${id}`) //accessing the backend
    .then(res => res.json())
    .then(game => renderGame(game))
}


document.addEventListener('DOMContentLoaded', loadGame);

if (searchNavButton) {//button to go to search page
  searchNavButton.addEventListener('click', () => {
    window.location.href = '/search.html';
  });
}