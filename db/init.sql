-- Dijalankan otomatis oleh container MariaDB HANYA saat volume data masih kosong (pertama kali).
-- Database `webdailyjournal` sudah dibuat lewat MARIADB_DATABASE di docker-compose.yml.
USE webdailyjournal;

CREATE TABLE IF NOT EXISTS `user` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL,
  `password` TEXT NOT NULL,
  `foto` TEXT NULL,
  PRIMARY KEY (`id`)
);

-- username: admin, password: 123456 (disimpan sebagai md5)
INSERT INTO `user` (`username`, `password`) VALUES ('admin', MD5('123456'));
