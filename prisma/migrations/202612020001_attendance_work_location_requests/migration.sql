CREATE TABLE "WorkLocationRequest" (
    "id" TEXT PRIMARY KEY,
    "organizationId" TEXT NOT NULL DEFAULT current_setting('app.organization_id', true),
    "employeeId" TEXT NOT NULL,
    "location" JSONB NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'Pending',
    "comment" TEXT,
    "reviewedBy" TEXT,
    "reviewedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "WorkLocationRequest_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "Organization"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "WorkLocationRequest_employeeId_organizationId_fkey" FOREIGN KEY ("employeeId", "organizationId") REFERENCES "Employee"("id", "organizationId") ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE INDEX "WorkLocationRequest_organizationId_status_createdAt_id_idx"
    ON "WorkLocationRequest" ("organizationId", "status", "createdAt", "id");
CREATE INDEX "WorkLocationRequest_organizationId_employeeId_createdAt_id_idx"
    ON "WorkLocationRequest" ("organizationId", "employeeId", "createdAt", "id");
CREATE UNIQUE INDEX "WorkLocationRequest_one_pending_per_employee"
    ON "WorkLocationRequest" ("organizationId", "employeeId") WHERE "status" = 'Pending';
CREATE INDEX "Audit_attendance_evidence_idx" ON "Audit" ("organizationId", "entityId", "action");
