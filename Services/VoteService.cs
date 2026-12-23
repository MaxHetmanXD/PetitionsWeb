using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class VoteService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public VoteService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<Vote>> GetAllAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Votes
                .AsNoTracking()
                .Include(v => v.Petition)
                .Include(v => v.User)
                .OrderByDescending(v => v.VoteDate)
                .ToListAsync();
        }

        public async Task<List<Vote>> GetByUserAsync(uint userId)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Votes
                .AsNoTracking()
                .Include(v => v.Petition)
                    .ThenInclude(p => p!.Status)
                .Where(v => v.UserId == userId)
                .OrderByDescending(v => v.VoteDate)
                .ToListAsync();
        }

        public async Task<bool> HasUserVotedAsync(ushort petitionId, uint userId)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Votes.AnyAsync(v => v.PetitionId == petitionId && v.UserId == userId);
        }

        public async Task<(bool Success, string Message)> CastVoteAsync(ushort petitionId, uint userId)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();

            if (await db.Votes.AnyAsync(v => v.PetitionId == petitionId && v.UserId == userId))
                return (false, "Ви вже підписали цю петицію.");

            try
            {
                db.Votes.Add(new Vote
                {
                    PetitionId = petitionId,
                    UserId = userId,
                    VoteDate = DateTime.Now
                });
                await db.SaveChangesAsync();
                return (true, "Ваш голос успішно враховано!");
            }
            catch (DbUpdateException ex)
            {
                var innerMsg = ex.InnerException?.Message ?? ex.Message;
                return (false, $"Не вдалося проголосувати: {innerMsg}");
            }
        }

        public async Task DeleteAsync(uint id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var vote = await db.Votes.FindAsync(id);
            if (vote != null)
            {
                db.Votes.Remove(vote);
                await db.SaveChangesAsync();
            }
        }
    }
}