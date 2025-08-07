<?php

class Teacher extends MY_Controller {
	public function __construct() {
		parent::__construct();

		$this->isNotLoggedIn();

		// loading the teacher model
		$this->load->model('model_teacher');

		// loading the form validation library
		$this->load->library('form_validation');		
	}

	/*
	*------------------------------------
	* inserts the teachers information
	* into the database 
	*------------------------------------
	*/
	public function create() {
		$validator = array('success' => false, 'messages' => array());

		$validate_data = array(
			array(
				'field' => 'fname',
				'label' => 'First Name',
				'rules' => 'required'
			),		
			array(
				'field' => 'contact',
				'label' => 'Contact',
				'rules' => 'required'
			),
			array(
				'field' => 'email',
				'label' => 'Email',
				'rules' => 'required'
			),
			array(
				'field' => 'registerDate',
				'label' => 'Register Date',
				'rules' => 'required'
			),
			array(
				'field' => 'jobType',
				'label' => 'Job Type',
				'rules' => 'required'
			)
		);

		$this->form_validation->set_rules($validate_data);
		$this->form_validation->set_error_delimiters('<p class="text-danger">','</p>');

		if($this->form_validation->run() === true) {				
			// $imgUrl = $this->uploadImage();

			$insert_data = array(
				'register_date' => $this->input->post('registerDate'),
				'fname' 		=> $this->input->post('fname'),
				'lname'			=> $this->input->post('lname'),
				'image'			=> 'assets/images/default/default_avatar.png',
				'date_of_birth' => $this->input->post('dob'),
				'age'			=> $this->input->post('age'),
				'contact'		=> $this->input->post('contact'),
				'email'			=> $this->input->post('email'),
				'address'		=> $this->input->post('address'),
				'city'			=> $this->input->post('city'),
				'country'		=> $this->input->post('country'),
				'job_type'		=> $this->input->post('jobType'),
				'nuptk'		=> $this->input->post('nuptk'),
				'username'		=> $this->input->post('nuptk'),
				'password'		=> md5('12345'),
				'gender'		=> $this->input->post('gender')
			);
			$create = $this->model_teacher->create($insert_data);					
			if($create == true) {
				$validator['success'] = true;
				$validator['messages'] = "Successfully added";
			}
			else {
				$validator['success'] = false;
				$validator['messages'] = "Error while inserting the information into the database";
			}			
		} 	
		else {
			$validator['success'] = false;
			foreach ($_POST as $key => $value) {
				$validator['messages'][$key] = form_error($key);
			}			
		} // /else

		echo json_encode($validator);
	}

	/*
	*------------------------------------
	* returns the uploaded image url 
	*------------------------------------
	*/
	public function uploadImage() {
		$type = explode('.', $_FILES['photo']['name']);				
		$type = $type[count($type)-1];		
		$url = 'assets/images/teachers/'.uniqid(rand()).'.'.$type;
		if(in_array($type, array('gif', 'jpg', 'jpeg', 'png', 'JPG', 'GIF', 'JPEG', 'PNG'))) {
			if(is_uploaded_file($_FILES['photo']['tmp_name'])) {			
				if(move_uploaded_file($_FILES['photo']['tmp_name'], $url)) {
					return $url;
				}	else {
					return false;
				}			
			}
		} 
	}

	/*
	*------------------------------------
	* retrieves teacher information 
	*------------------------------------
	*/
	public function fetchTeacherData($teacherId = null) {
		if($teacherId) {
			$result = $this->model_teacher->fetchTeacherData($teacherId);
			$result['dob'] = $result['date_of_birth'];
			$result['registerDate'] = $result['register_date'];
			$result['jobType'] = $result['job_type'];
			unset(
				$result['date_of_birth'],
				$result['job_type'],
				$result['register_date'],
				$result['password']
			);
		}
		else {
			$teacherData = $this->model_teacher->fetchTeacherData();
			$result = array('data' => array());

			foreach ($teacherData as $key => $value) {
				$result['data'][$key] = array(
					'image' => $value['image'],
					'name' => $value['fname'] . ' ' . $value['lname'],
					'age' => $value['age'],
					'contact' => $value['contact'],					
					'email' => $value['email'],
					'id' => $value['teacher_id'],
					'nuptk' => $value['nuptk']
				);			
			} // /foreach
		}			

		echo json_encode($result);
	}


