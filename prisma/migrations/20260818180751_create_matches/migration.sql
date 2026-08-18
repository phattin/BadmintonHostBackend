-- CreateEnum
CREATE TYPE "MatchStatus" AS ENUM ('PENDING', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "MatchTeam" AS ENUM ('TEAM_A', 'TEAM_B');

-- CreateEnum
CREATE TYPE "MatchParticipantStatus" AS ENUM ('ASSIGNED', 'PLAYING', 'COMPLETED', 'REMOVED');

-- CreateTable
CREATE TABLE "matches" (
    "id" UUID NOT NULL,
    "session_id" UUID NOT NULL,
    "court_id" UUID NOT NULL,
    "match_no" INTEGER NOT NULL,
    "status" "MatchStatus" NOT NULL DEFAULT 'PENDING',

    CONSTRAINT "matches_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "match_participants" (
    "id" UUID NOT NULL,
    "match_id" UUID NOT NULL,
    "participant_id" UUID NOT NULL,
    "team" "MatchTeam" NOT NULL,
    "status" "MatchParticipantStatus" NOT NULL DEFAULT 'ASSIGNED',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "match_participants_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "matches_session_id_status_idx" ON "matches"("session_id", "status");

-- CreateIndex
CREATE INDEX "matches_court_id_status_idx" ON "matches"("court_id", "status");

-- CreateIndex
CREATE UNIQUE INDEX "matches_session_id_match_no_key" ON "matches"("session_id", "match_no");

-- CreateIndex
CREATE INDEX "match_participants_participant_id_status_idx" ON "match_participants"("participant_id", "status");

-- CreateIndex
CREATE UNIQUE INDEX "match_participants_match_id_participant_id_key" ON "match_participants"("match_id", "participant_id");

-- AddForeignKey
ALTER TABLE "matches" ADD CONSTRAINT "matches_session_id_fkey" FOREIGN KEY ("session_id") REFERENCES "sessions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "matches" ADD CONSTRAINT "matches_court_id_fkey" FOREIGN KEY ("court_id") REFERENCES "courts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "match_participants" ADD CONSTRAINT "match_participants_match_id_fkey" FOREIGN KEY ("match_id") REFERENCES "matches"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "match_participants" ADD CONSTRAINT "match_participants_participant_id_fkey" FOREIGN KEY ("participant_id") REFERENCES "participants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
