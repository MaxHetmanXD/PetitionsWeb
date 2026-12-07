using Google.Protobuf.Reflection;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("user")]
    public class User
    {
        [Key]
        public uint Id { get; set; }

        [Required(ErrorMessage = "Введіть ім'я")]
        [StringLength(30)]
        public string Name { get; set; } = string.Empty;

        [Required(ErrorMessage = "Введіть прізвище")]
        [StringLength(30)]
        public string Surname { get; set; } = string.Empty;

        [Required(ErrorMessage = "Введіть Email")]
        [EmailAddress(ErrorMessage = "Некоректний формат Email")]
        [StringLength(50)]
        public string Email { get; set; } = string.Empty;

        [StringLength(100)]
        public string? PhoneNumber { get; set; }

        [Required]
        [StringLength(20)]
        public string Role { get; set; } = "User";

        public DateTime RegistrationDate { get; set; } = DateTime.Now;

        public ICollection<Petition> Petitions { get; set; } = new List<Petition>();
        public ICollection<Vote> Votes { get; set; } = new List<Vote>();
        public ICollection<OfficialResponse> OfficialResponses { get; set; } = new List<OfficialResponse>();
        public ICollection<SystemSetting> SystemSettings { get; set; } = new List<SystemSetting>();

        [NotMapped]
        public string FullName => $"{Surname} {Name}";
    }
}