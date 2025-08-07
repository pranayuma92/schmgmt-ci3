<?php
defined('BASEPATH') OR exit('No direct script access allowed');
/*
|--------------------------------------------------------------------------
| References to all AJAX controllers' methods or the controller itself
|--------------------------------------------------------------------------
|
| Key: controller name
| Possible values:
| - array: method name as key and boolean as value (TRUE => IS_AJAX)
| - boolean: TRUE if all the controller's methods are for AJAX requests
|
*/

$config['teacher'] = TRUE;
$config['student'] = TRUE;
$config['section'] = TRUE;
$config['classes'] = TRUE;
$config['users'] = [
  'login' => TRUE,
  'validate_username' => TRUE,
  'updateProfile' => TRUE,
  'changePassword' => TRUE,
  'validate_current_password' => TRUE,
];