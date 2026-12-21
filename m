Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875309;
	b=J7S1RWWb35vFN+U+4li6Iwq+qlFomn/0wuh2t0RGsy8WhQHCFEVOIGl9WwYR8M5pwUQu
	 XBZlcQksB5D4EzHyarHyE5lDlL5ZbwQk2GjWde5dPM1aWm8sJ7vp75GvBL1UijiDmXpIc
	 PAYBvSd+NCUggjP3tJuxBeE1aRe251m586J7Dn4mbgXiz/cR5f6hveHuXjYx/0lObFPeP
	 rpQPRZaJknlii50uKEPHKew37nryXlEpBCq+8mMtr+yDfDulLNhrXAcF/42551/6uRNR6
	 Uqsj8WJWMN23KHHXhsapLAKfUWkatYBZ27LJCmO8XH7GmgWvH1DazJ5+WZFOsyrJx0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=I1F4ZGW9xRhYat1o9DfBqjFRpmgC2BUUvXumGIWNGqE=;
	b=1m/FKZfT3CkLBnGEs6WNjHbZLxgHZWZLtwoa+AXDfCzEOp8iGzUCLMAz5lEOXcnxONZa
	 kAVjRS6e4174q9NPzdxD/WzjyLjqmXvhC3dBqpC+zUp0mg8/1ORECry++BqS5vsI0d47q
	 X1qV5RgCGSJ6LX/eu6IAev39YMRfyAIBXpOPC4Z2Zta3nOtL6KrAFIc1LPOBOSKz0TofH
	 a7aZpYCJNnPfNjmu+BGHIB5anDj4H+RnYuzc7Ch8yvLM35JuHRUD6wY75q1hFbC62OdT/
	 pCobQGejkrQo7e9SYn/+XD9Nn5fQhYER0QlyPARe9CgAjOvJXyGy95XvA6SMlKjVR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohTJc1T9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467B0619E4B5;
	Mon, 21 Dec 2026 17:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohTJc1T9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BFE21F000D9;
	Mon, 21 Dec 2026 17:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875309;
	bh=I1F4ZGW9xRhYat1o9DfBqjFRpmgC2BUUvXumGIWNGqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ohTJc1T9xv4tKbjSDX1Fzhp1v6mPPcQ7cQ/cmMw2h9FX2DZ33FxG842upT5mXRjdE
	 TCwOYCwGVijUREROCKhBgd+XQYua0zNJdOkF9wkNRWTK2fLtV5bc1wtSSnXHI/mXlH
	 CBpkv6Wfvev5i8ncBYQNvpMJ3uA2U6zEPtDhx6l25swVZz9ilAuMZN9pxy7OrCKLmr
	 aceduyjASX6SBBOLIETRO/hC6AtX10ovG3/Yrwx2dXtklQCyhsGnkrrhYVOWxCHpbi
	 MZJqp2WXhuTQVBjtjTaVC513R28SVa7Xnv9iN8YYExo3f7mnORObQjntJrlFeZI/fo
	 lofx69t4iQMkw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Haofeng Li <lihaofeng@kylinos.cn>,
	Alan Stern <stern@rowland.harvard.edu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] usb: storage: sddr09: fix OOB access in sddr09_read_map
Date: Mon, 21 Dec 2026 12:07:44 -0500
Message-ID: <20261221171316.1184659-1149-sashal@kernel.org>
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

From: Haofeng Li <lihaofeng@kylinos.cn>

[ Upstream commit 9165204c17a38f599713e22087404e32faf1aa7c ]

sddr09_read_map() builds the LBA <-> PBA translation tables while
servicing READ_CAPACITY.  The logical block address assigned to each
physical block is decoded from device-controlled redundancy data:

	lba = short_pack(ptr[7], ptr[6]);	/* 16-bit device value */
	lba = (lba & 0x07FF) >> 1;		/* 0..1023 */

	if (lba >= 1000)
		goto possibly_erase;

	lba += 1000*(i/0x400);

	if (info->lba_to_pba[lba] != UNDEF)	/* heap OOB read */
		...
	info->pba_to_lba[i] = lba;
	info->lba_to_pba[lba] = i;		/* heap OOB write */

