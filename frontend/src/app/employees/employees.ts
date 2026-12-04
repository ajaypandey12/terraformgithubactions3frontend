
import { Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { EmployeeService, Employee } from '../services/employee';

@Component({
  selector: 'app-employees',
  imports: [FormsModule],
  templateUrl: './employees.html',
  styleUrl: './employees.css'
})
export class Employees {

  employee = {
    id: 0,
    name: '',
    email: '',
    department: ''
  };

  employees: Employee[] = [];

  constructor(private employeeService: EmployeeService) {
    this.loadEmployees();
  }

  loadEmployees() {
    this.employeeService.getEmployees().subscribe({
      next: (data) => {
        this.employees = data;
      },
      error: (error) => {
        console.error('Error loading employees', error);
      }
    });
  }

  addEmployee() {

    const newEmployee: Employee = {
      ...this.employee
    };

    this.employeeService.addEmployee(newEmployee).subscribe({
      next: () => {
        this.employee = {
          id: 0,
          name: '',
          email: '',
          department: ''
        };

        this.loadEmployees();
      },
      error: (error) => {
        console.error('Error adding employee', error);
      }
    });
  }

  deleteEmployee(id: number) {
    this.employeeService.deleteEmployee(id).subscribe({
      next: () => {
        this.loadEmployees();
      },
      error: (error) => {
        console.error('Error deleting employee', error);
      }
    });
  }
}
