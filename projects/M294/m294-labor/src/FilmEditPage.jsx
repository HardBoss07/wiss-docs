import { useState, useEffect } from 'react';
import { useParams, useNavigate } from 'react-router';
import { API_URL } from './api';
import FilmForm from './FilmForm';

function FilmEditPage() {
  const { id } = useParams();
  const [film, setFilm] = useState(null);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState(null);
  const navigate = useNavigate();

  useEffect(() => {
    async function loadFilm() {
      try {
        const response = await fetch(`${API_URL}/films/${id}`);
        if (!response.ok) {
          throw new Error(`Status ${response.status}`);
        }
        const data = await response.json();
        setFilm(data);
      } catch (err) {
        setError(err.message);
      }
      setIsLoading(false);
    }

    loadFilm();
  }, [id]);

  async function handleSave(updatedFilm) {
    try {
      const response = await fetch(`${API_URL}/films/${id}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(updatedFilm),
      });
      if (!response.ok) {
        throw new Error(`Status ${response.status}`);
      }
      navigate('/');
    } catch (err) {
      window.alert(`Der Film konnte nicht gespeichert werden: ${err.message}`);
    }
  }

  if (isLoading) {
    return <p className="loading">Film wird geladen</p>;
  }

  if (error) {
    return <p className="alert alert-error">Der Film konnte nicht geladen werden: {error}</p>;
  }

  return (
    <main>
      <h1>Film bearbeiten</h1>
      <FilmForm initialFilm={film} onSave={handleSave} />
    </main>
  );
}

export default FilmEditPage;