The tables are allocated with numblocks entries each, where numblocks
is derived from the device-reported NAND chip geometry.  For the
smallest chip in nand_flash_ids[] (1 MB: chipshift=20, pageshift=8,
blockshift=4):

	numblocks = (1 << 20) >> (8 + 4) = 256

so info->lba_to_pba[] only has indexes 0..255, while a hostile device
may report any LBA up to 999 - the "lba >= 1000" check is the only
limit on the value, and there is no check that lba < numblocks.  On a
1 MB card indexes 256..999 (744 of them) index the table out of
bounds, up to ~3 KB (744 * 4 bytes) past the end of the allocation.

Attack chain (malicious USB storage device):

  1. An attacker presents a USB Mass Storage device spoofing a unit
     matched in sddr09_usb_ids, e.g. 0x04e6:0x0003 (SanDisk
     ImageMate SDDR09) or 0x0781:0x0200, on the victim USB bus; the
     device is enumerated as a normal storage device.
  2. ums-sddr09 binds (sddr09_probe -> us->transport =
     sddr09_transport) and the SCSI layer issues READ_CAPACITY, which
     is handled via sddr09_get_cardinfo() (chip geometry from the
     device ID, choosing numblocks) and sddr09_read_map().
  3. The device reports a 1 MB chip (numblocks = 256) and fills the
     per-block redundancy data with LBA values in the 256..999 range,
     driving info->lba_to_pba[lba] and info->pba_to_lba[i] accesses
     out of bounds: a heap OOB read used in the map-building
     conditionals plus a heap OOB write of the loop index i (the
     physical block number, 0..255) at an offset the attacker controls
     via the reported LBA, corrupting adjacent heap memory.

The device-controlled inputs, the missing bound check and the OOB
indexing are confirmed by end-to-end reproduction with a FunctionFS
based malicious device emulator; the driver logged out-of-bounds
indexes such as:

	sddr09: LBA 256 seen for PBA -858993460 and 201
	sddr09: LBA 258 seen for PBA 4513 and 203

Add the missing bounds check: since lba is unsigned it can only be
too large, so bail out with "lba >= numblocks" and mark the physical
block UNUSABLE instead of indexing the tables.  This mirrors the
max_lba bounds checks already applied to the SCSI-address-derived LBA
in sddr09_read_data()/sddr09_write_data() and in the related sddr55
and alauda drivers.

