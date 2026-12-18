import { useState } from 'react';

const letters = ['A', 'B', 'C', 'D'];

const badgeColors = {
  Technik: 'badge-accent',
  Sport: 'badge-success',
  Geografie: 'badge-warning',
};

function QuestionCard({ question, number, total, onAnswer, onNext }) {
  const { category, text, answers, correct } = question;
  const [selected, setSelected] = useState(null);
  const [showHint, setShowHint] = useState(false);

  const isAnswered = selected !== null;
  const isCorrect = selected === correct;

  function classFor(answer) {
    if (!isAnswered) return '';
    if (answer === correct) return 'correct';
    if (answer === selected) return 'wrong';
    return '';
  }

  function handleClick(answer) {
    setSelected(answer);
    onAnswer(answer === correct && !showHint);
  }

  return (
    <section>
      <div className="card-head">
        <span className={`badge ${badgeColors[category] || 'badge-accent'}`}>{category}</span>
        <span className="score">
          Frage <b>{number}</b> von {total}
        </span>
      </div>

      <p className="question">{text}</p>

      <div className="answers">
        {answers.map((answer, index) => (
          <button
            key={answer}
            data-letter={letters[index]}
            className={classFor(answer)}
            disabled={isAnswered}
            onClick={() => handleClick(answer)}
          >
            {answer}
          </button>
        ))}
      </div>

      <button className="btn-ghost" onClick={() => setShowHint(!showHint)}>
        {showHint ? 'Tipp verbergen' : 'Tipp zeigen'}
      </button>

      {showHint && <p className="muted">Tipp: {correct}</p>}

      {isAnswered && (
        <p className={isCorrect ? 'alert alert-success' : 'alert alert-error'}>
          {isCorrect ? 'Richtig!' : `Leider falsch. Richtig ist ${correct}.`}
        </p>
      )}

      {isAnswered && (
        <div className="row row-end">
          <button className="btn-primary" onClick={onNext}>
            {number === total ? 'Zum Resultat' : 'Weiter'}
          </button>
        </div>
      )}
    </section>
  );
}

export default QuestionCard;
