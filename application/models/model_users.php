<?php 

class Model_Users extends CI_Model {
	public function __construct() {
		parent::__construct();
	}

	public function validate_username($username = null) {
		if($username) {			
			// die($username);
			$sql = "SELECT * FROM (`users`, `teacher`) WHERE `users`.`username` = ? OR `teacher`.`username` = ?";
			$query = $this->db->query($sql, array($username, $username));
			$result = $query->row_array();

			// $this->db->select('*');
			// $this->db->from('users, teacher');
			// $this->db->where('users.username', $username);
			// $this->db->or_where('teacher.username', $username);
			// $query = $this->db->get();
			
			return ($query->num_rows() === 1 ? true : false);			
		}	
		else {
			return false;
		}
	} // /validate username function

	
	public function validate_current_password($password = null, $userId = null) {
		if($password && $userId) {			
			$password = md5($this->input->post('currentPassword'));									

			$sql = "SELECT * FROM (`users`, `teacher`) WHERE `users`.`password` = ? AND `user`.`user_id` = ? OR `teacher.password` = ? AND `teacher`.`teacher_id` = ?";
			$query = $this->db->query($sql, array($password, $userId, $password, $userId));
			$result = $query->row_array();

			// $this->db->select('*');
			// $this->db->from('users, teacher');
			// $this->db->where('users.password', $password);
			// $this->db->where('users.user_id', $userId);
			// $this->db->or_where('teacher.password', $password);
			// $this->db->where('teacher.user_id', $userId);
			// $query = $this->db->get();
			
			return ($query->num_rows() === 1 ? true : false);			
		}	
		else {
			return false;
		}
	} // /validate username function

	public function login($username = null, $password = null) {
		if($username && $password) {
			$select_statement = 'fname, lname, account_type,';
			$sql = "SELECT " . $select_statement . " user_id AS id FROM users WHERE username = ? AND password = ? UNION SELECT  " . $select_statement. " teacher_id AS id FROM teacher WHERE username = ? AND password = ?";
			$query = $this->db->query($sql, array($username, $password, $username, $password));
			$result = $query->row_array();

			return $result;

		}
		else {
			return false;
		}
	}

	public function fetchUserData($userId = null) {
		if($userId) {
			$sql = "SELECT * FROM users WHERE user_id = ?";
			$query = $this->db->query($sql, array($userId));
			return $query->row_array();
		}
	}

	public function updateProfile($userId = null) {
		if($userId) {
			$update_data = array(
				'username' => $this->input->post('username'),
				'fname' => $this->input->post('fname'),
				'lname' => $this->input->post('lname'),
				'email' => $this->input->post('email')
			);

			$this->db->where('user_id', $userId);
			$status = $this->db->update('users', $update_data);
			return ($status == true ? true : false);
		}
	}

	public function changePassword($userId = null) {
		if($userId) {
			$password = md5($this->input->post('newPassword'));
			$update_data = array(
				'password' => $password
			);

			$this->db->where('user_id', $userId);
			$status = $this->db->update('users', $update_data);
			return ($status == true ? true : false);
		}
	}

}