<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PinPal.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>PinPal | Seguridad Inteligente</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" />
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800&family=Poppins:wght@600&display=swap" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@600;700&display=swap" rel="stylesheet" />
    
    <style>
        :root {
            --primary-color: #4D96FF;
            --secondary-color: #6BCB77;
            --accent-color: #FFD93D;
            --text-dark: #2d3436;
        }

        body { font-family: 'Nunito', sans-serif; color: var(--text-dark); overflow-x: hidden; }
        
        /* Navbar Glassmorphism */
        .navbar { 
            background: rgba(255, 255, 255, 0.95); 
            backdrop-filter: blur(10px); 
            box-shadow: 0 2px 15px rgba(0,0,0,0.05); 
        }
        
        /* LOGO MEJORADO */
        .brand-art {
            font-family: 'Fredoka', sans-serif; font-size: 2rem; font-weight: 700;
            color: #0277BD; text-shadow: 3px 3px 0px #ffffff, 6px 6px 0px #B3E5FC;
            letter-spacing: 1px; line-height: 1;
        }
        
        /* HERO SECTION */
        .hero { 
            background: linear-gradient(135deg, #e0f7fa 0%, #f0fff4 100%);
            padding: 120px 0 80px 0; position: relative;
        }
        .hero-title { font-family: 'Poppins', sans-serif; font-weight: 800; color: #2c3e50; font-size: 3.5rem; line-height: 1.2; }
        .hero-subtitle { font-size: 1.3rem; color: #555; margin-bottom: 30px; font-weight: 400; }
        
        /* SECCIÓN COLECCIÓN */
        .card-accessory {
            border: 1px solid #f0f0f0; border-radius: 20px; overflow: hidden;
            background: white; box-shadow: 0 10px 30px rgba(0,0,0,0.03);
            transition: transform 0.3s; height: 100%;
        }
        .card-accessory:hover { transform: translateY(-10px); box-shadow: 0 15px 40px rgba(77, 150, 255, 0.15); border-color: var(--primary-color); }
        
        .acc-img-container {
            height: 220px; background: #f8f9fa; display: flex; align-items: center; justify-content: center; overflow: hidden;
        }
        .acc-img-placeholder { width: 100%; height: 100%; object-fit: cover; transition: 0.5s; }
        .card-accessory:hover .acc-img-placeholder { transform: scale(1.05); }

        /* DETALLES DEL PIN */
        .features-section { background-color: #fff; padding: 80px 0; }
        .feature-icon-circle {
            width: 50px; height: 50px; background: #f0f4ff; color: var(--primary-color);
            border-radius: 50%; display: flex; align-items: center; justify-content: center;
            font-size: 1.2rem; margin-right: 15px;
        }

        /* INNOVACIÓN */
        .tech-section { background-color: #f8f9fa; padding: 80px 0; }
        .tech-card {
            background: white; border: 1px solid #eee; border-radius: 20px; padding: 40px;
            transition: all 0.3s ease; height: 100%;
        }
        .icon-box {
            width: 70px; height: 70px; background: rgba(77, 150, 255, 0.1); color: var(--primary-color);
            border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2rem; margin-bottom: 20px;
        }

        /* LÍNEA DE TIEMPO */
        .process-section { background: #fff; padding: 80px 0; }
        .step-card { text-align: center; padding: 20px; position: relative; }
        .step-number {
            font-size: 4rem; font-weight: 900; color: rgba(0,0,0,0.03);
            position: absolute; top: 0; left: 50%; transform: translateX(-50%); z-index: 0;
        }
        .step-icon { font-size: 2.5rem; color: var(--secondary-color); position: relative; z-index: 1; margin-bottom: 15px; }
        .step-arrow { font-size: 1.5rem; color: #ddd; margin-top: 40px;}

        /* TESTIMONIOS */
        .testimonial-section { background-color: #eef2f5; padding: 80px 0; }
        .testimonial-card { background: white; border-radius: 15px; padding: 30px; border-left: 5px solid var(--primary-color); height: 100%; }

        /* BOTONES */
        .btn-gradient {
            background: linear-gradient(45deg, var(--primary-color), #4facfe);
            color: white; border: none; padding: 12px 30px; border-radius: 50px;
            font-weight: 700; box-shadow: 0 5px 15px rgba(77, 150, 255, 0.3); transition: transform 0.2s;
        }
        .btn-gradient:hover { transform: scale(1.05); color: white; }

        /* FOOTER MEJORADO */
        footer { background-color: #212529; color: #adb5bd; padding: 60px 0 20px; }
        footer h5 { color: white; margin-bottom: 20px; }
        footer ul { padding: 0; list-style: none; }
        footer li { margin-bottom: 10px; }
        footer a { color: #adb5bd; text-decoration: none; }
        footer a:hover { color: var(--primary-color); }

        /* MEDIA QUERIES (RESPONSIVE) */
        @media (max-width: 768px) {
            .hero-title { font-size: 2.5rem !important; }
            .step-arrow { display: none !important; }
            .brand-art { font-size: 1.5rem; text-shadow: 2px 2px 0px #fff, 3px 3px 0px #B3E5FC; }
            .img-fluid { margin-top: 30px; max-height: 300px; }
        }
        /* REPARACIÓN PASO 5 (Impact Banner) */
        .impact-banner {
            /* Fondo degradado suave */
            background: linear-gradient(135deg, #ffffff 0%, #f0f8ff 100%); 
            border: 1px solid #e1e4e8;
            border-radius: 30px;
            padding: 60px 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        /* Decoración de fondo sutil */
        .impact-banner::before {
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 5px;
            background: linear-gradient(90deg, var(--azul-profundo), var(--celeste-medio));
        }

        /* FOOTER PROFESIONAL */
        .footer-pro {
            background-color: #0F172A; /* Azul noche muy oscuro */
            color: #94A3B8; /* Gris azulado claro para texto */
            padding: 70px 0 30px;
            font-size: 0.95rem;
        }
        .footer-pro h5 {
            color: #FFFFFF;
            font-family: 'Baloo 2', cursive;
            font-weight: 700;
            margin-bottom: 25px;
            letter-spacing: 0.5px;
        }
        .footer-pro ul { padding: 0; list-style: none; }
        .footer-pro li { margin-bottom: 12px; }
        .footer-pro a {
            color: #94A3B8;
            text-decoration: none;
            transition: color 0.2s ease;
        }
        .footer-pro a:hover {
            color: var(--celeste-medio); /* Se ilumina al pasar el mouse */
            padding-left: 5px; /* Pequeño movimiento */
        }
        .social-btn {
            width: 40px; height: 40px;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            display: inline-flex; align-items: center; justify-content: center;
            color: white; margin-right: 10px; transition: 0.3s;
            text-decoration: none;
        }
        .social-btn:hover { background: var(--azul-profundo); color: white; transform: translateY(-3px); }
        .footer-bottom {
            border-top: 1px solid rgba(255,255,255,0.1);
            margin-top: 50px;
            padding-top: 25px;
            font-size: 0.85rem;
        }
        /* ANIMACIÓN DEL LOGO (El toque divertido) */
        .navbar-brand {
            transition: transform 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275); /* Efecto rebote suave */
        }

        .navbar-brand:hover {
            transform: scale(1.1) rotate(-3deg); /* Crece y se inclina */
            cursor: pointer;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <nav class="navbar navbar-expand-lg navbar-light fixed-top">
            <div class="container">
                <a class="navbar-brand d-flex align-items-center gap-2" href="#">
                    <img src="Images/Logo-PinPal.jpg" alt="Logo PinPal" height="50" class="d-inline-block align-text-top rounded-circle border border-2 border-white shadow-sm" />
                    <span class="brand-art">PinPal</span>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-center gap-3 text-center mt-3 mt-lg-0">
                        <li class="nav-item"><a class="nav-link" href="#coleccion">Colección</a></li>
                        <li class="nav-item"><a class="nav-link" href="#innovacion">Innovación</a></li>
                        <li class="nav-item"><a class="nav-link" href="#proceso">Cómo Funciona</a></li>
                        
                        <% if (Session["UsuarioRol"] == null) { %>
                            <li class="nav-item"><a href="Login.aspx" class="btn btn-link text-decoration-none fw-bold" style="color: var(--primary-color);">Ingresar</a></li>
                            <li class="nav-item"><a href="Registro.aspx" class="btn btn-primary rounded-pill px-4 btn-sm">Crear Cuenta</a></li>
                        <% } else if (Session["UsuarioRol"].ToString() == "Admin") { %>
                            <li class="nav-item"><a href="PanelAdmin.aspx" class="btn btn-dark btn-sm">⚙️ Admin</a></li>
                        <% } else { %>
                            <li class="nav-item"><a href="MisPulseras.aspx" class="btn btn-success rounded-pill px-4 btn-sm">Mi Panel</a></li>
                        <% } %>
                    </ul>
                </div>
            </div>
        </nav>

        <section class="hero d-flex align-items-center">
            <div class="container position-relative" style="z-index: 1;">
                <div class="row align-items-center">
                    <div class="col-lg-6">
                        <span class="badge bg-warning text-dark mb-3 px-3 py-2 rounded-pill fw-bold border border-warning">🌟 Tecnología Accesible</span>
                        <h1 class="hero-title mb-3">Pequeños gestos, <br /><span style="color: var(--primary-color);">grandes reencuentros.</span></h1>
                        <p class="hero-subtitle">
                            La innovación que conecta a quienes se pierden con quienes más los aman. 
                            Sin baterías. Sin costos mensuales. Solo paz mental.
                        </p>
                        <div class="d-flex gap-3">
                            <a href="#proceso" class="btn btn-gradient btn-lg">Ver cómo funciona</a>
                            <a href="#innovacion" class="btn btn-outline-secondary btn-lg rounded-pill bg-white">Conocer NFC</a>
                        </div>
                    </div>
                    <div class="col-lg-6 text-center mt-5 mt-lg-0">
                        <img src="Images/Portada.jpg" class="img-fluid rounded-4 shadow-lg" alt="Niño feliz" style="border: 5px solid white;" />
                    </div>
                </div>
            </div>
        </section>

        <section id="coleccion" class="py-5 bg-white">
            <div class="container">
                <div class="text-center mb-5">
                    <h2 class="fw-bold display-6" style="color: #2c3e50;">Un Pin, Tres Estilos</h2>
                    <p class="text-muted w-75 mx-auto">El núcleo inteligente se adapta a su día a día.</p>
                </div>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="card-accessory">
                            <div class="acc-img-container">
                                <img src="Images/Pulsera.jpg" class="acc-img-placeholder" alt="Pulsera" />
                            </div>
                            <div class="p-4 text-center">
                                <h4>Pulsera</h4>
                                <p class="small text-muted">Silicona suave. Ideal para jugar.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card-accessory">
                            <div class="acc-img-container">
                                <img src="Images/Colgante.jpg" class="acc-img-placeholder" alt="Colgante" />
                            </div>
                            <div class="p-4 text-center">
                                <h4>Colgante</h4>
                                <p class="small text-muted">Broche seguro anti-tirones.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card-accessory">
                            <div class="acc-img-container">
                                <img src="Images/Pin.jpg" class="acc-img-placeholder" alt="Pin" />
                            </div>
                            <div class="p-4 text-center">
                                <h4>Pin de Mochila</h4>
                                <p class="small text-muted">Agarre firme para telas.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section id="detalles" class="features-section">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-5 mb-4 mb-lg-0">
                        <img src="Images/Dispositivos.jpg" class="img-fluid rounded-4 shadow" alt="Detalles" />
                    </div>
                    <div class="col-lg-7 ps-lg-5">
                        <h2 class="fw-bold mb-4">Diseñado para niños,<br><span class="text-primary">pensado para padres.</span></h2>
                        <div class="row g-4">
                            <div class="col-6">
                                <div class="d-flex align-items-center">
                                    <div class="feature-icon-circle"><i class="bi bi-heart"></i></div>
                                    <div><strong>Hipoalergénico</strong></div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="d-flex align-items-center">
                                    <div class="feature-icon-circle"><i class="bi bi-droplet"></i></div>
                                    <div><strong>Resistente al Agua</strong></div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="d-flex align-items-center">
                                    <div class="feature-icon-circle"><i class="bi bi-stars"></i></div>
                                    <div><strong>Adaptable</strong></div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="d-flex align-items-center">
                                    <div class="feature-icon-circle"><i class="bi bi-battery-charging"></i></div>
                                    <div><strong>Sin Baterías</strong></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section id="innovacion" class="tech-section">
            <div class="container">
                <div class="text-center mb-5">
                    <h2 class="fw-bold display-6">Innovación que salva vidas</h2>
                    <p class="text-muted">Tecnología accesible para todos.</p>
                </div>
                <div class="row g-4">
                    <div class="col-md-6">
                        <div class="tech-card">
                            <div class="icon-box"><i class="bi bi-qr-code"></i></div>
                            <h3>Código QR Dinámico</h3>
                            <p class="text-muted">Cualquier cámara lo lee. Tú controlas los datos.</p>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="tech-card" style="background: linear-gradient(to bottom right, #f0f8ff, #ffffff);">
                            <div class="icon-box" style="background: rgba(107, 203, 119, 0.15); color: var(--secondary-color);"><i class="bi bi-wifi"></i></div>
                            <h3>NFC Contactless</h3>
                            <p class="text-muted">Acerca el celular y listo. Magia.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section id="proceso" class="process-section">
            <div class="container">
                <div class="text-center mb-5">
                    <h2 class="fw-bold">El Ciclo de la Tranquilidad</h2>
                </div>
                <div class="row justify-content-center align-items-start">
                    <div class="col-md-2 step-card">
                        <div class="step-number">1</div>
                        <div class="step-icon"><i class="bi bi-bag-check-fill"></i></div>
                        <h5>Compra</h5>
                    </div>
                    <div class="col-md-1 d-none d-md-block text-center step-arrow">➝</div>
                    <div class="col-md-2 step-card">
                        <div class="step-number">2</div>
                        <div class="step-icon"><i class="bi bi-link-45deg"></i></div>
                        <h5>Vincula</h5>
                    </div>
                    <div class="col-md-1 d-none d-md-block text-center step-arrow">➝</div>
                    <div class="col-md-2 step-card">
                        <div class="step-number">3</div>
                        <div class="step-icon"><i class="bi bi-phone-vibrate"></i></div>
                        <h5>Graba NFC</h5>
                    </div>
                    <div class="col-md-1 d-none d-md-block text-center step-arrow">➝</div>
                    <div class="col-md-2 step-card">
                        <div class="step-number">4</div>
                        <div class="step-icon"><i class="bi bi-shield-check"></i></div>
                        <h5>Protege</h5>
                    </div>
                    <div class="col-md-1 d-none d-md-block text-center step-arrow">➝</div>
                    <div class="col-md-2 step-card">
                        <div class="step-number">5</div>
                        <div class="step-icon"><i class="bi bi-geo-alt-fill"></i></div>
                        <h5>Rescate</h5>
                    </div>
                </div>
                
                <div class="row mt-5">
                    <div class="col-12">
                        <div class="impact-banner shadow-sm">
                            <i class="bi bi-heart-fill text-danger mb-4 d-block" style="font-size: 4rem; filter: drop-shadow(0 5px 10px rgba(255,0,0,0.2));"></i>
            
                            <h3 class="fw-bold mb-3" style="color: var(--texto-gris);">Paso 5: El Reencuentro</h3>
                            <p class="lead mb-4 mx-auto text-muted" style="max-width: 600px;">
                                Si se pierden, recibes la alerta GPS al instante en tu celular.
                                <br><small>Sin intermediarios. Sin tiempo perdido.</small>
                            </p>
            
                            <a href="Registro.aspx" class="btn btn-primary-custom rounded-pill px-5 py-3 shadow">
                                Comenzar Ahora <i class="bi bi-arrow-right ms-2"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="testimonial-section">
            <div class="container">
                <h2 class="text-center fw-bold mb-5">Historias Reales</h2>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="testimonial-card h-100">
                            <p class="fst-italic">"PinPal me da la paz mental de saber que si mi hijo se pierde, sabrán cómo contactarme."</p>
                            <small class="fw-bold text-primary">- María G., Mamá</small>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="testimonial-card h-100">
                            <p class="fst-italic">"Lo usamos en las excursiones del jardín. Los chicos piensan que es un juguete."</p>
                            <small class="fw-bold text-primary">- Julián R., Profesor</small>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="testimonial-card h-100">
                            <p class="fst-italic">"Sin pilas, sin líos. Funciona perfecto."</p>
                            <small class="fw-bold text-primary">- Sofía L., Usuario</small>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <footer class="footer-pro">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 mb-5 mb-lg-0">
                        <a href="#" class="d-flex align-items-center mb-3 text-decoration-none">
                            <img src="Images/Logo-PinPal.jpg" alt="PinPal Logo" height="50" 
                                 class="rounded-circle border border-2 border-white me-2" />
        
                            <span style="font-family: 'Fredoka', sans-serif; font-size: 2rem; color: white; text-shadow: 2px 2px 0px #0277BD;">
                                PinPal
                            </span>
                        </a>
    
                        <p class="mb-4" style="line-height: 1.6;">
                            Innovación social dedicada a proteger a quienes más quieres. 
                            Tecnología accesible, diseño amigable y paz mental para las familias.
                        </p>
    
                        <div class="d-flex">
                            <a href="#" class="social-btn"><i class="bi bi-instagram"></i></a>
                            <a href="#" class="social-btn"><i class="bi bi-facebook"></i></a>
                            <a href="#" class="social-btn"><i class="bi bi-twitter"></i></a>
                            <a href="#" class="social-btn"><i class="bi bi-youtube"></i></a>
                        </div>
                    </div>

                    <div class="col-6 col-lg-2 offset-lg-1 mb-4">
                        <h5>Producto</h5>
                        <ul>
                            <li><a href="#coleccion">Modelos</a></li>
                            <li><a href="#proceso">Cómo Funciona</a></li>
                            <li><a href="#innovacion">Tecnología</a></li>
                            <li><a href="#">App Móvil</a></li>
                        </ul>
                    </div>

                    <div class="col-6 col-lg-2 mb-4">
                        <h5>Soporte</h5>
                        <ul>
                            <li><a href="#">Centro de Ayuda</a></li>
                            <li><a href="#">Guía de Tallas</a></li>
                            <li><a href="#">Configurar NFC</a></li>
                            <li><a href="#">Contacto</a></li>
                        </ul>
                    </div>

                    <div class="col-lg-3 mb-4">
                        <h5>Contacto</h5>
                        <ul class="list-unstyled">
                            <li class="mb-3"><i class="bi bi-envelope me-2"></i> contacto@pinpal.com</li>
                            <li class="mb-3"><i class="bi bi-telephone me-2"></i> +54 9 381 123-5678</li>
                            <li><i class="bi bi-geo-alt me-2"></i> Tucumán, Argentina</li>
                        </ul>
                    </div>
                </div>

                <div class="footer-bottom text-center text-md-start d-flex flex-column flex-md-row justify-content-between align-items-center">
                    <div class="mb-2 mb-md-0">
                        &copy; 2024 PinPal Inc. Todos los derechos reservados.
                    </div>
                    <div>
                        <a href="#" class="me-3">Privacidad</a>
                        <a href="#" class="me-3">Términos</a>
                        <a href="#">Cookies</a>
                    </div>
                </div>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>