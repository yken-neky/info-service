CREATE TABLE info (
    id                      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    latest_version_code     VARCHAR(20) NOT NULL,
    latest_version_name     VARCHAR(20) NOT NULL,
    update_message          TEXT,
    is_update_mandatory     BOOLEAN NOT NULL DEFAULT FALSE,
    global_message          JSON,
    expiration_date         DATE NOT NULL,
    is_expired              BOOLEAN NOT NULL DEFAULT FALSE,
    created_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

