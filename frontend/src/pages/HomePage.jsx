import { useState, useEffect } from 'react';
import { useNavigate, Link } from 'react-router-dom';
import ProductGrid from '../components/ProductGrid';
import ProductCard from '../components/ProductCard';
import ImageCarousel from '../components/ImageCarousel';
import productService from '../services/productService';
import { useViewedProducts } from '../context/ViewedProductsContext';
import './HomePage.css';

function HomePage() {
  const [productos, setProductos] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [categorias, setCategorias] = useState([]);
  const [loadingCategorias, setLoadingCategorias] = useState(true);
  const { getRecentViewedProducts } = useViewedProducts();
  const navigate = useNavigate();
  
  const recentViewedProducts = getRecentViewedProducts(8); // Últimos 8 productos vistos

  useEffect(() => {
    const fetchProductos = async () => {
      try {
        setLoading(true);
        setError(null);
        
        // Llamar al backend para obtener productos
        const data = await productService.getAllProducts();
        
        // El backend devuelve paginación, los productos están en "content"
        setProductos(data.content || []);
      } catch (err) {
        console.error('Error al cargar productos:', err);
        setError('No se pudieron cargar los productos. Verificá que el backend esté corriendo.');
      } finally {
        setLoading(false);
      }
    };

    fetchProductos();
  }, []);

  useEffect(() => {
    const fetchCategorias = async () => {
      try {
        setLoadingCategorias(true);
        const data = await productService.getCategories();
        setCategorias(data || []);
      } catch (err) {
        console.error('Error al cargar categorías:', err);
      } finally {
        setLoadingCategorias(false);
      }
    };

    fetchCategorias();
  }, []);

  const handleCategoryClick = (categoriaId) => {
    navigate(`/productos?categoria=${categoriaId}`);
  };

  // Obtener productos destacados
  const destacados = productos.filter(p => p.destacado).slice(0, 8);
  
  // Obtener productos en oferta
  const ofertas = productos.filter(p => p.tieneOferta).slice(0, 6);

  return (
    <div className="home-page">
      {/* Carrusel de Imágenes */}
      <ImageCarousel />
      
      {/* Hero Section Moderno */}
      <section className="hero-section">
        <div className="hero-content">
          <div className="hero-badge">⚡ Tecnología de Vanguardia</div>
          <h1 className="hero-title">
            Bienvenido a <span className="gradient-text">TechStore</span>
          </h1>
          <p className="hero-subtitle">
            Descubrí los últimos avances tecnológicos. Smartphones, Smart TVs, Notebooks y más.
            Tecnología premium al mejor precio.
          </p>
          <div className="hero-actions">
            <button 
              className="hero-btn primary"
              onClick={() => navigate('/productos')}
            >
              Explorar Productos
            </button>
            <button 
              className="hero-btn secondary"
              onClick={() => navigate('/ofertas')}
            >
              Ver Ofertas
            </button>
          </div>
        </div>
        <div className="hero-stats">
          <div className="stat-item">
            <div className="stat-number">10+</div>
            <div className="stat-label">Categorías</div>
          </div>
          <div className="stat-item">
            <div className="stat-number">100+</div>
            <div className="stat-label">Productos</div>
          </div>
          <div className="stat-item">
            <div className="stat-number">24/7</div>
            <div className="stat-label">Soporte</div>
          </div>
        </div>
      </section>
      
      {/* Sección de Productos Vistos Recientemente */}
      {recentViewedProducts.length > 0 && (
        <section className="recently-viewed-section">
          <div className="section-header">
            <h2>🕒 Vistos Recientemente</h2>
            <p>Productos que has explorado</p>
          </div>
          <div className="recently-viewed-grid">
            {recentViewedProducts.map((producto) => (
              <ProductCard key={producto.id} producto={producto} />
            ))}
          </div>
        </section>
      )}
      
      {/* Sección de Ofertas Especiales */}
      {ofertas.length > 0 && (
        <section className="offers-section">
          <div className="section-header-modern">
            <div className="section-title-wrapper">
              <span className="section-icon">🔥</span>
              <h2>Ofertas Especiales</h2>
            </div>
            <p className="section-subtitle">Aprovechá estos descuentos exclusivos</p>
            <Link to="/ofertas" className="section-link">
              Ver todas las ofertas →
            </Link>
          </div>
          <div className="offers-grid">
            {ofertas.map((producto) => (
              <ProductCard key={producto.id} producto={producto} />
            ))}
          </div>
        </section>
      )}

      {/* Sección de Productos Destacados */}
      <section className="featured-section-modern">
        <div className="section-header-modern">
          <div className="section-title-wrapper">
            <span className="section-icon">⭐</span>
            <h2>Productos Destacados</h2>
          </div>
          <p className="section-subtitle">Los más populares y mejor valorados</p>
        </div>
        
        {loading && (
          <div className="loading-state">
            <div className="loading-spinner"></div>
            <p>Cargando productos...</p>
          </div>
        )}
        
        {error && (
          <div className="error-state">
            <p>{error}</p>
            <button onClick={() => window.location.reload()}>
              Reintentar
            </button>
          </div>
        )}
        
        {!loading && !error && destacados.length > 0 && (
          <ProductGrid productos={destacados} />
        )}
        
        {!loading && !error && destacados.length === 0 && productos.length > 0 && (
          <ProductGrid productos={productos.slice(0, 8)} />
        )}
        
        {!loading && !error && productos.length === 0 && (
          <div className="empty-state">
            <p>No hay productos disponibles en este momento.</p>
          </div>
        )}
      </section>

      {/* Sección de Categorías Moderna */}
      {!loadingCategorias && categorias.length > 0 && (
        <section className="categories-section-modern">
          <div className="section-header-modern">
            <div className="section-title-wrapper">
              <span className="section-icon">📱</span>
              <h2>Explorá por Categoría</h2>
            </div>
            <p className="section-subtitle">Encontrá lo que buscás en nuestras categorías</p>
          </div>
          <div className="categories-grid-modern">
            {categorias.map((categoria) => {
              const categoryIcons = {
                'Celulares': '📱',
                'Televisores': '🖥️',
                'Notebooks': '💻',
                'Tablets': '📲',
                'Accesorios': '🔌',
                'Audio': '🎵'
              };
              const icon = categoryIcons[categoria.nombre] || '⚡';
              
              return (
                <Link
                  key={categoria.id}
                  to={`/productos?categoria=${categoria.id}`}
                  className="category-card-modern"
                >
                  <div className="category-icon-large">{icon}</div>
                  <h3 className="category-title">{categoria.nombre}</h3>
                  <p className="category-description">
                    {categoria.descripcion || `Explorá nuestra colección de ${categoria.nombre.toLowerCase()}`}
                  </p>
                  <span className="category-link">Ver productos →</span>
                </Link>
              );
            })}
          </div>
        </section>
      )}

      {/* Sección de Características */}
      <section className="features-section">
        <div className="section-header-modern">
          <div className="section-title-wrapper">
            <span className="section-icon">✨</span>
            <h2>¿Por qué elegir TechStore?</h2>
          </div>
        </div>
        <div className="features-grid">
          <div className="feature-card">
            <div className="feature-icon">🚚</div>
            <h3>Envío Gratis</h3>
            <p>En compras mayores a $500.000</p>
          </div>
          <div className="feature-card">
            <div className="feature-icon">🔒</div>
            <h3>Compra Segura</h3>
            <p>Protección de datos y pagos seguros</p>
          </div>
          <div className="feature-card">
            <div className="feature-icon">↩️</div>
            <h3>Devolución Fácil</h3>
            <p>30 días para cambiar de opinión</p>
          </div>
          <div className="feature-card">
            <div className="feature-icon">🛠️</div>
            <h3>Soporte Técnico</h3>
            <p>Asistencia especializada 24/7</p>
          </div>
        </div>
      </section>

      {/* Sección de Ubicación Moderna */}
      <section className="location-section-modern">
        <div className="section-header-modern">
          <div className="section-title-wrapper">
            <span className="section-icon">📍</span>
            <h2>Visitános en Nuestro Local</h2>
          </div>
          <p className="section-subtitle">Conocé nuestra tienda física</p>
        </div>
        <div className="location-content">
          <div className="location-info">
            <div className="location-details">
              <h3>TechStore</h3>
              <div className="location-item">
                <span className="location-icon">📍</span>
                <div>
                  <p className="location-label">Dirección</p>
                  <p className="location-value">Av. Corrientes 1234, Buenos Aires, Argentina</p>
                </div>
              </div>
              <div className="location-item">
                <span className="location-icon">🕐</span>
                <div>
                  <p className="location-label">Horarios</p>
                  <p className="location-value">Lunes a Sábados: 10:00 - 20:00<br />Domingos: 12:00 - 18:00</p>
                </div>
              </div>
              <div className="location-item">
                <span className="location-icon">📞</span>
                <div>
                  <p className="location-label">Teléfono</p>
                  <p className="location-value">+54 11 1234-5678</p>
                </div>
              </div>
            </div>
          </div>
          <div className="location-map">
            <iframe
              src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3284.016713276849!2d-58.3815704!3d-34.6037389!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x95bccacf9c8d0001%3A0x5db5e5e5e5e5e5e5!2sAv.%20Corrientes%2C%20C1043%20CABA!5e0!3m2!1ses-419!2sar!4v1234567890123!5m2!1ses-419!2sar"
              width="100%"
              height="100%"
              style={{ border: 0 }}
              allowFullScreen={true}
              loading="lazy"
              referrerPolicy="no-referrer-when-downgrade"
              title="Ubicación de TechStore"
            ></iframe>
          </div>
        </div>
      </section>
    </div>
  );
}

export default HomePage;
