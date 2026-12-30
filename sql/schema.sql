-- Hotel Property Management System (PMS) & Channel Manager API Spec
CREATE TABLE RoomInventorySnapshot (
  SnapshotDate DATE NOT NULL,
  RoomTypeCode VARCHAR(16) NOT NULL,
  AvailableUnits INT NOT NULL,
  PRIMARY KEY (SnapshotDate, RoomTypeCode)
);
