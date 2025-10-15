// 🌟 ACTIVIDAD 19 - MIGUEL - VERSIÓN COMPLETA PRO
// Gráficos, Animaciones e Interactividad Avanzada

// 🔴 Sistema de partículas para elipses rebotando
ArrayList<Bola> bolas;
int numBolas = 5;

// 🎨 Paleta de colores dinámicos
color[] paletaColores;
color colorFondo1, colorFondo2;

// ✨ Partículas de estela
ArrayList<Particula> particulas;

// 🎯 Variables de interactividad
boolean modoRainbow = false;
boolean mostrarEstelas = true;
float rotacionLetras = 0;
float escalaLetras = 1;

// 📷 Variables para imágenes (comentadas para funcionamiento sin archivos)
// PImage fondo;
// PImage imagen;

// 🌊 Variables para efectos de onda
float tiempo = 0;

void setup() {
  size(800, 600);
  smooth();
  
  // 🎨 Paleta de colores vibrantes y armoniosos
  paletaColores = new color[12];
  paletaColores[0] = color(255, 80, 120);    // Rosa vibrante
  paletaColores[1] = color(255, 180, 50);    // Naranja brillante
  paletaColores[2] = color(100, 220, 255);   // Azul cielo
  paletaColores[3] = color(150, 255, 150);   // Verde menta
  paletaColores[4] = color(255, 220, 100);   // Amarillo dorado
  paletaColores[5] = color(200, 120, 255);   // Púrpura
  paletaColores[6] = color(255, 120, 180);   // Rosa chicle
  paletaColores[7] = color(100, 255, 200);   // Turquesa
  paletaColores[8] = color(255, 100, 100);   // Rojo coral
  paletaColores[9] = color(150, 200, 255);   // Azul claro
  paletaColores[10] = color(255, 200, 150);  // Durazno
  paletaColores[11] = color(180, 255, 180);  // Verde pastel
  
  colorFondo1 = color(15, 25, 70);
  colorFondo2 = color(70, 30, 100);
  
  // 🔹 Cargar imágenes (descomenta si tienes las imágenes)
  // fondo = loadImage("fondo.jpg");
  // imagen = loadImage("imagen.png");
  
  // Inicializar sistema de bolas
  bolas = new ArrayList<Bola>();
  for (int i = 0; i < numBolas; i++) {
    bolas.add(new Bola(
      random(100, width - 100),
      random(100, height - 100),
      random(40, 70),
      paletaColores[i % paletaColores.length],
      random(2, 5),
      random(2, 5)
    ));
  }
  
  // Inicializar partículas de estela
  particulas = new ArrayList<Particula>();
}

void draw() {
  // 🖼 Fondo con diseño completo
  dibujarFondoAnimado();
  
  // 📷 Imagen adicional (descomenta si tienes)
  // image(imagen, width - 100, 10, 80, 80);
  
  // ✨ Dibujar y actualizar estelas
  if (mostrarEstelas) {
    actualizarParticulas();
  }
  
  // 🔴 Actualizar y dibujar todas las bolas
  for (Bola b : bolas) {
    b.actualizar();
    b.mostrar();
    
    // Crear estelas
    if (mostrarEstelas && frameCount % 3 == 0) {
      particulas.add(new Particula(b.x, b.y, b.col));
    }
  }
  
  // 💥 Detectar colisiones entre bolas
  detectarColisiones();
  
  // 🔤 Dibujar MIGUEL en el centro con efectos
  pushMatrix();
  translate(width / 2, height / 2);
  rotate(radians(sin(rotacionLetras) * 2));
  escalaLetras = 1 + sin(tiempo * 2) * 0.05;
  scale(escalaLetras);
  drawInitials();
  popMatrix();
  rotacionLetras += 0.015;
  
  // 🌊 Efectos de onda decorativos
  dibujarOndas();
  
  // 📊 Panel de información mejorado
  mostrarPanel();
  
  tiempo += 0.05;
}

// 🎨 Fondo con patrón geométrico animado
void dibujarFondoAnimado() {
  // Degradado base
  for (int y = 0; y < height; y++) {
    float inter = map(y, 0, height, 0, 1);
    float variacion = sin(tiempo + y * 0.01) * 10;
    color c1 = color(15 + variacion, 25 + variacion, 70 + variacion);
    color c2 = color(70 + variacion, 30 + variacion, 100 + variacion);
    color c = lerpColor(c1, c2, inter);
    stroke(c);
    line(0, y, width, y);
  }
  
  // Patrón de círculos decorativos
  noFill();
  strokeWeight(2);
  for (int x = 0; x < width; x += 100) {
    for (int y = 0; y < height; y += 100) {
      float pulso = sin(tiempo + x * 0.01 + y * 0.01) * 10;
      stroke(100, 150, 255, 30);
      ellipse(x + 50, y + 50, 60 + pulso, 60 + pulso);
      
      stroke(255, 150, 200, 20);
      ellipse(x + 50, y + 50, 40 + pulso, 40 + pulso);
    }
  }
  
  // Líneas diagonales decorativas
  strokeWeight(1);
  for (int i = 0; i < 20; i++) {
    float offset = sin(tiempo + i * 0.3) * 50;
    stroke(150, 100, 255, 15);
    line(-100 + i * 80 + offset, 0, 100 + i * 80 + offset, height);
  }
  
  // Estrellas parpadeantes
  for (int i = 0; i < 30; i++) {
    float sx = (i * 123 + 50) % width;
    float sy = (i * 197 + 80) % height;
    float brillo = sin(tiempo * 2 + i) * 127 + 128;
    stroke(255, 255, 200, brillo);
    strokeWeight(2);
    point(sx, sy);
    strokeWeight(1);
    line(sx - 3, sy, sx + 3, sy);
    line(sx, sy - 3, sx, sy + 3);
  }
}

