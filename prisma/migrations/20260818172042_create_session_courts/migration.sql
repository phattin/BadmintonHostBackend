-- CreateTable
CREATE TABLE "session_courts" (
    "session_id" UUID NOT NULL,
    "court_id" UUID NOT NULL,
    "time_start" TIMESTAMPTZ(6) NOT NULL,
    "time_end" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "session_courts_pkey" PRIMARY KEY ("session_id","court_id")
);

-- CreateIndex
CREATE INDEX "session_courts_court_id_time_start_time_end_idx" ON "session_courts"("court_id", "time_start", "time_end");

-- AddForeignKey
ALTER TABLE "session_courts" ADD CONSTRAINT "session_courts_session_id_fkey" FOREIGN KEY ("session_id") REFERENCES "sessions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session_courts" ADD CONSTRAINT "session_courts_court_id_fkey" FOREIGN KEY ("court_id") REFERENCES "courts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
