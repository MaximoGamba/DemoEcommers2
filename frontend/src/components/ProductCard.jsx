import { Link } from 'react-router-dom';
import { useCart } from '../context/CartContext';
import { useFavorites } from '../context/FavoritesContext';
import './ProductGrid.css';

function ProductCard({ producto, viewMode = 'grid' }) {
  const { addItem } = useCart();
  const { isFavorite, toggleFavorite } = useFavorites();

  if (!producto) return null;

  const handleQuickAdd = async (e) => {
    e.preventDefault();
    e.stopPropagation();
    
    // Si tiene variantes, redirigir al detalle
    // Por ahora, intentamos agregar la primera variante disponible
    if (producto.variantes && producto.variantes.length > 0) {
      const firstAvailable = producto.variantes.find(v => v.stock > 0);
      if (firstAvailable) {
        await addItem(firstAvailable.id, 1);
      }
    }
  };

  const handleToggleFavorite = (e) => {
    e.preventDefault();
    e.stopPropagation();
    toggleFavorite(producto);
  };

  const isProductFavorite = isFavorite(producto.id);

  // Función para extraer especificaciones clave
  const getKeySpecs = () => {
    if (!producto.especificaciones) return [];
    const specs = producto.especificaciones;
    const keySpecs = [];
    
    // Extraer RAM
    const ramMatch = specs.match(/RAM[:\s]+(\d+GB)/i);
    if (ramMatch) keySpecs.push({ icon: '💾', text: ramMatch[1] });
    
    // Extraer almacenamiento
    const storageMatch = specs.match(/(\d+GB|\d+TB)\s+(?:SSD|Almacenamiento|almacenamiento)/i) || specs.match(/Almacenamiento[:\s]+(\d+GB|\d+TB)/i);
    if (storageMatch) keySpecs.push({ icon: '💿', text: storageMatch[1] });
    
    // Extraer pantalla
    const screenMatch = specs.match(/Pantalla[:\s]+([^|]+)/i);
    if (screenMatch) {
      const screenText = screenMatch[1].trim();
      const sizeMatch = screenText.match(/(\d+[""]|[\d.]+")/);
      if (sizeMatch) keySpecs.push({ icon: '📺', text: sizeMatch[1] });
    }
    
    // Extraer procesador clave
    const procMatch = specs.match(/(M\d|Snapdragon|Intel|AMD|A\d+)/i);
    if (procMatch) keySpecs.push({ icon: '⚡', text: procMatch[1] });
    
    return keySpecs.slice(0, 3); // Máximo 3 especificaciones
  };

  // Función para obtener badges tecnológicos
  const getTechBadges = () => {
    if (!producto.especificaciones) return [];
    const specs = producto.especificaciones.toLowerCase();
    const badges = [];
    
    if (specs.includes('5g') || specs.includes('5 g')) badges.push({ text: '5G', color: '#00d9ff' });
    if (specs.includes('4k') || specs.includes('uhd')) badges.push({ text: '4K', color: '#3b82f6' });
    if (specs.includes('gaming') || specs.includes('rtx') || specs.includes('rog')) badges.push({ text: 'Gaming', color: '#8b5cf6' });
    if (specs.includes('oled') || specs.includes('qled')) badges.push({ text: 'Premium', color: '#ffd700' });
    
    return badges.slice(0, 2); // Máximo 2 badges
  };

  const keySpecs = getKeySpecs();
  const techBadges = getTechBadges();

  // Calcular porcentaje de descuento
  const getDiscountPercentage = () => {
    if (!producto.tieneOferta || !producto.precioOferta || !producto.precio) return 0;
    const discount = ((producto.precio - producto.precioOferta) / producto.precio) * 100;
    return Math.round(discount);
  };

  const discountPercentage = getDiscountPercentage();

  // Verificar si el producto es nuevo (últimos 30 días)
  const isNewProduct = () => {
    if (!producto.fechaCreacion) return false;
    const productDate = new Date(producto.fechaCreacion);
    const daysDiff = (Date.now() - productDate.getTime()) / (1000 * 60 * 60 * 24);
    return daysDiff <= 30;
  };

  return (
    <Link to={`/producto/${producto.id}`} className={`product-card ${viewMode === 'list' ? 'list-mode' : ''}`}>
      <div className="product-image">
        <img
          src={producto.imagenPrincipalUrl || 'https://via.placeholder.com/300x350?text=Sin+imagen'}
          alt={producto.nombre}
          loading="lazy"
        />
        
        {/* Favorite Button */}
        <button 
          className={`favorite-btn ${isProductFavorite ? 'active' : ''}`}
          onClick={handleToggleFavorite}
          title={isProductFavorite ? 'Quitar de favoritos' : 'Agregar a favoritos'}
        >
          {isProductFavorite ? '❤️' : '🤍'}
        </button>
        
        {/* Badge de Oferta - Esquina superior derecha */}
        {producto.tieneOferta && discountPercentage > 0 && (
          <div className="badge-offer-corner">
            <div className="badge-offer-content">
              <span className="badge-offer-percent">-{discountPercentage}%</span>
              <span className="badge-offer-label">OFF</span>
            </div>
            <div className="badge-offer-ribbon"></div>
          </div>
        )}

        {/* Badge Destacado - Esquina superior izquierda */}
        {producto.destacado && (
          <div className="badge-featured-corner">
            <span className="badge-featured-icon">⭐</span>
            <span className="badge-featured-text">Destacado</span>
          </div>
        )}

        {/* Badge Nuevo - Si es destacado está arriba, sino aquí */}
        {!producto.destacado && isNewProduct() && (
          <div className="badge-new-corner">
            <span className="badge-new-icon">🆕</span>
            <span className="badge-new-text">Nuevo</span>
          </div>
        )}

        {/* Badges Tecnológicos - Inferior izquierda */}
        {techBadges.length > 0 && (
          <div className="badges-tech-container">
            {techBadges.map((badge, idx) => (
              <span key={idx} className="badge-tech-small" style={{ backgroundColor: `${badge.color}15`, color: badge.color, borderColor: badge.color }}>
                {badge.text}
              </span>
            ))}
          </div>
        )}

        {/* Badge Agotado - Centrado */}
        {!producto.tieneStock && (
          <div className="badge-outstock-overlay">
            <span className="badge-outstock-text">AGOTADO</span>
          </div>
        )}

      </div>

      <div className="product-info">
        <span className="product-category">{producto.categoriaNombre || 'Sin categoría'}</span>
        <h3 className="product-name">{producto.nombre}</h3>
        
        {producto.marca && (
          <span className="product-brand">{producto.marca}</span>
        )}

        {/* Especificaciones clave */}
        {keySpecs.length > 0 && (
          <div className="product-key-specs">
            {keySpecs.map((spec, idx) => (
              <span key={idx} className="key-spec-item">
                {spec.icon} {spec.text}
              </span>
            ))}
          </div>
        )}

        <div className="product-price">
          {producto.tieneOferta && producto.precioOferta ? (
            <>
              <span className="price-original">
                ${producto.precio?.toLocaleString('es-AR')}
              </span>
              <span className="price-sale">
                ${producto.precioOferta?.toLocaleString('es-AR')}
              </span>
            </>
          ) : (
            <span className="price-current">
              ${producto.precio?.toLocaleString('es-AR')}
            </span>
          )}
        </div>

        {producto.stockTotal !== undefined && producto.stockTotal > 0 && producto.stockTotal <= 5 && (
          <span className="stock-warning">¡Últimas {producto.stockTotal} unidades!</span>
        )}

        {/* Descripción solo en vista lista */}
        {viewMode === 'list' && producto.descripcion && (
          <p className="product-description-preview">
            {producto.descripcion.length > 150 
              ? producto.descripcion.substring(0, 150) + '...' 
              : producto.descripcion}
          </p>
        )}

        {/* Botón agregar al carrito en vista lista */}
        {viewMode === 'list' && (
          <button 
            className="list-add-btn"
            onClick={handleQuickAdd}
            disabled={!producto.tieneStock}
          >
            {producto.tieneStock ? '🛒 Agregar al carrito' : 'Sin stock'}
          </button>
        )}
      </div>
    </Link>
  );
}

export default ProductCard;
