package ai.a2i2.conductor.effrtdemoandroid.persistence

import androidx.room.Database
import androidx.room.RoomDatabase
import androidx.room.TypeConverters
import androidx.room.migration.Migration
import androidx.sqlite.db.SupportSQLiteDatabase

@Database(
    entities = [PracticeTaskAttempt::class, TaskAttempt::class],
    version = 2,
    exportSchema = false
)
@TypeConverters(Converters::class)
abstract class AppDatabase : RoomDatabase() {
    abstract fun practiceTaskAttemptDao(): PracticeTaskAttemptDao
    abstract fun taskAttemptDao(): TaskAttemptDto

    companion object {
        // v2 adds the route choice to practice attempts. The column is nullable, so existing rows are kept with a null choice.
        val MIGRATION_1_2 = object : Migration(1, 2) {
            override fun migrate(db: SupportSQLiteDatabase) {
                db.execSQL("ALTER TABLE `practice_trial_events` ADD COLUMN `choice` TEXT")
            }
        }
    }
}