// ✍ MIGUEL en el CENTRO con efectos mejorados
void drawInitials() {
  strokeWeight(8);
  noFill();
  
  float spacing = 70;
  float startX = -220; // Centrado horizontal
  float startY = 0;    // Centrado vertical
  
  // Efecto de brillo múltiple
  for (int i = 0; i < 4; i++) {
    stroke(255, 220, 100, 120 - i * 30);
    strokeWeight(8 + i * 3);
    dibujarLetras(startX, startY, spacing);
  }
  
  // Letras principales con sombra
  stroke(50, 50, 50, 150);
  strokeWeight(8);
  dibujarLetras(startX + 3, startY + 3, spacing);
  
  // Letras principales brillantes
  stroke(255, 240, 130);
  strokeWeight(7);
  dibujarLetras(startX, startY, spacing);
  
  // Borde interno luminoso
  stroke(255, 255, 200);
  strokeWeight(3);
  dibujarLetras(startX, startY, spacing);
}

void dibujarLetras(float startX, float startY, float spacing) {
  float x = startX;
  float altura = 70;
  
  // 🅼 Letra M
  line(x, startY + altura/2, x, startY - altura/2);
  line(x, startY - altura/2, x + 18, startY - altura/6);
  line(x + 18, startY - altura/6, x + 36, startY - altura/2);
  line(x + 36, startY - altura/2, x + 36, startY + altura/2);
  
  // 🅸 Letra I
  x += spacing;
  line(x, startY - altura/2, x + 26, startY - altura/2);
  line(x + 13, startY - altura/2, x + 13, startY + altura/2);
  line(x, startY + altura/2, x + 26, startY + altura/2);
  
  // 🅶 Letra G
  x += spacing;
  arc(x + 18, startY, 42, altura, radians(90), radians(450));
  line(x + 18, startY, x + 39, startY);
  line(x + 39, startY, x + 39, startY + altura/2);
  
  // 🆄 Letra U
  x += spacing;
  line(x, startY - altura/2, x, startY + altura/6);
  arc(x + 18, startY + altura/6, 36, 36, 0, PI);
  line(x + 36, startY + altura/6, x + 36, startY - altura/2);
  
  // 🅴 Letra E
  x += spacing;
  line(x, startY + altura/2, x, startY - altura/2);
  line(x, startY - altura/2, x + 32, startY - altura/2);
  line(x, startY, x + 28, startY);
  line(x, startY + altura/2, x + 32, startY + altura/2);
  
  // 🅻 Letra L
  x += spacing;
  line(x, startY - altura/2, x, startY + altura/2);
  line(x, startY + altura/2, x + 32, startY + altura/2);
}

// 🌊 Ondas decorativas
void dibujarOndas() {
  noFill();
  strokeWeight(2);
  
  // Ondas superiores
  for (int i = 0; i < 3; i++) {
    stroke(100, 150, 255, 50 - i * 15);
    beginShape();
    for (float x = 0; x <= width; x += 10) {
      float y = 80 + sin(tiempo + x * 0.02 + i * 0.5) * 20;
      vertex(x, y);
    }
    endShape();
  }
  
  // Ondas inferiores
  for (int i = 0; i < 3; i++) {
    stroke(255, 150, 200, 50 - i * 15);
    beginShape();
    for (float x = 0; x <= width; x += 10) {
      float y = height - 80 + sin(tiempo * 1.5 + x * 0.025 + i * 0.7) * 18;
      vertex(x, y);
    }
    endShape();
  }
}

// ✨ Sistema de partículas para estelas
void actualizarParticulas() {
  for (int i = particulas.size() - 1; i >= 0; i--) {
    Particula p = particulas.get(i);
    p.actualizar();
    p.mostrar();
    if (p.estaMuerta()) {
      particulas.remove(i);
    }
  }
}

// 💥 Detectar colisiones entre bolas
void detectarColisiones() {
  for (int i = 0; i < bolas.size(); i++) {
    for (int j = i + 1; j < bolas.size(); j++) {
      Bola b1 = bolas.get(i);
      Bola b2 = bolas.get(j);
      
      float distancia = dist(b1.x, b1.y, b2.x, b2.y);
      if (distancia < (b1.tam + b2.tam) / 2) {
        // Cambiar colores en colisión
        b1.cambiarColor();
        b2.cambiarColor();
        
        // Efecto visual de colisión
        crearExplosion(b1.x, b1.y, b1.col);
      }
    }
  }
}

