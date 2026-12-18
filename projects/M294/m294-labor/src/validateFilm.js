export function validateFilm(film) {
  const { title, genre } = film;

  return {
    title: title === '' ? 'Schreib einen Titel.' : '',
    genre: genre === '' ? 'Schreib ein Genre.' : '',
  };
}
