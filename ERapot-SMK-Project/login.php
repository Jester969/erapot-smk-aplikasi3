<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST');
header('Access-Control-Allow-Headers: Content-Type');

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "db_erapot_smk";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die(json_encode(array("success" => false, "message" => "Koneksi gagal")));
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    
    $nama = $conn->real_escape_string($input['nama_lengkap']);
    $pass = $conn->real_escape_string($input['password']);
    
    $sql = "SELECT * FROM tbl_siswa WHERE nama_lengkap = '$nama' AND password = '$pass'";
    $result = $conn->query($sql);
    
    if ($result->num_rows > 0) {
        $row = $result->fetch_assoc();
        echo json_encode(array(
            "success" => true,
            "message" => "Login berhasil",
            "data" => $row
        ));
    } else {
        echo json_encode(array(
            "success" => false,
            "message" => "Nama atau password salah"
        ));
    }
}

$conn->close();
?>