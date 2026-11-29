/* 
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 * Author:  Admin
 * Created: Nov 29, 2026
 */

-- Database Name: StudentProfilesDB
-- Username: none | Password: none

CREATE TABLE PROFILE (
    STUDENTID VARCHAR(20) PRIMARY KEY,
    NAME VARCHAR(100) NOT NULL,
    PROGRAMME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(100) NOT NULL,
    HOBBIES VARCHAR(255),
    INTRODUCTION VARCHAR(500)
);

