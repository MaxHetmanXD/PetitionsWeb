using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class AuthService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public AuthService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public User? CurrentUser { get; private set; }
        public bool IsAuthenticated => CurrentUser != null;
        public bool IsAdmin => CurrentUser?.Role.Equals("Admin", StringComparison.OrdinalIgnoreCase) == true;

        public event Action? OnAuthStateChanged;

        public async Task<(bool Success, string ErrorMessage)> LoginAsync(string email, string phoneNumber)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var normalizedEmail = email.Trim().ToLower();
            var normalizedPhone = phoneNumber.Trim();

            var user = await db.Users
                .AsNoTracking()
                .FirstOrDefaultAsync(u => u.Email.ToLower() == normalizedEmail && u.PhoneNumber == normalizedPhone);

            if (user == null)
                return (false, "Невірний Email або номер телефону.");

            CurrentUser = user;
            OnAuthStateChanged?.Invoke();
            return (true, string.Empty);
        }

        public async Task<(bool Success, string ErrorMessage)> RegisterAsync(User newUser)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var normalizedEmail = newUser.Email.Trim().ToLower();

            if (await db.Users.AnyAsync(u => u.Email.ToLower() == normalizedEmail))
                return (false, "Користувач із таким Email уже зареєстрований.");

            newUser.Email = newUser.Email.Trim();
            newUser.Role = "User";
            newUser.RegistrationDate = DateTime.Now;

            db.Users.Add(newUser);
            await db.SaveChangesAsync();

            CurrentUser = newUser;
            OnAuthStateChanged?.Invoke();
            return (true, string.Empty);
        }

        public void Logout()
        {
            CurrentUser = null;
            OnAuthStateChanged?.Invoke();
        }
    }
}