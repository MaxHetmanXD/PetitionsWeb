using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class UserService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public UserService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<User>> GetAllAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Users.AsNoTracking().OrderBy(u => u.Id).ToListAsync();
        }

        public async Task<User?> GetByIdAsync(uint id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Users.AsNoTracking().FirstOrDefaultAsync(u => u.Id == id);
        }

        public async Task CreateAsync(User user)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            user.RegistrationDate = DateTime.Now;
            db.Users.Add(user);
            await db.SaveChangesAsync();
        }

        public async Task UpdateAsync(User user)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            db.Users.Update(user);
            await db.SaveChangesAsync();
        }

        public async Task DeleteAsync(uint id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var user = await db.Users.FindAsync(id);
            if (user != null)
            {
                db.Users.Remove(user);
                await db.SaveChangesAsync();
            }
        }
    }
}