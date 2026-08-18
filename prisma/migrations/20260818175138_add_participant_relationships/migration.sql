-- CreateEnum
CREATE TYPE "ParticipantRelationshipType" AS ENUM ('PREFER_TO_PLAY_WITH', 'AVOID_PLAYING_WITH');

-- CreateTable
CREATE TABLE "participant_relationships" (
    "id" UUID NOT NULL,
    "player_a_id" UUID NOT NULL,
    "player_b_id" UUID NOT NULL,
    "relationship" "ParticipantRelationshipType" NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "participant_relationships_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "participant_relationships_player_a_id_idx" ON "participant_relationships"("player_a_id");

-- CreateIndex
CREATE INDEX "participant_relationships_player_b_id_idx" ON "participant_relationships"("player_b_id");

-- CreateIndex
CREATE UNIQUE INDEX "participant_relationships_player_a_id_player_b_id_key" ON "participant_relationships"("player_a_id", "player_b_id");

-- AddForeignKey
ALTER TABLE "participant_relationships" ADD CONSTRAINT "participant_relationships_player_a_id_fkey" FOREIGN KEY ("player_a_id") REFERENCES "participants"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "participant_relationships" ADD CONSTRAINT "participant_relationships_player_b_id_fkey" FOREIGN KEY ("player_b_id") REFERENCES "participants"("id") ON DELETE CASCADE ON UPDATE CASCADE;
