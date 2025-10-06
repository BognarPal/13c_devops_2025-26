# Vicc generáló weboldal

## Telepítési leírás

Az alkalmazás PHP-ban készült, a javasolt futtatási környezet apache webszerveren PHP kiegészítéssel. A PHP-hoz telepíteni kell a mysqli modult.
Az alkalmazás egy *index.php* állományból áll.

Az alkalmazás a vicceket és a vicc kategóriákat MariaDB vagy MySQL adatbázisból olvassa. Az adatbázis létrehozásához szükséges script: *create-db.sql*.

**FONTOS**: A fejlesztők az alkalmazást a PHP 8.2 verzióra írták

Az adatbázis hozzáférés beállításához az alábbi környezeti változók használhatók
- DB_HOST
- DB_USER
- DB_PASS
- DB_NAME

Vagy szükség esetén az index.php állomány 3-6 sorát is lehet módosítani.
