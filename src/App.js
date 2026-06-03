import React from 'react';
import './App.css';

function App() {
  return (
    <main className="container">
      <p className="label">01 — GREETING</p>
      <h1 className="headline">
        <span className="line">Hello,</span>
        <span className="line accent">World.</span>
      </h1>
      <div className="divider" />
      <p className="sub">A single page. A single truth.</p>
      <span className="corner-mark">React / JS</span>
    </main>
  );
}

export default App;