	/*
	*------------------------------------
	* updates teacher information
	*------------------------------------
	*/
	public function updateInfo($teacherId = null) {
		if($teacherId) {
			$validator = array('success' => false, 'messages' => array());

			$validate_data = array(
				array(
					'field' => 'fname',
					'label' => 'First Name',
					'rules' => 'required'
				),		
				array(
					'field' => 'contact',
					'label' => 'Contact',
					'rules' => 'required'
				),
				array(
					'field' => 'email',
					'label' => 'Email',
					'rules' => 'required'
				),
				array(
					'field' => 'registerDate',
					'label' => 'Register Date',
					'rules' => 'required'
				),
				array(
					'field' => 'jobType',
					'label' => 'Job Type',
					'rules' => 'required'
				)
			);

			$this->form_validation->set_rules($validate_data);
			$this->form_validation->set_error_delimiters('<p class="text-danger">','</p>');

			if($this->form_validation->run() === true) {							
				$updateInfo = $this->model_teacher->updateInfo($teacherId);					
				if($updateInfo == true) {
					$validator['success'] = true;
					$validator['messages'] = "Successfully added";
				}
				else {
					$validator['success'] = false;
					$validator['messages'] = "Error while inserting the information into the database";
				}			
			} 	
			else {
				$validator['success'] = false;
				foreach ($_POST as $key => $value) {
					$validator['messages'][$key] = form_error($key);
				}			
			} // /else

			echo json_encode($validator);

		}					
	}

	/*
	*------------------------------------
	* updates teacher photo information
	*------------------------------------
	*/
	public function updatePhoto($teacherId = null) {
		if($teacherId) {
			$validator = array('success' => false, 'messages' => array());

			if(empty($_FILES['editPhoto']['tmp_name'])) {
				$validator['success'] = false;	
				$validator['messages'] = "The Photo Field is required";
			} 
			else {
				$imgUrl = $this->editUploadImage();
				$update = $this->model_teacher->updatePhoto($teacherId, $imgUrl);					

				if($update == true) {
					$validator['success'] = true;	
					$validator['messages'] = "Successfully Updated";	
				}
				else {
					$validator['success'] = false;
					$validator['messages'] = "Error while inserting the information into the database";
				}					
			} // /else
			echo json_encode($validator);
		} // /if
	}

	/*
	*------------------------------------
	* returns the edited image url 
	*------------------------------------
	*/
	public function editUploadImage() {
		$type = explode('.', $_FILES['editPhoto']['name']);				
		$type = $type[count($type)-1];		
		$url = 'assets/images/teachers/'.uniqid(rand()).'.'.$type;
		if(in_array($type, array('gif', 'jpg', 'jpeg', 'png', 'JPG', 'GIF', 'JPEG', 'PNG'))) {
			if(is_uploaded_file($_FILES['editPhoto']['tmp_name'])) {			
				if(move_uploaded_file($_FILES['editPhoto']['tmp_name'], $url)) {
					return $url;
				}	else {
					return false;
				}			
			}
		} 
	}


	/*
	*------------------------------------
	* removes teacher information 
	*------------------------------------
	*/
	public function remove($teacherId = null) {
		$validator = array('success' => false, 'messages' => array());

		if($teacherId) {
			$remove = $this->model_teacher->remove($teacherId);
			if($remove) {
				$validator['success'] = true;
				$validator['messages'] = "Successfully Removed";
			} 
			else {
				$validator['success'] = false;
				$validator['messages'] = "Error while removing the information";	
			} // /else
		} // /if

		echo json_encode($validator);		
	}
}