import { useState, useEffect } from 'react';
import { Link } from 'react-router';
import { API_URL } from './api';

function FilmList() {
  const [films, setFilms] = useState([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    async function loadFilms() {
      try {
        const response = await fetch(`${API_URL}/films`);
        if (!response.ok) {
          throw new Error(`Status ${response.status}`);
        }
        const data = await response.json();
        setFilms(data);
      } catch (err) {
        setError(err.message);
      }
      setIsLoading(false);
    }

    loadFilms();
  }, []);

  async function handleDelete(id) {
    if (!window.confirm('Diesen Film wirklich löschen?')) {
      return;
    }

    try {
      const response = await fetch(`${API_URL}/films/${id}`, {
        method: 'DELETE',
      });
      if (!response.ok) {
        throw new Error(`Status ${response.status}`);
      }
      setFilms(films.filter((film) => film.id !== id));
    } catch (err) {
      window.alert(`Der Film konnte nicht gelöscht werden: ${err.message}`);
    }
  }

  if (isLoading) {
    return <p className="loading">Filme werden geladen</p>;
  }

  if (error) {
    return <p className="alert alert-error">Die Filme konnten nicht geladen werden: {error}</p>;
  }

  return (
    <>
      <p className="muted">{films.length} Filme</p>

      <ul className="list">
        {films.map((film) => (
          <li key={film.id}>
            <span className="badge badge-accent">{film.genre}</span>
            <span className="title">{film.title}</span>
            <Link className="btn" to={`/films/${film.id}/edit`}>
              Bearbeiten
            </Link>
            <button className="btn-danger" onClick={() => handleDelete(film.id)}>
              Löschen
            </button>
          </li>
        ))}
      </ul>
    </>
  );
}

export default FilmList;
