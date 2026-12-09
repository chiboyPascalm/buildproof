package registry

import (
	"testing"
	"chain/runtime"
	"chain/runtime/unsafe"
)

func TestValidDigest(t *testing.T) {
	good := "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
	if !validDigest(good) {
		t.Fatal("expected valid SHA-256 digest to pass")
	}
	if validDigest("not-a-digest") {
		t.Fatal("expected malformed digest to fail")
	}
	if validDigest(good + "0") {
		t.Fatal("expected oversized digest to fail")
	}
}

func TestAddWorkCapturesSigner(t *testing.T) {
	creator := address("g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5")
	testing.SetOriginCaller(creator)
	testing.SetRealm(testing.NewUserRealm(creator))

	before := RecordCount()
	id := AddWork(cross(runtime.CurrentRealm()), "My first work", "https://example.com/work", "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef")
	if id != before+1 {
		t.Fatalf("expected next work ID %d, got %d", before+1, id)
	}

	record := GetRecord(id)
	if record.Creator != string(unsafe.OriginCaller()) {
		t.Fatal("creator must match the originating signer")
	}
	if record.Version != 1 {
		t.Fatalf("expected version 1, got %d", record.Version)
	}
}

func TestCreatorCanAppendVersion(t *testing.T) {
	creator := address("g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5")
	testing.SetOriginCaller(creator)
	testing.SetRealm(testing.NewUserRealm(creator))

	id := AddWork(cross(runtime.CurrentRealm()), "Versioned work", "https://example.com/v1", "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa")
	version := AddVersion(cross(runtime.CurrentRealm()), id, "https://example.com/v2", "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb")
	if version != 2 {
		t.Fatalf("expected version 2, got %d", version)
	}
	if GetRecord(id).Version != 1 {
		t.Fatal("first version must remain unchanged")
	}
	if GetRecord(RecordCount()).Version != 2 {
		t.Fatal("second version must be appended")
	}
}
