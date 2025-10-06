<?php
// ---- Adatbázis kapcsolat ----
$servername = getenv('DB_HOST') ?: 'localhost';
$username = getenv('DB_USER') ?: 'root';
$password = getenv('DB_PASS') ?: '';
$dbname = getenv('DB_NAME') ?: 'jokesdb';

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die("Adatbázis hiba: " . $conn->connect_error);
}

// ---- Logika ----
$joke = null;
$categories = [];

// Kategóriák lekérése a dropdownhoz
$result = $conn->query("SELECT id, name FROM Category ORDER BY name");
while ($row = $result->fetch_assoc()) {
    $categories[] = $row;
}

// Ha a felhasználó kért viccet
if (isset($_POST['category'])) {
    $categoryId = (int)$_POST['category'];
    $sql = "SELECT text FROM Joke WHERE categoryId = $categoryId ORDER BY RAND() LIMIT 1";
    $res = $conn->query($sql);
    if ($res && $res->num_rows > 0) {
        $joke = $res->fetch_assoc()['text'];
    } else {
        $joke = "Ebben a kategóriában még nincsenek viccek.";
    }
}

$conn->close();
?>

<!DOCTYPE html>
<html lang="hu">
<head>
    <meta charset="UTF-8">
    <title>Viccek minden napra</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f8ff;
            text-align: center;
            padding-top: 60px;
        }
        h1 {
            color: #2c3e50;
        }
        form, .joke-box {
            background: white;
            display: inline-block;
            padding: 20px 40px;
            border-radius: 12px;
            box-shadow: 0 0 10px #ccc;
            margin-top: 20px;
        }
        select, button {
            padding: 8px 16px;
            margin-top: 10px;
            border-radius: 8px;
            border: 1px solid #888;
            font-size: 16px;
        }
        button {
            background-color: #3498db;
            color: white;
            cursor: pointer;
        }
        button:hover {
            background-color: #2980b9;
        }
        .joke {
            font-size: 18px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<h1>Viccek minden napra</h1>

<?php if ($joke === null): ?>
    <form method="POST">
        <label for="category">Válassz kategóriát:</label><br>
        <select name="category" id="category" required>
            <option value="">-- válassz --</option>
            <?php foreach ($categories as $cat): ?>
                <option value="<?= $cat['id'] ?>"><?= htmlspecialchars($cat['name']) ?></option>
            <?php endforeach; ?>
        </select><br>
        <button type="submit">Kérem a viccet</button>
    </form>
<?php else: ?>
    <div class="joke-box">
        <div class="joke"><?= nl2br(htmlspecialchars($joke)) ?></div>
        <form method="GET">
            <button type="submit">Kérem még viccet</button>
        </form>
    </div>
<?php endif; ?>

</body>
</html>