Signed-off-by: Haofeng Li <lihaofeng@kylinos.cn>
Suggested-by: Alan Stern <stern@rowland.harvard.edu>
Assisted-by: opencode:deepseek-v4-flash-free
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20260821180116.3490884-1-lihaofeng@kylinos.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9165204c17a3` to the checked-out Linux v7.3.6 tree.** During
capacity discovery, the SDDR-09 driver can use a card-supplied logical
block address beyond the end of its translation table. The nine-line fix
checks the final index against the allocation size before either the
read or the conditional write. The patch applies cleanly, the patched
driver object builds, and a focused test passed for every table size in
the driver.

## Verification

### Phase 1 — Commit message

| Step | Record: action and finding |
|---|---|
| 1.1 | Read the upstream subject. The subsystem is `usb: storage:
sddr09`, the verb is `fix`, and the stated intent is to prevent an out-
of-bounds access in `sddr09_read_map()`. |
| 1.2 | `git log` on `origin/master`, restricted to `sddr09.c`,
identified commit `9165204c17a38f599713e22087404e32faf1aa7c`. Its
complete trailers are `Signed-off-by: Haofeng Li
<lihaofeng@kylinos.cn>`, `Suggested-by: Alan Stern
<stern@rowland.harvard.edu>`, `Assisted-by: opencode:deepseek-v4-flash-
free`, `Acked-by: Alan Stern <stern@rowland.harvard.edu>`, `Link:` to
the v2 submission, and `Signed-off-by: Greg Kroah-Hartman
<gregkh@linuxfoundation.org>`. There are no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, or stable `Cc` trailers. [Linked v2 submissi
on](https://patch.msgid.link/20260821180116.3490884-1-
lihaofeng@kylinos.cn) |
| 1.3 | The author reports observing invalid table reads during
`READ_CAPACITY`. The body identifies a supported 1 MiB geometry with 256
table entries and a format-level check that accepts logical addresses up
to 999. It gives diagnostic output, without reporting a crash, an
observed write, or an affected kernel release. |
| 1.4 | This is an explicit memory-safety fix. The subject, body, and
diff all identify the missing allocation-bound check. |

### Phase 2 — Diff and correctness

| Step | Record: action and finding |
|---|---|
| 2.1 | `git show --numstat` and the diff show **9 additions, 0
deletions**, in one hunk of `drivers/usb/storage/sddr09.c`. Only
`sddr09_read_map()` changes. |
| 2.2 | Before the patch, the driver adjusted the logical address for
the zone and immediately looked it up. The patch checks `lba >=
numblocks` after that adjustment. On failure it emits a rate-limited
warning, marks the current physical block `UNUSABLE`, and continues
scanning. [Local mapping loop](/home/sasha/linux-
cve/drivers/usb/storage/sddr09.c:1321) |
| 2.3 | Both tables have `numblocks` entries. One detail in the commit
body needs correction. **Only `lba_to_pba[lba]` is indexed out of bounds
here.** Its duplicate check reads the entry, and the subsequent
assignment can write it. The reverse lookup uses `pba_to_lba[i]`, where
the loop guarantees `i < numblocks`. [Allocations and loop
bound](/home/sasha/linux-cve/drivers/usb/storage/sddr09.c:1233) |
| 2.4 | The check uses the allocation count, includes equality, and
precedes the first logical-table access. The driver already uses
`UNUSABLE` for malformed entries and excludes those blocks when counting
capacity. Valid mappings follow the existing path. No locking,
allocation, or interface changes are involved. [Capacity
accounting](/home/sasha/linux-cve/drivers/usb/storage/sddr09.c:1370) |

### Phase 3 — Git history

| Step | Record: action and finding |
|---|---|
| 3.1 | `git blame -L 1333,1351` traces the zone adjustment and
unchecked accesses to the initial Git import, `1da177e4c3f41`. Its
source already contains the allocation and lookup, its Makefile
identifies Linux 2.6.12-rc2, and `git merge-base --is-ancestor` confirms
it is an ancestor of `HEAD`. The precise pre-Git introduction is
unverified. |
| 3.2 | There is no `Fixes:` target to follow. The import and blame
provide direct evidence of the bug’s age. |
| 3.3 | The last 20 local commits touching the file include allocation-
helper conversion `69050f8d6d075` and constification `5dc02c96e4f26`.
The local source retains the unchecked lookup. The candidate is a
standalone patch. |
| 3.4 | Path-limited author history found this candidate as Haofeng Li’s
only matching commit under `drivers/usb/storage/` on the inspected
upstream ref. `MAINTAINERS` identifies Alan Stern as USB mass-storage
maintainer and Greg Kroah-Hartman as USB subsystem maintainer.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:28283) |
| 3.5 | The function-name history search and diff identified no
prerequisite. The tree supplies `numblocks`, the sentinel, the USB
device pointer, and `dev_warn_ratelimited()`. The successful build
independently verifies those dependencies. |

### Phase 4 — Mailing-list review

| Step | Record: action and finding |
|---|---|
| 4.1 | `b4 dig -c 9165204c17a3` matched v2 by patch ID. `b4 dig -a`
found v1 and v2. I read the four-message thread retrieved by `b4`. Stern
asked for a shorter comment, device-scoped rate-limited logging, and an
assistance trailer. V2 addressed those points and received his
acknowledgment. The retrieved thread contains no NAK or stable
nomination. [V1 review](https://lore.kernel.org/r/05948dc6-b5f7-4916-
8923-017f58fde4a2@rowland.harvard.edu) · [V2 acknowledgment](https://lor
e.kernel.org/r/aac40fcc-9721-491e-8517-3288d34a6c73@rowland.harvard.edu)
|
| 4.2 | `b4 dig -w` confirmed that Stern, Kroah-Hartman, `linux-usb`,
`usb-storage`, and `linux-kernel` were included. Stern’s reply directly
confirms maintainer review. |
| 4.3 | The linked submission contains the author’s reproduction report
and diagnostics. I found no separate reporter or independent hardware
test in the thread. The number of affected users is unknown. [Original r
eport](https://patch.msgid.link/20260821180116.3490884-1-
lihaofeng@kylinos.cn) |
| 4.4 | The archived subjects and `b4 dig -a` identify two revisions of
one patch. There are no companion patches in the matched thread. |
| 4.5 | Direct web retrieval and live stable-list searches failed,
including an HTTP 403 on retry. A read-only search of the local indexed
stable mail found no relevant discussion. Wider stable-list coverage is
**unverified** and carries no weight in the verdict. |

### Phase 5 — Code paths

| Step | Record: action and finding |
|---|---|
| 5.1 | Semcode was unavailable. The diff and source searches identified
one modified function, `sddr09_read_map()`. |
| 5.2 | Its sole direct caller is the `READ_CAPACITY` branch of
`sddr09_transport()`. Probe selects that transport directly or selects
`dpcm_transport()`, which delegates the SmartMedia logical unit to it.
[Capacity handler](/home/sasha/linux-
cve/drivers/usb/storage/sddr09.c:1586) |
| 5.3 | The map builder allocates the tables, calls
`sddr09_read_control()` to obtain block metadata, validates entries, and
computes usable capacity. The new branch skips the invalid entry without
issuing an erase. [Map builder](/home/sasha/linux-
cve/drivers/usb/storage/sddr09.c:1197) |
| 5.4 | Traced SCSI disk probe through revalidation and capacity reading
to `READ_CAPACITY`. USB storage queues the command and invokes the
selected transport from its control thread. Ordinary disk discovery can
therefore reach the bug before a filesystem mount or user-issued I/O.
[SCSI capacity command](/home/sasha/linux-cve/drivers/scsi/sd.c:2812) ·
[USB storage control thread](/home/sasha/linux-
cve/drivers/usb/storage/usb.c:380) |
| 5.5 | The SDDR-09 data read and write paths already check logical
addresses against a geometry-derived limit. Searches also found
analogous bounds in SDDR-55 and Alauda. Those checks do not cover
SDDR-09 map construction. [SDDR-09 read check](/home/sasha/linux-
cve/drivers/usb/storage/sddr09.c:745) · [SDDR-55 map
check](/home/sasha/linux-cve/drivers/usb/storage/sddr55.c:744) |

### Phase 6 — Local applicability

| Step | Record: action and finding |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, at `1a0388846138e`.
The Makefile independently reports 7.3.6. I verified the affected
geometry, allocations, and unchecked access in this checkout. [Geometry
table](/home/sasha/linux-cve/drivers/usb/storage/sddr09.c:147) |
| 6.2 | The entire local driver file and the candidate’s parent have
identical blob ID `3d45e1b54c668`. `git apply --check --index` passed. I
compiled the patched driver object against this checkout with SDDR-09
module support enabled for the build. No backport adjustment was needed.
|
| 6.3 | A file-scoped history search found no equivalent fix. Inspection
of the actual `HEAD` code confirms the final index still goes directly
into the lookup. The tracked driver file remained untouched during
verification. |

### Phase 7 — Subsystem context

| Step | Record: action and finding |
|---|---|
| 7.1 | **PERIPHERAL**, specific to the USB mass-storage SmartMedia
driver. Kconfig exposes it as `CONFIG_USB_STORAGE_SDDR09`. [Driver
configuration](/home/sasha/linux-cve/drivers/usb/storage/Kconfig:102) |
| 7.2 | The last 20 local USB-storage commits show active maintenance,
including Alauda bounds fix `f83f896d3d78d`. The file-specific history
shows that the affected SDDR-09 logic is longstanding. |

### Phase 8 — Impact and risk

| Step | Record: action and finding |
|---|---|
| 8.1 | Exposure is driver- and device-specific. The workspace `.config`
disables SDDR-09, so that configuration does not expose the path. The
v7.3.6 source supports builds with the driver enabled. |
| 8.2 | The trigger is malformed mapping metadata encountered during
capacity discovery on a supported device. It requires no timing race or
privileged userspace command. A software-only trigger available to an
ordinary local user was not established. |
| 8.3 | **HIGH severity.** The local code establishes a kernel heap out-
of-bounds read and a possible write. The author’s diagnostics support
the read. An observed corrupting write, crash, or privilege escalation
remains unverified. |
| 8.4 | **High benefit for exposed systems, low regression risk.** I
tested the patched mapping fragment across every distinct supported
table size and every zone-local address accepted by the existing format
check. It preserved 15,768 valid mappings and rejected 1,232 invalid
ones. AddressSanitizer and UBSan reported no failures. This was an
isolated logic test, with no physical-device run. [Focused
test](/tmp/sddr09-review.dvVtQXAE/bounds.c) |

### Phase 9 — Stable decision

| Step | Record: action and finding |
|---|---|
| 9.1 | **For inclusion:** a demonstrated invalid read, a code-confirmed
possible write, automatic discovery-time reachability, maintainer
acknowledgment, an exact source match, and successful build and bounds
tests. **Limitations:** exposure is confined to enabled systems using
this driver, and post-fix hardware behavior was not independently
tested. |
| 9.2 | Applied the six requested criteria against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9). **1. Correct and tested — PASS** (source inspection,
object build, focused test). **2. Real bug — PASS** (reported read and
verified indexing). **3. Important issue — PASS** (kernel heap memory
safety). **4. Small and contained — PASS** (nine lines, one function).
**5. No new feature or API — PASS** (bounds guard only). **6. Applies
locally — PASS** (identical preimage and clean apply check). |
| 9.3 | No exception category is needed. This qualifies directly as a
memory-safety repair. |
| 9.4 | The checked-out tree contains the defect, and the candidate
removes the unsafe access without prerequisites or backport changes. |

**YES**

 drivers/usb/storage/sddr09.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/usb/storage/sddr09.c b/drivers/usb/storage/sddr09.c
index 3d45e1b54c668..313313508bde7 100644
--- a/drivers/usb/storage/sddr09.c
+++ b/drivers/usb/storage/sddr09.c
@@ -1339,6 +1339,15 @@ sddr09_read_map(struct us_data *us) {
 
 		lba += 1000*(i/0x400);
 
+		/* The LBA comes from the card and may exceed the table size */
+		if (lba >= numblocks) {
+			dev_warn_ratelimited(&us->pusb_dev->dev,
+					"sddr09: Bad LBA %d for block %d exceeds the translation table size %d\n",
+					lba, i, numblocks);
+			info->pba_to_lba[i] = UNUSABLE;
+			continue;
+		}
+
 		if (info->lba_to_pba[lba] != UNDEF) {
 			printk(KERN_WARNING
 			       "sddr09: LBA %d seen for PBA %d and %d\n",
-- 
2.53.0

