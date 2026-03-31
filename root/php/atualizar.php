<?php
session_start();

if (!isset($_SESSION['rm'])) {
    header("Location: ../index.html");
    exit();
}

include "conecta.php";

$rm = $_SESSION['rm'];
$nome = $_POST['nome'];
$senha = $_POST['senha'];
$curso = $_POST['curso'];
$ano = $_POST['ano'];
$foto = $_FILES['foto'];

if (isset($foto) && $foto['error'] == 0) {

    $buscar = mysqli_query($conexao, "SELECT foto FROM alunos WHERE rm='$rm'");
    $dados = mysqli_fetch_assoc($buscar);

    $nomeArquivo = uniqid() . basename($foto['name']);
    $caminho = "../uploads/" . $nomeArquivo;

    move_uploaded_file($foto['tmp_name'], $caminho);

    $sql = "UPDATE alunos SET nome='$nome',senha='$senha',curso='$curso',ano='$ano',foto='$caminho' WHERE rm='$rm'";
}

if (mysqli_query($conexao, $sql)) {

    echo "Dados atualizados com sucesso!<br><br>";
    echo "<a href='painel.php'>Voltar</a>";
} else {

    echo "Erro ao atualizar: " . mysqli_error($conexao);
}

mysqli_close($conexao);
