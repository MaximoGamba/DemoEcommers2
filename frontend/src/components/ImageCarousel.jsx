import { useState, useEffect } from 'react';
import cel1 from '../assets/cel1.jpeg';
import tele1 from '../assets/tele1.avif';
import compu2 from '../assets/compu2.jfif';
import auris1 from '../assets/auris1.jpg';
import './ImageCarousel.css';

const images = [
  {
    src: cel1,
    title: 'Tecnología de Vanguardia',
    subtitle: 'Los últimos smartphones y dispositivos móviles'
  },
  {
    src: tele1,
    title: 'Smart TVs Premium',
    subtitle: 'Experiencia visual de alta calidad'
  },
  {
    src: compu2,
    title: 'Notebooks y Laptops',
    subtitle: 'Potencia y rendimiento para trabajo y gaming'
  },
  {
    src: auris1,
    title: 'Audio de Alta Fidelidad',
    subtitle: 'Auriculares y dispositivos de sonido premium'
  }
];

function ImageCarousel() {
  const [currentIndex, setCurrentIndex] = useState(0);

  // Auto-play del carrusel
  useEffect(() => {
    const interval = setInterval(() => {
      setCurrentIndex((prevIndex) => (prevIndex + 1) % images.length);
    }, 5000); // Cambia cada 5 segundos

    return () => clearInterval(interval);
  }, []);

  const goToSlide = (index) => {
    setCurrentIndex(index);
  };

  const goToPrevious = () => {
    setCurrentIndex((prevIndex) => 
      prevIndex === 0 ? images.length - 1 : prevIndex - 1
    );
  };

  const goToNext = () => {
    setCurrentIndex((prevIndex) => 
      prevIndex === images.length - 1 ? 0 : prevIndex + 1
    );
  };

  return (
    <div className="image-carousel">
      <div className="carousel-container">
        {images.map((image, index) => (
          <div
            key={index}
            className={`carousel-slide ${index === currentIndex ? 'active' : ''}`}
            style={{ backgroundImage: `url(${image.src})` }}
          >
            <div className="carousel-overlay"></div>
            <div className="carousel-content">
              <h2 className="carousel-title">{image.title}</h2>
              <p className="carousel-subtitle">{image.subtitle}</p>
            </div>
          </div>
        ))}
      </div>

      {/* Flechas de navegación */}
      <button 
        className="carousel-arrow carousel-arrow-left"
        onClick={goToPrevious}
        aria-label="Imagen anterior"
      >
        ‹
      </button>
      <button 
        className="carousel-arrow carousel-arrow-right"
        onClick={goToNext}
        aria-label="Imagen siguiente"
      >
        ›
      </button>

      {/* Indicadores */}
      <div className="carousel-indicators">
        {images.map((_, index) => (
          <button
            key={index}
            className={`carousel-indicator ${index === currentIndex ? 'active' : ''}`}
            onClick={() => goToSlide(index)}
            aria-label={`Ir a imagen ${index + 1}`}
          />
        ))}
      </div>
    </div>
  );
}

export default ImageCarousel;









