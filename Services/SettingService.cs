using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class SettingService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public SettingService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<SystemSetting>> GetAllAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.SystemSettings
                .AsNoTracking()
                .Include(s => s.Admin)
                .OrderByDescending(s => s.Id)
                .ToListAsync();
        }

        public async Task<SystemSetting?> GetByIdAsync(byte id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.SystemSettings.AsNoTracking().FirstOrDefaultAsync(s => s.Id == id);
        }

        public async Task<SystemSetting?> GetLatestAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.SystemSettings
                .AsNoTracking()
                .OrderByDescending(s => s.UpdatedAt)
                .FirstOrDefaultAsync();
        }

        public async Task CreateAsync(SystemSetting setting)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            setting.UpdatedAt = DateTime.Now;
            db.SystemSettings.Add(setting);
            await db.SaveChangesAsync();
        }

        public async Task UpdateAsync(SystemSetting setting)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            setting.UpdatedAt = DateTime.Now;
            db.SystemSettings.Update(setting);
            await db.SaveChangesAsync();
        }

        public async Task DeleteAsync(byte id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var setting = await db.SystemSettings.FindAsync(id);
            if (setting != null)
            {
                db.SystemSettings.Remove(setting);
                await db.SaveChangesAsync();
            }
        }
    }
}