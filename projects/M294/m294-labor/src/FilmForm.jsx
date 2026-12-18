import { useState } from 'react';
import { validateFilm } from './validateFilm';

function FilmForm({ initialFilm, onSave }) {
  const [title, setTitle] = useState(initialFilm.title);
  const [genre, setGenre] = useState(initialFilm.genre);
  const [errors, setErrors] = useState({});

  function handleSubmit(e) {
    e.preventDefault();

    const newErrors = validateFilm({ title, genre });
    setErrors(newErrors);

    if (newErrors.title || newErrors.genre) {
      return;
    }

    onSave({ title, genre });
  }

  return (
    <form onSubmit={handleSubmit}>
      <div className={errors.title ? 'field invalid' : 'field'}>
        <label htmlFor="title">Titel</label>
        <input id="title" value={title} onChange={(e) => setTitle(e.target.value)} />
        {errors.title && <span className="error">{errors.title}</span>}
      </div>

      <div className={errors.genre ? 'field invalid' : 'field'}>
        <label htmlFor="genre">Genre</label>
        <input id="genre" value={genre} onChange={(e) => setGenre(e.target.value)} />
        {errors.genre && <span className="error">{errors.genre}</span>}
      </div>

      <div className="row row-end">
        <button type="submit" className="btn-primary">
          Speichern
        </button>
      </div>
    </form>
  );
}

export default FilmForm;
