function AppFooter() {
  const year = new Date().getFullYear();

  return (
    <footer>
      <div className="row">
        <span className="muted">Modul 294</span>
        <span className="spacer"></span>
        <span className="muted">{year}</span>
      </div>
    </footer>
  );
}

export default AppFooter;
