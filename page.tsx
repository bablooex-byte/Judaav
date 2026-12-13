const features = [
  ["Social Feed", "Share updates, photos and moments with your community."],
  ["Private Chat", "One-to-one and group conversations in one place."],
  ["Stories", "Quick updates that disappear after 24 hours."],
  ["Voice & Video", "Talk face-to-face with the people who matter."],
];

export default function Home() {
  return (
    <main className="shell">
      <nav className="nav"><div className="brand"><span className="mark">j</span> judaav</div><a href="#features">Explore</a></nav>
      <section className="hero">
        <div className="eyebrow">A place to connect</div>
        <h1>Your people.<br /><span>Your moments.</span></h1>
        <p>Share what matters, chat freely, and stay close — all in one place.</p>
        <div className="actions"><a className="primary" href="#features">Explore judaav</a><a className="secondary" href="mailto:hello@judaav.example">Get in touch</a></div>
        <div className="preview"><div className="preview-top"><span>● ● ●</span><b>Today on judaav</b><span>•••</span></div><div className="post"><div className="avatar">J</div><div><b>Welcome to judaav</b><small>Just now · Community</small></div></div><div className="post-copy">A new space to share stories, ideas and everyday moments. Let’s make connections meaningful. ✨</div><div className="post-actions">♡ Like　　◯ Comment　　↗ Share</div></div>
      </section>
      <section id="features" className="features"><div className="eyebrow">Everything together</div><h2>Connect in your own way.</h2><div className="cards">{features.map(([title, desc], i) => <article className="card" key={title}><div className="number">0{i+1}</div><h3>{title}</h3><p>{desc}</p></article>)}</div></section>
      <footer>© {new Date().getFullYear()} judaav · Built for meaningful connections.</footer>
    </main>
  );
}
