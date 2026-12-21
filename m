Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874423;
	b=ZAhNpBEOH2a+9y50SA55xMdM0ocxQ63Wx/8F8IuAaJfP0qF0+zkAzf8t0pdFNB0GCOE/
	 cq+OUrvJvHxvnik7RBCTRrbDKBMWfSXlyNKyA1nFwoEt2eA+3U5rwlN+pSx+gy3GWHZiV
	 VG5kiGvHlZLgETV+LwzYYkmV9BFkLWHgjzava1qBxZCaJFFJPjbOQmtPTrqmWbZ0+AuXb
	 NEQbJ6B58+46y7DdjUbeCrtlgGyHaI2sQtPRo60Y/UDRMgxdf/M/NW/P4EDzUi5WDFk+X
	 py+7u9EgtICm1ChbfHoE8Urv00e33vkW5fLtgGiiqyjrP8CKAe7FsoHkPSoG9B71Yow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=x/kshIR1/5aGNnEfnD/4V0h86XspFFeqbHI1NnZlS0E=;
	b=sfuq8orX9A6gv6Er1lvqtiLZtJ3lj7zQ0AbX8GfnRsyq3uhrZTfpEHcgrRX9s3z6ZiBk
	 TCkrQkPDNeAWDXmmgNMTGawb5NPdQCLM8vcirutAsyDXHKy5t6GVUKdPUHO5jTO0AlL0O
	 WDVXweks5xUJtasu8kwBK/bIydiZlmV5vRRWeZz4os3QYhg1TQKfcPA4SRp0UY6Velsd7
	 kB39WLXu8Utw8oh/D1U6yaqgoLGXwgwXsF8hW+of3HZ8uuXAycQAKgRTlQ4JaTsk2+rHZ
	 /MHzl8AXfrcJ+Tf36sP1351EgyJaiYKSLCEEcJ8GpyPpjSA7unE7F3N8Fy56aHEWiJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTZVRBCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3771B607D6CB;
	Mon, 21 Dec 2026 17:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTZVRBCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C331F000DA;
	Mon, 21 Dec 2026 17:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874422;
	bh=x/kshIR1/5aGNnEfnD/4V0h86XspFFeqbHI1NnZlS0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTZVRBCvbbavwOBGF32QQoCSvdwXajk3E3IZmOANvxd3i9Bxqu7nScgR3E9oYQ2OO
	 WmKSluwgf0EmxAPRrIkVA+hkRGqUP5tzfMeryKNAX56GyCdYcqCBYSRSaPUtTk0KZY
	 hLgTj8F01P5v6Tv9KjClUzLccOYQ4G20WJizmZyzHjNzbdhliaB3vMg9m2DEbPAv18
	 AU7usdHJVqJOJTRcYB3g8Xlv0tuJKp+smQYb8zKGlwvyLXbDnK0HGYcG7IzXlUbiHx
	 YhTfdn/w/AfgKQ/EKF2PJnEzmpf8e4wlZuWZbvsfdyFujFGQcPZKu4ltYNEapG9/h0
	 b/jLyZUOoXB8Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Omar Alzand <omaribrahimfadel@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Micron 2200
Date: Mon, 21 Dec 2026 11:59:28 -0500
Message-ID: <20261221171316.1184659-653-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Omar Alzand <omaribrahimfadel@gmail.com>

[ Upstream commit 13af0fe8022a9cf906af214600e885f3bf9e9676 ]

The Micron 2200 (1344:5410) corrupts the last page of reads of exactly
33 pages (132 KiB).  Such a read uses a 32-entry PRP list, which exactly
fills a 256-byte small-pool descriptor, and the final page is dropped
while the read still returns success.  On btrfs this appears as
intermittent "csum failed" read errors that succeed on retry.

A raw-device test (eight O_DIRECT readers of N pages into a 0xAA-filled
buffer, plus mixed-size background load) isolates it to 33-page reads:

  pages   reads    bad pages
     32   23515    0
     33   17715    1001   (all at page 33, ~5.65%)
     34   13735    0

Booting with nvme.quirks=1344:5410:dmapool_align_512 eliminates it
(133280 reads at 33 pages, 0 bad) and clears the btrfs checksum errors.
Splitting the read via max_sectors_kb=128 also avoids it; writes are
unaffected.  This is the same quirk the Micron 4100AT needed.

