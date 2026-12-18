import { useState, useEffect } from 'react';
import { API_URL } from '../api';
import QuizProgress from '../components/QuizProgress';
import QuestionCard from '../components/QuestionCard';
import QuizResult from '../components/QuizResult';

function QuizPage() {
  const [questions, setQuestions] = useState([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState(null);
  const [score, setScore] = useState(0);
  const [answered, setAnswered] = useState(0);
  const [index, setIndex] = useState(0);

  useEffect(() => {
    async function loadQuestions() {
      try {
        const response = await fetch(`${API_URL}/questions`);
        if (!response.ok) {
          throw new Error(`Status ${response.status}`);
        }
        const data = await response.json();
        setQuestions(data);
      } catch (err) {
        setError(err.message);
      }
      setIsLoading(false);
    }

    loadQuestions();
  }, []);

  if (isLoading) {
    return <p className="loading">Fragen werden geladen</p>;
  }

  if (error) {
    return <p className="alert alert-error">Die Fragen konnten nicht geladen werden: {error}</p>;
  }

  const question = questions[index];
  // Kein State, weil sich dieser Wahrheitswert bei jedem Rendern direkt aus index und questions.length berechnen lässt.
  const isFinished = index === questions.length;

  function handleAnswer(isCorrect) {
    setAnswered(answered + 1);
    if (isCorrect) {
      setScore(score + 1);
    }
  }

  function handleNext() {
    setIndex(index + 1);
  }

  function handleRestart() {
    setIndex(0);
    setScore(0);
    setAnswered(0);
  }

  return (
    <>
      <p className="score">
        Punkte <b>{score}</b> von {questions.length}
      </p>

      <QuizProgress answered={answered} total={questions.length} />

      {isFinished ? (
        <QuizResult score={score} total={questions.length} onRestart={handleRestart} />
      ) : (
        <QuestionCard
          key={question.id}
          question={question}
          number={index + 1}
          total={questions.length}
          onAnswer={handleAnswer}
          onNext={handleNext}
        />
      )}
    </>
  );
}

export default QuizPage;
