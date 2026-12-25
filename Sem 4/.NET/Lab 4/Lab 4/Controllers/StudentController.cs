using Lab_4.Models;
//using Lab4.Models;
using Microsoft.AspNetCore.Mvc;

namespace Lab4.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class StudentController : ControllerBase
    {
        static List<Student> students = new()
        {
            new Student()
            {
                Id = 1,
                Name = "Arjun",
                Subjects = new List<Subject>
                {
                    new Subject { SubjectId = 1, SubjectName = "DBMS-I", Marks = 98 },
                    new Subject { SubjectId = 2, SubjectName = "DBMS-II", Marks = 98 }
                }
            }
        };

        
        [HttpGet]
        public IActionResult GetAllStudent()
        {
            return Ok(students);
        }

        
        [HttpGet("{id}")]
        public IActionResult GetStudentById(int id)
        {
            var student = students.FirstOrDefault(s => s.Id == id);

            if (student == null)
            {
                return NotFound("Student not found");
            }

            return Ok(student);
        }

       
        [HttpPost]
        public IActionResult AddStudent(Student student)
        {
            var existingStudent = students.FirstOrDefault(s => s.Id == student.Id);

            if (existingStudent != null)
            {
                return BadRequest("Student with this ID already exists");
            }

            students.Add(student);

            return CreatedAtAction(
                nameof(GetStudentById),
                new { id = student.Id },
                student
            );
        }

        
        [HttpPut("{id}")]
        public IActionResult UpdateStudent(int id, Student updatedStudent)
        {
            var student = students.FirstOrDefault(s => s.Id == id);

            if (student == null)
            {
                return NotFound("Student not found");
            }

            student.Name = updatedStudent.Name;

            return Ok(student);
        }

        
        [HttpDelete("{id}")]
        public IActionResult DeleteStudent(int id)
        {
            var student = students.FirstOrDefault(s => s.Id == id);

            if (student == null)
            {
                return NotFound("Student not found");
            }

            students.Remove(student);

            return Ok("Student deleted successfully");
        }

        [HttpGet("{id}/subjects")]
        public IActionResult GetStudentSubjects(int id)
        {
            var student = students.Find(s => s.Id == id);

            if (student == null)
            {
                return NotFound("Student not found");
            }

            return Ok(student.Subjects);
        }

        [HttpPost("{id}/subjects")]
        public IActionResult AddStudentSubject(int id, Subject subject)
        {
            var student = students.Find(s => s.Id == id);

            if (student == null)
            {
                return NotFound("Student not found");
            }

            student.Subjects.Add(subject);

            return Ok(student.Subjects);
        }

        [HttpPut("{id}/subjects/{subjectId}")]
        public IActionResult UpdateStudentSubject(int id, int subjectId, Subject updatedSubject)
        {
            var student = students.Find(s => s.Id == id);

            if (student == null)
            {
                return NotFound("Student not found");
            }

            var subject = student.Subjects.Find(s => s.SubjectId == subjectId);

            if (subject == null)
            {
                return NotFound("Subject not found");
            }

            subject.SubjectName = updatedSubject.SubjectName;
            subject.Marks = updatedSubject.Marks;

            return Ok(student.Subjects);
        }

        [HttpDelete("{id}/subjects/{subjectId}")]
        public IActionResult DeleteSubject(int id,int subjectId)
        {
            var student = students.Find(s => s.Id == id);
            if (student == null)
            {
                return NotFound("Student not found");
            }
            var subject = student.Subjects.Find(s => s.SubjectId == subjectId);
            if (subject == null)
            {
                return NotFound("Subject not found");
            }
            student.Subjects.Remove(subject);
            return Ok(student.Subjects);    
        }
    }
}