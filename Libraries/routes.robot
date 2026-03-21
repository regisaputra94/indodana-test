*** Settings ***
## Library
Library             Browser
Library             BuiltIn
Library             String

## Setting Config
Resource            config.robot
Resource            base.robot

## Data
Resource            ../Properties/data.robot

## Page Objects
Resource            ../Pages/Homepage.robot
Resource            ../Pages/RegistrationPage.robot
Resource            ../Pages/LoginPage.robot
