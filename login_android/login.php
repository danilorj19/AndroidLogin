<?php 
include("conexion.php");

// Verificar que sea una petición POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo "error: Método no permitido";
    exit();
}

// Obtener datos del POST
$documento = $_POST['documento'] ?? '';
$clave = $_POST['clave'] ?? '';

// Validar que no estén vacíos
if (empty($documento) || empty($clave)) {
    echo "error: Faltan datos";
    exit();
}

try {
    // Consulta para verificar credenciales usando prepared statements
    $sql = "SELECT * FROM usuario WHERE documento = ? AND clave = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ss", $documento, $clave);
    $stmt->execute();
    $resultado = $stmt->get_result();
    
    if ($resultado->num_rows === 1) {
        // Login exitoso 
        echo "success";
    } else {
        // Credenciales incorrectas
        echo "Credenciales incorrectas";
    }
    
    $stmt->close();
    
} catch (Exception $e) {
    echo "error: " . $e->getMessage();
}

$conn->close();
?>

$conn->close();
?>