Verified through the nvme.quirks module parameter on a single 2200V
(Micron_2200V_MTFDHBA512TCK, firmware P1MA0V4); this adds the equivalent
id_table entry.

Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Omar Alzand <omaribrahimfadel@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Micron 2200 entry is a two-line hardware quirk for silent read
corruption, and the quirk it uses is already in this 7.3.6 tree. It
should be backported here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [nvme-pci] [add] an existing DMA-pool alignment
quirk for PCI ID 1344:5410 (Micron 2200). The verb is “add”, but the
object is a device quirk, not a feature.

**Step 1.2.** Tags on upstream commit
`13af0fe8022a9cf906af214600e885f3bf9e9676`:

- Suggested-by: Christoph Hellwig `<hch@lst.de>` (NVMe maintainer)
- Signed-off-by: Omar Alzand `<omaribrahimfadel@gmail.com>`
- Reviewed-by: Christoph Hellwig `<hch@lst.de>`
- Signed-off-by: Keith Busch `<kbusch@kernel.org>` (NVMe maintainer,
  committer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable tag. That
  absence is expected for this review and is not a negative signal.
- The local autosel copy adds an upstream-commit marker and `Signed-off-
  by: Sasha Levin`. Those are pipeline markers and are ignored.

**Step 1.3.** Record: The Micron 2200 (1344:5410) drops the last page of
reads of exactly 33 pages (132 KiB) and still returns success. A 33-page
read builds a 32-entry PRP list that exactly fills a 256-byte small-pool
descriptor. On btrfs this shows up as intermittent `csum failed` errors
that succeed on retry. A raw `O_DIRECT` test (eight readers plus mixed
background I/O) saw 1001 bad pages out of 17715 reads at 33 pages
(~5.65%), every bad page at page 33, and zero bad pages at 32 and 34.
`nvme.quirks=1344:5410:dmapool_align_512` cleared it (133280 reads, 0
bad) and cleared the btrfs errors. `max_sectors_kb=128` also avoids it.
Writes are unaffected. Verified on one 2200V
(`Micron_2200V_MTFDHBA512TCK`, firmware `P1MA0V4`). No kernel version
range is stated.

**Step 1.4.** Record: This is not a hidden bug fix. It is an explicit
hardware-quirk entry for a measured data-corruption bug.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/nvme/host/pci.c`, two lines
inserted in `nvme_id_table[]`. No other functions change. Scope: single-
file device-ID quirk.

**Step 2.2.** Record: Before, 1344:5410 matches only the generic NVMe
class entry at the end of the table and gets no device quirk. After, it
matches `PCI_DEVICE(0x1344, 0x5410)` with
`NVME_QUIRK_DMAPOOL_ALIGN_512`, placed between 1344:5407 and 1344:6001.
Affected path: probe of that PCI ID, then small descriptor-pool
creation.

**Step 2.3.** Record: Hardware quirk. Category (h).
`nvme_pci_alloc_dev()` takes `id->driver_data` as the quirk mask (v7.3.6
`pci.c` around the `quirks = id->driver_data` assignment).
`nvme_setup_descriptor_pools()` already does:

```612:616:drivers/nvme/host/pci.c
        if (dev->ctrl.quirks & NVME_QUIRK_DMAPOOL_ALIGN_512)
                small_align = 512;

        pools->small = dma_pool_create_node("nvme descriptor small",
dev->dev,
                        NVME_SMALL_POOL_SIZE, small_align, 0,
numa_node);
```

`NVME_SMALL_POOL_SIZE` is 256. `mm/dmapool.c` then does `size =
ALIGN(size, align)`, so the small pool blocks become 512 bytes. A
33-page read puts the first page in PRP1 and the remaining 32 entries
(`32 * 8 = 256` bytes) in the small pool (`DIV_ROUND_UP` check against
`NVME_SMALL_POOL_SIZE / sizeof(__le64)` in `nvme_setup_prp`). That is
the full 256-byte block the commit describes. The same flag is already
used in this tree for the Micron 4100AT (1344:6004) and the KIOXIA XG10d
(1e0f:0032).

**Step 2.4.** Record: Obviously correct and minimal. Other PCI IDs are
unchanged. Regression risk is limited to this device using 512-byte
small descriptors instead of 256-byte ones, which is the behavior
already shipped here for two other controllers. No new quirk bit, no
API, no locking change.

## Phase 3: Git history

**Step 3.1.** Record: The pool behavior this quirk relies on came from
`ebefac5647968` (“nvme-pci: 512 byte aligned dma pool segment quirk”,
December 2024). That commit is an ancestor of v7.3.6. It documents the
same class of bug: a controller treats a PRP entry that lands on the end
of the small-pool block as a list link and corrupts data. `dma_pool`
alignment was the fix, at the cost of 256 bytes of padding per small
block.

**Step 3.2.** Record: There is no Fixes: tag. The bug is device errata
against the long-standing 256-byte small pool, not a recent regression.
The same flag was then bound to real devices that are in v7.3.6:
`c72f9f7bd23c9` (Micron 4100AT; that commit itself carries `Cc: stable`
for 6.4.x) and `f333182e88810` (KIOXIA XG10d).

**Step 3.3.** Record: Recent `pci.c` history on this branch is mostly
other quirk-table entries. This change does not depend on them. It is a
one-patch series (the resend says “No changes” from the 7 Nov copy).
Upstream is `13af0fe8022a`, committed by Keith Busch on 8 Dec 2026. It
is not an ancestor of v7.3.6 (`git merge-base --is-ancestor` exit 1).
v7.3.6 has no `0x5410` entry in `drivers/nvme/host/pci.c`.

**Step 3.4.** Record: Omar Alzand has no earlier NVMe commits in v7.3.6.
The patch was suggested and reviewed by Christoph Hellwig and applied by
Keith Busch. Both are listed as maintainers of `NVM EXPRESS DRIVER` in
`MAINTAINERS`.

**Step 3.5.** Record: No prerequisite commit is required.
`NVME_QUIRK_DMAPOOL_ALIGN_512` and its `dmapool_align_512` module-
parameter name already exist in v7.3.6 `drivers/nvme/host/nvme.h`. The
upstream commit’s trailing diff context mentions the 1344:6001
`NVME_QUIRK_APST_BUF_512` lines from `2dde11b69038a`, which is not in
v7.3.6. That is adjacent context only. The two inserted lines do not use
that quirk. The author’s original submission context still matches
v7.3.6: 1344:6001 is “Micron Nitro NVMe” with only
`NVME_QUIRK_BOGUS_NID`.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c 13af0fe8022a` found one revision, a
resend:

https://patch.msgid.link/20261121204652.16374-1-
omaribrahimfadel@gmail.com

Hellwig replied “Looks good” and gave Reviewed-by
(`20261125050102.GA19926@lst.de`). Keith Busch applied it to `nvme-7.4`
(`179674646075.1810555.1505757399437695108.b4-ty@kernel.org`). The
resend note says the quirk has no functional downside and that Bean Huo
had no objection to 1344:5410. Bean’s own mail was not in the saved mbox
because `b4` dropped parent messages, so that specific objection-free
note is the author’s statement, not a mail I read. No NAK appears in the
thread. Nobody added Cc: stable in review.

**Step 4.2.** Record: Original recipients were `linux-
nvme@lists.infradead.org`, Keith Busch, Jens Axboe, Christoph Hellwig,
Sagi Grimberg, and Bean Huo. That is the full NVMe maintainer set plus a
Micron engineer.

**Step 4.3.** Record: There is no separate bugzilla or syzbot report.
The bug report is the commit message itself: a reproducible O_DIRECT
corruption test and matching btrfs checksum failures, cleared by the
existing module parameter.

**Step 4.4.** Record: Standalone. `b4 dig -a` shows only this resend,
not a multi-patch series.

**Step 4.5.** Record: A lore stable-list search returned HTTP 403, so
prior stable-list discussion is unverified. The same quirk was already
explicitly stable-tagged for the 4100AT and the XG10d.

## Phase 5: Code semantics

**Step 5.1.** Record: No function body changes. The only addition is an
`nvme_id_table[]` element consumed by `nvme_pci_alloc_dev()`.

**Step 5.2.** Record: `nvme_admin_init_hctx` and `nvme_init_hctx` (the
admin and I/O `blk_mq_ops.init_hctx` hooks) both call
`nvme_init_hctx_common()`, which calls `nvme_setup_descriptor_pools()`.
Pools are created when queues are set up, which is normal probe and
reset, not a rare error path. PRP setup then allocates from
`descriptor_pools.small` whenever `IOD_SMALL_DESCRIPTOR` is set.

**Step 5.3.** Record: The quirk path calls `dma_pool_create_node()` with
alignment 512. Callers of the small pool are the PRP and SGL descriptor
allocators used for ordinary NVMe I/O.

**Step 5.4.** Record: Reachable from userspace. Any read whose PRP list
exactly fills the 256-byte small descriptor can hit it. The reported
trigger is a 132 KiB read, which is a normal I/O size, including
unprivileged reads and `O_DIRECT`. Filesystems without checksums would
return the truncated page as success.

**Step 5.5.** Record: The same table already has this quirk for
1344:6004 and 1e0f:0032. No second 1344:5410 entry exists in v7.3.6. The
generic `PCI_DEVICE_CLASS(PCI_CLASS_STORAGE_EXPRESS, ...)` entry is
last, so a specific `PCI_DEVICE` row inserted earlier wins.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is `v7.3.6-9106-gd1461b6bd0c5b` on
`autosel`. `Makefile` is 7.3.6. The bug is present in v7.3.6: small
pools are 256 bytes, and 1344:5410 is not quirked. The pool quirk itself
has been in this tree since `ebefac5647968`. Upstream `13af0fe8022a` is
not in v7.3.6.

**Step 6.2.** Record: Backport difficulty is a trivial context
adjustment. `git apply` of the upstream diff fails because the three
lines after the insertion point were later edited in mainline (6001
comment and `NVME_QUIRK_APST_BUF_512`). v7.3.6 still has the pre-image
the author submitted against:

```4195:4198:drivers/nvme/host/pci.c
         { PCI_DEVICE(0x1344, 0x5407), /* Micron Technology Inc NVMe SSD
*/
                .driver_data = NVME_QUIRK_IGNORE_DEV_SUBNQN },
         { PCI_DEVICE(0x1344, 0x6001),   /* Micron Nitro NVMe */
                 .driver_data = NVME_QUIRK_BOGUS_NID, },
```

The two new lines drop in between those entries. No rework of the quirk
implementation is required.

**Step 6.3.** Record: No earlier fix for 1344:5410 is in v7.3.6. `git
grep 0x5410` on v7.3.6 `drivers/nvme/host/pci.c` is empty.

## Phase 7: Subsystem

**Step 7.1.** Record: NVMe PCI driver (`drivers/nvme/host/pci.c`).
Criticality: IMPORTANT. It is the driver for a widely shipped SSD, and
this entry affects only that PCI ID.

**Step 7.2.** Record: The quirk table is actively extended. The
mechanism those entries call has been stable in this tree since 2024.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and device-specific. Users of
Micron 2200 (1344:5410). Confirmed on the 2200V 512 GB SKU, firmware
`P1MA0V4`. The ID match covers every function with that device ID, which
is how the 4100AT entry already works.

**Step 8.2.** Record: Trigger is a 33-page (132 KiB) read whose 32-entry
PRP list fills the small descriptor. Under the author’s mixed load about
5.65% of those reads were wrong. Not every I/O, but ordinary filesystem
and `O_DIRECT` reads. An unprivileged process can issue the read. Writes
were unaffected.

**Step 8.3.** Record: Silent data corruption. The command completes
successfully with the last page dropped. btrfs turns that into checksum
errors; other filesystems can store or return the bad page. Severity:
CRITICAL.

**Step 8.4.** Record: Benefit is high for owners of this SSD (stops
silent corruption on a common transfer size). Risk is very low: two
lines, one PCI ID, an existing flag, and the only side effect is the
512-byte small-pool alignment this tree already uses for other drives.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: measured silent read corruption, existing tested
quirk, two-line change, maintainer review and apply, same pattern
already in v7.3.6 for the 4100AT and the XG10d, userspace-reachable, no
new API. Against: the upstream diff context does not apply byte-for-byte
because a neighboring ID’s lines changed after 7.3.6; only one firmware
was named in the test. Unresolved: stable-list archive search (lore
returned 403); Bean Huo’s mail was not in the saved mbox.

**Step 9.2.** Stable rules:

1. Obviously correct and tested? PASS. Two-line ID bind to an existing
   quirk. Author reproduced and cleared it with
   `nvme.quirks=...:dmapool_align_512`. Hellwig reviewed it; Busch
   applied it.
2. Fixes a real bug that affects users? PASS. Reproducible bad page on
   132 KiB reads, seen as btrfs checksum failures.
3. Important issue? PASS. Silent data corruption, which the stable rules
   list explicitly, along with hardware quirks.
4. Small and contained? PASS. Two insertions in one table.
5. No new features or APIs? PASS. No new quirk bit and no userspace ABI
   change.
6. Can apply to this tree? PASS. The needed flag, pool setup, and
   insertion point all exist in v7.3.6. Trailing context in the upstream
   diff needs a trivial refresh; the change does not need
   `2dde11b69038a`.

**Step 9.3.** Record: Hardware quirk for an existing driver. Same class
as the USB/PCI/codec quirk exceptions, and the same flag this tree
already carries for other NVMe devices.

**Step 9.4.** v7.3.6 has the bug and the workaround machinery, and it
does not yet bind that workaround to the Micron 2200. The fix is the
kind of small, device-specific data-corruption quirk stable trees take.

Verification:
- [Phase 1] `git show -s --format=fuller 13af0fe8022a` and the local
  copy `56412729feb4a`: tags and corruption description match the
  analysis. Pipeline SOB and upstream marker ignored.
- [Phase 2] Upstream diff is two added lines in `nvme_id_table[]`.
  v7.3.6 `pci.c` uses `NVME_QUIRK_DMAPOOL_ALIGN_512` to set `small_align
  = 512`. `NVME_SMALL_POOL_SIZE` is 256. PRP small-pool check is
  `NVME_SMALL_POOL_SIZE / sizeof(__le64)` (32 entries). `mm/dmapool.c`
  aligns pool size up to the alignment.
- [Phase 3] `git merge-base --is-ancestor`: `ebefac5647968`,
  `c72f9f7bd23c9`, `f333182e88810`, and `ddfb8b322bbd8` are in v7.3.6.
  `13af0fe8022a` and `2dde11b69038a` are not. `git describe HEAD` is
  `v7.3.6-9106-gd1461b6bd0c5b`. Makefile is 7.3.6. `git grep 0x5410` on
  v7.3.6 `drivers/nvme/host/pci.c` found nothing. `git log
  --author='Omar Alzand' v7.3.6 -- drivers/nvme` is empty.
- [Phase 4] `b4 dig -c 13af0fe8022a`, `-a`, `-w`, and `-m
  /tmp/micron2200.mbox`. One resend. Hellwig Reviewed-by. Busch applied
  to nvme-7.4. Recipients were the NVMe maintainers plus Bean Huo. Lore
  WebFetch and the stable-list curl both returned 403.
- [Phase 5] `nvme_admin_init_hctx` / `nvme_init_hctx` are the blk-mq
  `init_hctx` ops and call `nvme_setup_descriptor_pools`.
  `nvme_pci_alloc_dev()` sets quirks from `id->driver_data`. Class match
  is the last ID-table entry.
- [Phase 6] v7.3.6 lines at 1344:5407 and 1344:6001 match the author’s
  submitted context (“Micron Nitro NVMe”, `NVME_QUIRK_BOGUS_NID` only).
  `git apply` of the upstream diff fails on the later 6001 context.
- [Phase 7] `MAINTAINERS` NVM EXPRESS DRIVER: Busch, Axboe, Hellwig,
  Grimberg.
- [Phase 8] Failure mode taken from the commit’s read counts and from
  the PRP fill math above. Severity is silent successful reads with a
  dropped last page.
- UNVERIFIED: stable-list discussion (lore 403). Bean Huo’s own message
  (parent thread stripped by b4). Whether every firmware behind
  1344:5410, beyond `P1MA0V4`, shows the same rate. The alignment side
  effect is the one already accepted for the 4100AT in this tree, so
  that gap does not change the decision.

**YES**

 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 6f02294bf77ed..0213de67d1ee1 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4242,6 +4242,8 @@ static const struct pci_device_id nvme_id_table[] = {
 				NVME_QUIRK_IGNORE_DEV_SUBNQN, },
 	 { PCI_DEVICE(0x1344, 0x5407), /* Micron Technology Inc NVMe SSD */
 		.driver_data = NVME_QUIRK_IGNORE_DEV_SUBNQN },
+	{ PCI_DEVICE(0x1344, 0x5410),	/* Micron 2200 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	 { PCI_DEVICE(0x1344, 0x6001),   /* Micron 2100AI/AT NVMe SSD */
 		 .driver_data = NVME_QUIRK_BOGUS_NID |
 				NVME_QUIRK_APST_BUF_512, },
-- 
2.53.0

