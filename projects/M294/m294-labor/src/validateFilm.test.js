import { describe, it, expect } from 'vitest';
import { validateFilm } from './validateFilm';

describe('validateFilm', () => {
  it('nimmt einen Film mit Titel und Genre an', () => {
    const errors = validateFilm({ title: 'Inside Out', genre: 'Animation' });

    expect(errors.title).toBe('');
    expect(errors.genre).toBe('');
  });

  it('meldet einen Film ohne Titel', () => {
    const errors = validateFilm({ title: '', genre: 'Animation' });

    expect(errors.title).toBe('Schreib einen Titel.');
  });
});
