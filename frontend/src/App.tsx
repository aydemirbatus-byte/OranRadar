
import './App.css'

function App() {
  return (
    <div className="app">
      <aside className="sidebar">
        <div className="brand">
          <div className="brand-icon">O</div>
          <div>
            <h2>OranRadar</h2>
            <span>FOOTBALL DATA INTELLIGENCE</span>
          </div>
        </div>

        <div className="menu-label">ANA MENÜ</div>
        <nav>
          <a className="active" href="#dashboard">◫ Genel Bakış</a>
          <a href="#matches">⚽ Maçlar</a>
          <a href="#odds">↗ Oran Hareketleri</a>
          <a href="#statistics">▤ İstatistikler</a>
          <a href="#history">◷ Geçmiş Veriler</a>
        </nav>

        <div className="sidebar-bottom">
          <span className="status-dot" />
          Veri sistemi hazırlanıyor
          <small>OranRadar v0.1.0</small>
        </div>
      </aside>

      <main className="main-content">
        <header className="topbar">
          <div>
            <span className="breadcrumb">OranRadar /</span> Genel Bakış
          </div>
          <div className="topbar-right">
            <span className="system-status">● SİSTEM HAZIRLANIYOR</span>
            <div className="avatar">OR</div>
          </div>
        </header>

        <section className="dashboard" id="dashboard">
          <div className="welcome">
            <div>
              <p className="eyebrow">FUTBOL VERİ ANALİZ PLATFORMU</p>
              <h1>Veriler konuşsun.</h1>
              <p className="subtitle">
                Maçları, oran değişimlerini ve geçmiş istatistikleri tek merkezden incele.
              </p>
            </div>
            <div className="date-card">
              <span>PLATFORM DURUMU</span>
              <strong>İlk Kurulum</strong>
              <small>16 Aralık 2026</small>
            </div>
          </div>

          <div className="section-heading">
            <div>
              <h2>Genel Bakış</h2>
              <p>Platformun temel veri göstergeleri</p>
            </div>
            <span className="demo-tag">ÖRNEK ARAYÜZ</span>
          </div>

          <div className="stats-grid">
            <div className="stat-card">
              <span>TOPLAM MAÇ</span>
              <strong>—</strong>
              <small>Veri bağlantısı bekleniyor</small>
            </div>
            <div className="stat-card">
              <span>TAKİP EDİLEN LİGLER</span>
              <strong>—</strong>
              <small>Veri bağlantısı bekleniyor</small>
            </div>
            <div className="stat-card">
              <span>ORAN KAYITLARI</span>
              <strong>—</strong>
              <small>Veri bağlantısı bekleniyor</small>
            </div>
            <div className="stat-card">
              <span>SON GÜNCELLEME</span>
              <strong>—</strong>
              <small>Henüz senkronizasyon yok</small>
            </div>
          </div>

          <div className="section-heading matches-heading">
            <div>
              <h2>Maç Merkezi</h2>
              <p>Karşılaşma ve veri takibi</p>
            </div>
          </div>

          <div className="empty-state" id="matches">
            <div className="empty-icon">⚽</div>
            <h3>Henüz maç verisi bulunmuyor</h3>
            <p>Veri kaynakları ve otomatik toplama sistemi kurulduğunda maçlar burada listelenecek.</p>
          </div>

          <footer>
            <span>© 2026 OranRadar</span>
            <span>Futbol verileri. Şeffaf analiz. Manuel inceleme.</span>
          </footer>
        </section>
      </main>
    </div>
  )
}

export default App
