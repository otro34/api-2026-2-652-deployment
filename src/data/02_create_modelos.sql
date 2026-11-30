-- Script de creación de tabla: modelos
-- Modelo Sequelize: modelo.js

CREATE TABLE IF NOT EXISTS modelos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
