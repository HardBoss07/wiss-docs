import { describe, it, expect } from 'vitest';
import { validateQuestion } from './validateQuestion';

describe('validateQuestion', () => {
  it('nimmt eine gültige Frage mit korrekter Antwort an', () => {
    const errors = validateQuestion({
      category: 'Sport',
      text: 'Wie viele Spieler stehen bei einem Eishockeyteam auf dem Eis?',
      answers: ['5', '6', '7', '11'],
      correct: '6',
    });

    expect(errors.correct).toBe('');
  });

  it('meldet eine richtige Antwort, die nicht unter den vier Antworten vorkommt', () => {
    const errors = validateQuestion({
      category: 'Sport',
      text: 'Wie viele Spieler stehen bei einem Eishockeyteam auf dem Eis?',
      answers: ['5', '6', '7', '11'],
      correct: '8',
    });

    expect(errors.correct).toBe('Schreib eine der vier Antworten genau gleich ab.');
  });

  it('meldet bei einer leeren Frage drei Fehler', () => {
    const errors = validateQuestion({
      category: '',
      text: '',
      answers: ['', '', '', ''],
      correct: '',
    });

    expect(errors).toStrictEqual({
      category: 'Wähl eine Kategorie.',
      text: 'Schreib eine Frage.',
      answers: 'Füll alle vier Antworten aus.',
      correct: '',
    });
  });
});
