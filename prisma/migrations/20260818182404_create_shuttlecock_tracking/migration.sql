-- CreateTable
CREATE TABLE "shuttlecocks" (
    "id" UUID NOT NULL,
    "host_id" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "price_per_unit" DECIMAL(12,2) NOT NULL,
    "is_deleted" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "shuttlecocks_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "session_shuttle_usages" (
    "id" UUID NOT NULL,
    "session_id" UUID NOT NULL,
    "shuttlecock_id" UUID NOT NULL,
    "quantity" INTEGER NOT NULL,
    "total_money" DECIMAL(12,2) NOT NULL,

    CONSTRAINT "session_shuttle_usages_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "shuttlecocks_host_id_is_deleted_idx" ON "shuttlecocks"("host_id", "is_deleted");

-- CreateIndex
CREATE INDEX "session_shuttle_usages_session_id_idx" ON "session_shuttle_usages"("session_id");

-- CreateIndex
CREATE INDEX "session_shuttle_usages_shuttlecock_id_idx" ON "session_shuttle_usages"("shuttlecock_id");

-- CreateIndex
CREATE UNIQUE INDEX "session_shuttle_usages_session_id_shuttlecock_id_key" ON "session_shuttle_usages"("session_id", "shuttlecock_id");

-- AddForeignKey
ALTER TABLE "shuttlecocks" ADD CONSTRAINT "shuttlecocks_host_id_fkey" FOREIGN KEY ("host_id") REFERENCES "hosts"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session_shuttle_usages" ADD CONSTRAINT "session_shuttle_usages_session_id_fkey" FOREIGN KEY ("session_id") REFERENCES "sessions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session_shuttle_usages" ADD CONSTRAINT "session_shuttle_usages_shuttlecock_id_fkey" FOREIGN KEY ("shuttlecock_id") REFERENCES "shuttlecocks"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
