import { useState } from 'react';
import { API_URL } from './api';
import FilmForm from './FilmForm';
import FilmList from './FilmList';

const emptyFilm = { title: '', genre: '' };

function App() {
  const [message, setMessage] = useState('');

  async function handleSave(film) {
    try {
      const response = await fetch(`${API_URL}/films`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(film),
      });
      if (!response.ok) {
        throw new Error(`Status ${response.status}`);
      }
      setMessage(`${film.title} ist gespeichert. Lade neu, dann steht er in der Liste.`);
    } catch (err) {
      setMessage(`Nicht gespeichert: ${err.message}`);
    }
  }

  return (
    <main>
      <h1>Filmlabor</h1>
      <FilmForm initialFilm={emptyFilm} onSave={handleSave} />
      {message && <p className="alert">{message}</p>}
      <FilmList />
    </main>
  );
}

export default App;
