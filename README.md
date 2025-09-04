## Database Design

### Clinic Database
In this relational database was designed for clinical environment inorder to showcase the flow of data and to incorporate the Data Defination Language (DDL) of SQL

### Tables 
Database involved 6 Different tables :

1. Details         : All the necessary details of the Patient is captured mainly by administrative dept and a unique Patient_Id is provided.
2. Cardio_dept     : Patient reffered to this dept is provided with unique dept2_Id and test that needs to be performed.
3. Endo_dept       : Patient reffered to this dept is provided with unique dept1_Id and test that needs to be performed.
4. Lab             : Patient's test result is declared based on Patient_Id.
5. Endo_diagnosis  : Patient is identified using dept1Id and then provied with the diagnosis and medication
6. Cardio_Diagnosis: Patient is identified using dept2Id and then provied with the diagnosis and medication

### Views
2 diiferent views named as pharmacy_cardio and pharmacy_endo was created inorder to capture only the relevant information necessary for the pharmacist.

The necessary information involves:  Patient_Id, Patient_Name, deptId, test, test_result, diagnosis, medication.

<img width="997" height="781" alt="image" src="https://github.com/user-attachments/assets/da69efab-b539-4977-86d2-3510b9196d69" />

 
