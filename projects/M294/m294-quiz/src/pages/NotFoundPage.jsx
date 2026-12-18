import { Link, useLocation } from 'react-router';

function NotFoundPage() {
  const location = useLocation();

  return (
    <section>
      <h2>Seite nicht gefunden</h2>
      <p className="muted">
        Die Adresse <code>{location.pathname}</code> gibt es in der App nicht.
      </p>
      <Link className="btn btn-primary" to="/">
        Zur Startseite
      </Link>
    </section>
  );
}

export default NotFoundPage;