// 💥 Crear explosión de partículas en colisión
void crearExplosion(float x, float y, color col) {
  for (int i = 0; i < 8; i++) {
    particulas.add(new Particula(x, y, col));
  }
}

// 📊 Panel de información mejorado
void mostrarPanel() {
  // Fondo del panel superior
  fill(0, 0, 0, 160);
  noStroke();
  rect(5, 5, 340, 145, 10);
  
  // Texto
  fill(255, 255, 150);
  textSize(18);
  textAlign(LEFT);
  text("🎨 MIGUEL - Actividad 19 PRO", 15, 28);
  
  textSize(14);
  fill(150, 255, 200);
  text("🖱 CLICK: Añadir bola nueva", 15, 55);
  text("⌨️ ESPACIO: +Velocidad", 15, 75);
  text("⌨️ R: Reset velocidades", 15, 95);
  text("⌨️ E: Estelas ON/OFF", 15, 115);
  text("⌨️ C: Cambiar colores", 15, 135);
  
  // Contador de bolas
  fill(255, 180, 100);
  text("Bolas: " + bolas.size(), 250, 55);
  text("FPS: " + int(frameRate), 250, 75);
}

// 🖱 Interactividad con el mouse
void mousePressed() {
  // Añadir nueva bola en la posición del click
  color nuevoColor = paletaColores[int(random(paletaColores.length))];
  bolas.add(new Bola(mouseX, mouseY, random(40, 70), nuevoColor, random(2, 5), random(2, 5)));
  
  // Efecto visual
  crearExplosion(mouseX, mouseY, nuevoColor);
}

// ⌨️ Interactividad con el teclado
void keyPressed() {
  // ESPACIO: Aumentar velocidad
  if (key == ' ') {
    for (Bola b : bolas) {
      b.xSpeed *= 1.3;
      b.ySpeed *= 1.3;
    }
  }
  
  // R: Resetear velocidades
  if (key == 'r' || key == 'R') {
    for (Bola b : bolas) {
      b.xSpeed = random(2, 5) * (random(1) > 0.5 ? 1 : -1);
      b.ySpeed = random(2, 5) * (random(1) > 0.5 ? 1 : -1);
    }
  }
  
  // E: Toggle estelas
  if (key == 'e' || key == 'E') {
    mostrarEstelas = !mostrarEstelas;
  }
  
  // C: Cambiar todos los colores
  if (key == 'c' || key == 'C') {
    for (Bola b : bolas) {
      b.cambiarColor();
    }
  }
  
  // D: Eliminar última bola
  if ((key == 'd' || key == 'D') && bolas.size() > 1) {
    bolas.remove(bolas.size() - 1);
  }
}

// ======================== CLASE BOLA ========================
class Bola {
  float x, y;
  float xSpeed, ySpeed;
  float tam;
  color col;
  
  Bola(float x_, float y_, float tam_, color col_, float xSpeed_, float ySpeed_) {
    x = x_;
    y = y_;
    tam = tam_;
    col = col_;
    xSpeed = xSpeed_;
    ySpeed = ySpeed_;
  }
  
  void actualizar() {
    x += xSpeed;
    y += ySpeed;
    
    // Rebote con cambio de color
    if (x > width - tam/2 || x < tam/2) {
      xSpeed *= -1;
      cambiarColor();
    }
    if (y > height - tam/2 || y < tam/2) {
      ySpeed *= -1;
      cambiarColor();
    }
  }
  
  void mostrar() {
    // Efecto de brillo exterior
    for (int i = 0; i < 3; i++) {
      fill(col, 80 - i * 25);
      noStroke();
      ellipse(x, y, tam + i * 10, tam + i * 10);
    }
    
    // Bola principal
    fill(col);
    noStroke();
    ellipse(x, y, tam, tam);
    
    // Brillo interno
    fill(255, 255, 255, 120);
    ellipse(x - tam/4, y - tam/4, tam/3, tam/3);
  }
  
  void cambiarColor() {
    col = paletaColores[int(random(paletaColores.length))];
  }
}

// ======================== CLASE PARTÍCULA ========================
class Particula {
  float x, y;
  float vx, vy;
  color col;
  float vida;
  float tam;
  
  Particula(float x_, float y_, color col_) {
    x = x_;
    y = y_;
    col = col_;
    vida = 255;
    tam = random(5, 15);
    vx = random(-2, 2);
    vy = random(-2, 2);
  }
  
  void actualizar() {
    x += vx;
    y += vy;
    vida -= 8;
    tam *= 0.95;
  }
  
  void mostrar() {
    noStroke();
    fill(col, vida);
    ellipse(x, y, tam, tam);
  }
  
  boolean estaMuerta() {
    return vida <= 0;
  }
}
