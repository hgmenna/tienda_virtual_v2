<?php 
	
	//define("BASE_URL", "http://localhost/tienda_virtual/");
	//const BASE_URL = "https://abelosh.com/store";
	const BASE_URL = "http://localhost/tienda_virtual";

	//Zona horaria
	date_default_timezone_set('America/Guatemala');

	//Datos de conexión a Base de Datos
	const DB_HOST = "localhost";
	const DB_NAME = "db_tiendavirtual";
	const DB_USER = "root";
	const DB_PASSWORD = "";
	const DB_CHARSET = "utf8";

	//Deliminadores decimal y millar Ej. 24,1989.00
	const SPD = ".";
	const SPM = ",";

	//Simbolo de moneda
	const SMONEY = "$";
	const CURRENCY = "USD";

	//Api PayPal
	//SANDBOX PAYPAL
	const URLPAYPAL = "https://api-m.sandbox.paypal.com";
	const IDCLIENTE = "AQEHvofkGalYLF9NfnM2aNyCzsngucTiI-cwiNYFHbHi7a_98uR0vm1St0Ax0Ma8mHiGDCgb11jnUsR3";
	const SECRET = "EHaQh1Uq10UHtHVhre6C675dxZ7H-oqckbW7K9DdUzYEH5llE0vOWgK4SdG1oZ-4shg0I-2MOp4KeE3E";
	//LIVE PAYPAL
	//const IDCLIENTE = "AWBtVubwv1loCQFkpbwVdxw3GN9v4wj8ieLQPCpm8i8v0iwHSO_wc1_fWPNqldrcrPh1RqQ1bIcZPKWD";
	//const URLPAYPAL = "https://api-m.paypal.com";
	//const SECRET = "ELCYtuxTFft8kEuAhcg8jE7_Bi31BnMd8E4DilpsnnsgXnZRUA8AKiXHwOVSPVu7xFIDZYw_6AjXulyC";

	//Datos envio de correo
	const NOMBRE_REMITENTE = "Tienda Virtual";
	const EMAIL_REMITENTE = "no-reply@hgmsistemas.com";
	const NOMBRE_EMPRESA = "Tienda Virtual HgM Sistemas";
	const WEB_EMPRESA = "www.hgmsistemas.com";

	//Datos Empresa
	const DIRECCION = "Rueda 535 - Rosario - Santa Fe";
	const TELEMPRESA = "(+54) 9 341 598 8191";
	const EMAIL_EMPRESA = "hgmenna@hotmail.com";
	const EMAIL_PEDIDOS = "hgmenna@hotmail.com";

	const CAT_SLIDER = "7,8,9";
	const CAT_BANNER = "10,11,12";


	//Datos para Encriptar / Desencriptar
	const KEY = 'rueda0535';
	const METHODENCRIPT = "AES-128-ECB";

	//Envío
	const COSTOENVIO = 20;

	//Modulos
	const MCLIENTES = 3;
	const MPEDIDOS = 5;

	//Roles
	const RADMINISTRADOR = 1;
	const RCLIENTES = 7;
	
	const STATUS = array('Completo', 'Aprobado', 'Cancelado', 'Reembolsado', 'Pendiente', 'Entregado');
 ?>