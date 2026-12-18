import { useState, useEffect } from 'react';
import { API_URL } from './api';

function SeriesList() {
  const [series, setSeries] = useState([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    async function loadSeries() {
      try {
        const response = await fetch(`${API_URL}/series`);
        if (!response.ok) {
          throw new Error(`Status ${response.status}`);
        }
        const data = await response.json();
        setSeries(data);
      } catch (err) {
        setError(err.message);
      }
      setIsLoading(false);
    }

    loadSeries();
  }, []);

  if (isLoading) {
    return <p className="loading">Serien werden geladen</p>;
  }

  if (error) {
    return <p className="alert alert-error">Die Serien konnten nicht geladen werden: {error}</p>;
  }

  return (
    <>
      <p className="muted">{series.length} Serien</p>

      <ul className="list">
        {series.map((item) => (
          <li key={item.id}>
            <span className="badge badge-accent">{item.genre}</span>
            <span className="title">{item.title}</span>
          </li>
        ))}
      </ul>
    </>
  );
}

export default SeriesList;
