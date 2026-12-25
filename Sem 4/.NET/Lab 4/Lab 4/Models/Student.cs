namespace Lab_4.Models
{
    public class Student
    {
        public int Id { get; set; }

        public string Name { get; set; }

        public List<Subject> Subjects { get; set; }
    }
}
