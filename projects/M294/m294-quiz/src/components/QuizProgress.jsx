function QuizProgress({ answered, total }) {
  return (
    <section>
      <p className="muted">
        {answered} von {total} beantwortet
      </p>
      <div className="progress">
        <div style={{ width: `${(answered / total) * 100}%` }}></div>
      </div>
    </section>
  );
}

export default QuizProgress;
