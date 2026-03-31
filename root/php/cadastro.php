<?php
include "conecta.php";

$nome = $_POST['nome'];
$rm = $_POST['rm'];
$senha = $_POST['senha'];
$curso = $_POST['curso'];
$ano = $_POST['ano'];
$foto = $_FILES['foto'];

$sql_verifica = "SELECT * FROM alunos WHERE rm='$rm'";
$resultado = mysqli_query($conexao, $sql_verifica);

$nomeArquivo = uniqid() . $foto['name'];
$caminho = "../uploads/" . $nomeArquivo;

move_uploaded_file($foto['tmp_name'], $caminho);

if (mysqli_num_rows($resultado) > 0) {

    echo "Este RM ja esta cadastrado.<br><br>";
    echo "<a href='../cadastro.html'>Voltar</a>";
} else {
    $sql = "INSERT INTO alunos (nome, rm, senha, curso, ano, foto)
    VALUES ('$nome','$rm','$senha','$curso','$ano','$caminho')";
    if (mysqli_query($conexao, $sql)) {
        echo "Cadastro realizado com sucesso!";
        echo "<p><a href='../index.html'>Voltar</a></p>";
    } else {
        echo "Erro ao cadastrar: " . mysqli_error($conexao);
        echo "<p><a href='../index.html'>Voltar</a></p>";
    }
}
