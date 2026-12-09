-- create database DB already exists

IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'DB6')
	BEGIN
		CREATE DATABASE DB6
	END