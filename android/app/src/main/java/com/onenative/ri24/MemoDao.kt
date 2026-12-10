package com.onenative.ri24

import androidx.room.Dao
import androidx.room.Delete
import androidx.room.Insert
import androidx.room.Query
import androidx.room.Update
import kotlinx.coroutines.flow.Flow

@Dao
interface MemoDao {
    @Query("SELECT * FROM memo ORDER BY title")
    fun all(): Flow<List<Memo>>

    @Query("SELECT * FROM memo WHERE pinned = :pinned ORDER BY title DESC")
    suspend fun byPinned(pinned: Boolean): List<Memo>

    @Query("SELECT * FROM memo WHERE id = :id")
    suspend fun find(id: Int): Memo?

    @Insert
    suspend fun add(memo: Memo)

    @Update
    suspend fun update(memo: Memo)

    @Delete
    suspend fun remove(memo: Memo)
}
