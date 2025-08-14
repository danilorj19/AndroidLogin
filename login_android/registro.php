<?php 
include("conexion.php");

// Verificar que sea una petición POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo "error: Método no permitido";
    exit();
}

// Recoger y validar datos del formulario
$nombre = $_POST['nombre'] ?? '';
$apellido = $_POST['apellido'] ?? '';
$documento = $_POST['documento'] ?? '';
$clave = $_POST['clave'] ?? '';
$correo = $_POST['correo'] ?? '';
$rol = $_POST['rol'] ?? '';

// Validar que no estén vacíos
if (empty($nombre) || empty($apellido) || empty($documento) || empty($clave) || empty($correo) || empty($rol)) {
    echo "error: Todos los campos son obligatorios";
    exit();
}

// Validar formato de email básico
if (!filter_var($correo, FILTER_VALIDATE_EMAIL)) {
    echo "error: Formato de correo electrónico inválido";
    exit();
}

// Validar longitud mínima de contraseña
if (strlen($clave) < 6) {
    echo "error: La contraseña debe tener al menos 6 caracteres";
    exit();
}

try {
    // Verificar si el documento ya existe
    $sqlVerificar = "SELECT documento FROM usuario WHERE documento = ?";
    $stmtVerificar = $conn->prepare($sqlVerificar);
    $stmtVerificar->bind_param("s", $documento);
    $stmtVerificar->execute();
    $resultado = $stmtVerificar->get_result();
    
    if ($resultado->num_rows > 0) {
        echo "error: El documento ya está registrado";
        exit();
    }
    
    // Verificar si el correo ya existe
    $sqlVerificarCorreo = "SELECT correo FROM usuario WHERE correo = ?";
    $stmtVerificarCorreo = $conn->prepare($sqlVerificarCorreo);
    $stmtVerificarCorreo->bind_param("s", $correo);
    $stmtVerificarCorreo->execute();
    $resultadoCorreo = $stmtVerificarCorreo->get_result();
    
    if ($resultadoCorreo->num_rows > 0) {
        echo "error: El correo electrónico ya está registrado";
        exit();
    }

    // Insertar en la base de datos usando prepared statements
    $sql = "INSERT INTO usuario (nombre, apellido, documento, clave, correo, rol) VALUES (?, ?, ?, ?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ssssss", $nombre, $apellido, $documento, $clave, $correo, $rol);
    
    if ($stmt->execute()) {
        echo "Registro exitoso";
    } else {
        echo "error: No se pudo completar el registro";
    }
    
    $stmt->close();
    $stmtVerificar->close();
    $stmtVerificarCorreo->close();
    
} catch (Exception $e) {
    echo "error: " . $e->getMessage();
}

$conn->close();
?>