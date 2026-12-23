using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class CategoryService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public CategoryService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<Category>> GetAllAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Categories
                .AsNoTracking()
                .Include(c => c.ParentCategory)
                .OrderBy(c => c.Id)
                .ToListAsync();
        }

        public async Task<Category?> GetByIdAsync(byte id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Categories.AsNoTracking().FirstOrDefaultAsync(c => c.Id == id);
        }

        public async Task CreateAsync(Category category)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            db.Categories.Add(category);
            await db.SaveChangesAsync();
        }

        public async Task UpdateAsync(Category category)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            db.Categories.Update(category);
            await db.SaveChangesAsync();
        }

        public async Task DeleteAsync(byte id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var category = await db.Categories.FindAsync(id);
            if (category != null)
            {
                db.Categories.Remove(category);
                await db.SaveChangesAsync();
            }
        }
    }
}