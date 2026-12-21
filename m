Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874506;
	b=Jv1+la8rxdBgkDqMjRVM1608XffL9qrsr7N/TS+JL4xfeExIkQ21c9iO6TTzQV3uQoC0
	 VkcMjEekxn3RBCicO8ooOTKHo3T9H8hh2xjg8lWXE4z/BtAIXwOZRMs+EAHXtAk2owznH
	 SFPfoFXDWP/u0AYAVg79wrT4blVpZBYxcCprcVKKH/lbJq6+gwtDcDvQQ4Sple5Ea49zu
	 0zph/vK7ppqTloEkz2+rhmYovwP5ludIpfm2Wf6oSbOmluNK9pB7ww1dP45uwJ/u/649+
	 gUgy9Z2/ShgbqvZ/3+GNC/xrtzkOunTvPzK4XZdP1/a5bhXL9y/HQ6uJo6kP5uglxKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dndzULilP7jKB/2WRthQlT00lJuyMBzDlyJovECkiCM=;
	b=tl23KUSiPtCEYbNhLka6PjWnqXizwMF3W0ufk2496t08qasv/Von5XX8q1HTYbF2LPx4
	 OkyLuScu2cmeEHdS6OeVQ1cllNBl0sz60wNIaSKjG4+WmtqBpQlIDBFUHILjuvZ8ZT3H9
	 CkmPm5scbJxVhvBRMmrw1luPUwiv4elvlE0k26PluynGMAkFW/Tm6U1a4Cp7n95u1p1N6
	 OdxsKX0wszmtMI9UzkVN7VxVgYmVuTXxNUGYi4NCLEebpEmP38HXzyQB0kt2CXRDNO1Ey
	 PzkJ8Lc+z26QrosX83wweiMW/euwLmmMNIlSrOHdjSwB6f4r/ZzhlOlkdasKaPG4ARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRZkyi22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FF46121F18;
	Mon, 21 Dec 2026 17:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRZkyi22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86251F000DC;
	Mon, 21 Dec 2026 17:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874505;
	bh=dndzULilP7jKB/2WRthQlT00lJuyMBzDlyJovECkiCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eRZkyi227c5HApZj8iXZPZG52nwWDE4rM5R9BIV3Q6lkQNsviZ1SvBbNcJSLGSnt6
	 YhB6l87xxLPj4QIYVCheb9/OfZhh0auVw0rxD3Al4Eoj1OnICrH9+lYFE6n0Ysq/e5
	 ApnqwBnrhveMlPpnC0pQCxujIXeH+gkbZUt4cu60jZacn2RIbXfbhHxg6cleDm94CP
	 VZEYdVxVULL0FlaDCk6EOs4f87HDx6jFX55FmKeIrZDBk1BWNnLYvDNPLi0KRb3uZL
	 5ZvcCh0yTvqVbEc3ViJfWaiejfhaXkYCBMxtG7akV/N/Qag5Fn28Zeix4vtqqtYjEV
	 o8yJNGB/HDWAg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Guruvendra Punugupati <Guruvendra.Punugupati@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	basavaraj.natikar@amd.com,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] HID: amd_sfh: Add support for newer AMD SoCs
Date: Mon, 21 Dec 2026 12:00:21 -0500
Message-ID: <20261221171316.1184659-706-sashal@kernel.org>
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

From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

[ Upstream commit 732f7086afb20a605e3041eaff025119d7085c3f ]

Add PCI device ID 0x1152 for AMD Sensor Fusion Hub on newer AMD
SoCs. MP2 1.2 shares the same initialization and operations as
MP2 1.1.

Co-developed-by: Guruvendra Punugupati <Guruvendra.Punugupati@amd.com>
Signed-off-by: Guruvendra Punugupati <Guruvendra.Punugupati@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `732f7086afb20` to the checked-out Linux v7.3.6 tree.** Its
AMD Sensor Fusion Hub driver lacks the PCI match for `1022:1152`, but
its probe already knows how to initialize that device’s MP2 generation.
I built the patched driver and tested its compiled PCI table with the
checkout’s PCI matching code. The new ID selected version `3`, and both
existing IDs retained their original values.

There is one hardware-specific qualification. The candidate enables
binding and initialization. Two follow-up commits supply the correct
data source for human-presence and device-mode readings on MP2 1.2. I
recommend carrying those with the ID for systems that expose those
functions. Both applied after the candidate and built on v7.3.6.
Physical-device behavior remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `HID: amd_sfh`. Action `Add`. The claimed
  intent is to recognize the Sensor Fusion Hub on newer AMD SoCs.
- **1.2 Record:** The complete trailers are `Co-developed-by: Guruvendra
  Punugupati <Guruvendra.Punugupati@amd.com>`, `Signed-off-by:
  Guruvendra Punugupati <Guruvendra.Punugupati@amd.com>`, `Signed-off-
  by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>`, `Reviewed-by:
  Mario Limonciello (AMD) <superm1@kernel.org>`, and `Signed-off-by:
  Jiri Kosina <jkosina@suse.com>`. The commit has no `Fixes`, `Reported-
  by`, `Tested-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The author identifies PCI device `0x1152` as MP2 1.2
  and says it shares MP2 1.1 initialization and operations. The local
  table explains the symptom: ordinary PCI enumeration cannot bind this
  driver to that ID. The message identifies hardware revisions but gives
  no affected kernel version, crash trace, or user report.
- **1.4 Record:** This is explicit hardware enablement through a missing
  device ID. The diff contains no hidden error-path, locking, or memory-
  safety fix.

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 | **Record:** `amd_sfh_common.h` gains two lines and
`amd_sfh_pcie.c` gains one. There are no deletions or modified function
bodies. All three additions belong to one driver. |
| 2.2 | **Record:** Hunk 1 defines `PCI_DEVICE_ID_AMD_MP2_1_2` as
`0x1152`. Hunk 2 appends `MP2_VER_1_2 = 3` to the private enum. Hunk 3
adds the PCI table entry pairing that ID with that version. Only
ordinary device matching and the resulting probe are affected. |
| 2.3 | **Record:** The mechanism is an exact missing PCI match. On this
tree, `amd_mp2_pci_probe()` reads `id->driver_data` and selects
`sfh1_1_ops` when `mp2_ver >= MP2_VER_1_1`. The threshold is `2`, so the
new value `3` takes the intended branch. |
| 2.4 | **Record:** The change is minimal for binding. A test of the
compiled table confirmed both existing matches, the new match, and
rejection of an adjacent device ID and a different vendor. The remaining
functional risk is specific to the two MP2 1.2 sensor reads discussed
below. |

The local version test and the table it consumes are visible in [the
probe](/home/sasha/linux-cve/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c:530)
and [the PCI ID table](/home/sasha/linux-cve/drivers/hid/amd-sfh-
hid/amd_sfh_pcie.c:598).

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the MP2 1.1 ID to `93ce5e0231d7`,
  first present in the v6.0 release cycle. `1a73a4e7673f` introduced the
  explicit version and `>= MP2_VER_1_1` dispatch in the v7.3 release
  cycle. Both are ancestors of local `HEAD`. A newly assigned device ID
  has no identified bug-introducing commit here.
- **3.2 Record:** There is no `Fixes` target to follow. I inspected both
  implementation commits identified by blame.
- **3.3 Record:** Recent file history includes `65bcc5f89704e`, which
  added PCI BAR-size validation and explains the patch-context
  difference in this checkout. The candidate was submitted as patch 2 of
  4. Patch 1 is a separate ASUS interrupt quirk. Patches 3 and 4 use the
  version introduced by patch 2.
- **3.4 Record:** Basavaraj Natikar is the listed AMD SFH maintainer and
  authored the local version-dispatch change, operating-mode accessor,
  and tablet-mode auxiliary-device registration. Jiri Kosina is a listed
  HID core maintainer. [AMD SFH maintainers](/home/sasha/linux-
  cve/MAINTAINERS:1321) · [HID core maintainers](/home/sasha/linux-
  cve/MAINTAINERS:11598)
- **3.5 Record:** All prerequisites for the PCI match and initialization
  are present. Patch 2 builds on its own. `6d7898e93937d` and
  `00ea7767d7190` are follow-ups for human-presence and device-mode data
  respectively. Neither is required to select the operations table.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to the September
  2, 2026 submission, patch 2 of 4. `b4 dig -a` found one revision, v1.
  Mario Limonciello reviewed the series and Jiri Kosina acknowledged
  applying it. The retrieved thread contains no objection or stable
  nomination directed at patch 2. [Original patch](https://lore.kernel.o
  rg/all/20260902134431.3146117-3-Basavaraj.Natikar@amd.com/) ·
  [Reviewer reply](https://lore.kernel.org/all/59682a31-49b9-4db2-b8b4-
  6abaf27fa9fc@kernel.org/)
- **4.2 Record:** `b4 dig -w` identified Basavaraj Natikar, Guruvendra
  Punugupati, HID maintainers Jiri Kosina and Benjamin Tissoires, and
  `linux-input@vger.kernel.org` as original participants. Mario’s review
  is independently visible in his reply.
- **4.3 Record:** There is no linked bug report or reporter trailer. The
  thread establishes the hardware support requirement. It supplies
  neither a user count nor a physical-device test result.
- **4.4 Record:** The cover letter explicitly separates the ASUS quirk
  from MP2 1.2 support. It says the new hub reuses the initialization
  path and that human-presence and device-mode data must be read from
  DRAM. The two follow-up diffs implement precisely those changes.
  [Series cover letter](https://lore.kernel.org/all/20260902134431.31461
  17-1-Basavaraj.Natikar@amd.com/)
- **4.5 Record:** The accessible subject search returned the `linux-
  input` thread. Direct searches of the stable archive returned HTTP
  errors. Separate stable-list discussion remains **unverified** and
  carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** No function changes. The affected objects are the ID
  definition, `enum amd_mp2_version`, and `amd_mp2_pci_tbl[]`.
- **5.2 Record:** `amd_mp2_pci_driver.id_table` references the table,
  and `.probe` points to `amd_mp2_pci_probe()`. PCI bus matching
  consults that table. `__pci_device_probe()` passes a matching entry to
  `pci_call_probe()`. [PCI core probe](/home/sasha/linux-
  cve/drivers/pci/pci-driver.c:467)
- **5.3 Record:** The SFH probe selects `sfh1_1_ops` and schedules
  `sfh1_1_init_work()`. The worker calls `.init`, which resolves to
  `amd_sfh1_1_init()`. That function invokes
  `amd_sfh1_1_hid_client_init()`. [Probe dispatch](/home/sasha/linux-
  cve/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c:530) · [Operations
  table](/home/sasha/linux-cve/drivers/hid/amd-sfh-
  hid/sfh1_1/amd_sfh_init.h:24)
- **5.4 Record:** For eligible, enabled sensors, client initialization
  calls `amdtp_hid_probe()`, which calls `hid_add_device()`. This
  establishes the user-visible consequence of the missing match: the
  driver cannot register those HID sensor devices through normal
  enumeration. The trigger is PCI device discovery and driver binding.
  [Client initialization](/home/sasha/linux-cve/drivers/hid/amd-sfh-
  hid/sfh1_1/amd_sfh_init.c:213) · [HID registration](/home/sasha/linux-
  cve/drivers/hid/amd-sfh-hid/amd_sfh_hid.c:160)
- **5.5 Record:** The existing `1022:164a` entry uses the same
  `PCI_DEVICE_DATA` pattern with version `2`. The driver’s other
  explicit version comparisons concern `MP2_VER_V2`. The local human-
  presence and device-mode implementations still use C2P registers,
  which is where the two follow-ups matter. [Human-presence
  read](/home/sasha/linux-cve/drivers/hid/amd-sfh-
  hid/sfh1_1/amd_sfh_desc.c:254) · [Operating-mode
  read](/home/sasha/linux-cve/drivers/hid/amd-sfh-
  hid/sfh1_1/amd_sfh_interface.c:117)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138e`; the Makefile independently reports `7.3.6`. The
  driver and required dispatch exist. Its static table lists only
  `1022:15e4` and `1022:164a`.
- **6.2 Record:** **Minor context adjustment, no code rewrite.** A plain
  `git apply --check` failed on the header because the local BAR-size
  definition interrupts the upstream context. A three-way application to
  an isolated copy of the exact local files succeeded. The resulting
  diff contained exactly the intended three additions and preserved the
  BAR-size check. The driver object built successfully.
- **6.3 Record:** A driver-wide source search and path-limited history
  search found no equivalent `0x1152` match. The local sensor code also
  lacks both MP2 1.2 DRAM-read changes. I applied those follow-ups in
  order to a second temporary copy and successfully built the combined
  driver.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, under the requested classification.
  This is the AMD SFH HID-over-PCI driver, scoped to particular
  hardware. Its Kconfig entry is `CONFIG_AMD_SFH_HID` and depends on
  x86. [Driver configuration](/home/sasha/linux-cve/drivers/hid/amd-sfh-
  hid/Kconfig:6)
- **7.2 Record:** The subsystem is active. The last 20 local driver-
  history entries include version tracking, tablet-mode support, BAR
  validation, and HID report corrections.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are those with AMD PCI function
  `1022:1152` and a kernel with the SFH driver built in or available as
  a module.
- **8.2 Record:** The missing match is deterministic during ordinary
  binding on that hardware. No timing window or unprivileged action is
  required. The review host exposed no matching PCI function.
- **8.3 Record:** **MEDIUM** functional severity. The missing entry
  prevents this driver from exposing the hub’s HID sensors. The evidence
  establishes loss of hardware functionality and supplies no crash,
  corruption, or security report.
- **8.4 Record:** **High benefit for affected machines; low regression
  risk for existing IDs.** The compiled table preserves both existing
  mappings and adds one exact vendor/device pair. On newly matched
  hardware, the ID alone leaves human-presence and device-mode reporting
  incomplete where those functions are present. That is the concrete
  reason to carry the two follow-ups.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for inclusion is the verified missing match,
  existing compatible initialization, maintainer authorship and review,
  successful build and match test, and the stable rule expressly
  admitting device IDs. The qualifications are the header-context
  difference and two generation-specific sensor reads. Hardware results,
  affected-user count, and separate stable-list discussion remain
  unverified.
- **9.2 Record:** The six criteria evaluate as follows. [Local stable
  kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:15)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Built the driver and exercised
the compiled ID table with the local PCI matcher. Testing covers
matching and dispatch selection by inspection; physical sensor operation
is unverified. |
| Real user-facing issue | PASS | Ordinary PCI matching excludes this
hub, preventing this driver’s HID registration path. |
| Serious crash, security, corruption, or deadlock | FAIL | The
established impact is unavailable hardware functionality. The written
rule separately accepts device IDs. |
| Small and contained | PASS | Three additions across two files in one
driver. |
| No new feature or API beyond ID enablement | PASS | One private
version value and PCI ID mapping reuse existing code. |
| Can apply to this checkout | PASS | Three-way application succeeded
and the resulting v7.3.6 driver object built. |

- **9.3 Record:** The applicable exception is **a new PCI device ID for
  an existing driver**.
- **9.4 Record:** Include the candidate in v7.3.6. Carry `6d7898e93937d`
  and `00ea7767d7190` alongside it for correct MP2 1.2 human-presence
  and device-mode reporting.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by path-limited subject search and read the
Git commit object. Its subject, body, author, and five trailers match
the supplied material. |
| 2 | Inspected the actual diff and `--numstat`, confirming three
additions, three hunks, and no function edits. Read the version enum and
all driver uses of `mp2_ver`. |
| 3 | Ran targeted `git blame`, inspected the implementation commits and
follow-up diffs, and checked release and `HEAD` ancestry with `git
merge-base --is-ancestor`. Reviewed path-limited file and author
histories and checked both maintainer entries. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved ten-message
thread, including the cover letter and review replies. Direct web
retrieval failed, but `b4` recovered the original thread. Stable-
specific archive requests returned 403/404; the broader subject search
returned the input-list thread. |
| 5 | Semcode was unavailable. Traced the callbacks in the local PCI,
SFH, and HID sources. Inspected `PCI_DEVICE_DATA`, `pci_match_one_id()`,
`do_pci_match_id()`, the workqueue initialization path, and HID
registration. Compared the local register reads with both upstream
follow-ups. |
| 6 | Checked `HEAD`, the Makefile, the ID table, and file history.
Plain working-tree and index apply checks failed on header context. The
in-checkout three-way check emitted read-only object-store diagnostics,
so I repeated the actual three-way application in a writable temporary
repository. Both files merged cleanly. Built `amd_sfh.o` with the
candidate alone and again with the two follow-ups. The reviewed source
paths remained clean. |
| 7 | Read driver Kconfig, Makefile, `MAINTAINERS`, and the last 20
driver-history entries to verify scope, configuration, ownership, and
activity. |
| 8 | Decoded the compiled PCI table and exercised the checkout’s
matching functions against it. `1022:15e4`, `1022:164a`, and `1022:1152`
returned driver data `0`, `2`, and `3`. `1022:1153` and `8086:1152` did
not match. None of the host’s 46 visible PCI functions was `1022:1152`,
so no hardware test was possible. |
| 9 | Checked the local stable rules against the diff, successful
backport, and test results. The device-ID provision directly covers the
candidate. |

**YES**

 drivers/hid/amd-sfh-hid/amd_sfh_common.h | 2 ++
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c   | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_common.h b/drivers/hid/amd-sfh-hid/amd_sfh_common.h
index 3d29119a3765a..e8cc7f1d289cc 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_common.h
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_common.h
@@ -18,6 +18,7 @@
 
 #define PCI_DEVICE_ID_AMD_MP2		0x15E4
 #define PCI_DEVICE_ID_AMD_MP2_1_1	0x164A
+#define PCI_DEVICE_ID_AMD_MP2_1_2	0x1152
 
 /* The BAR 2 size must cover the highest register offset (0x10958) */
 #define AMD_SFH_MIN_BAR_SIZE		SZ_128K
@@ -43,6 +44,7 @@ enum cmd_id {
 enum amd_mp2_version {
 	MP2_VER_V2 = 1,
 	MP2_VER_1_1 = 2,
+	MP2_VER_1_2 = 3,
 };
 
 struct amd_mp2_sensor_info {
diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index ac24811ca3aa3..aa09a9538f4f9 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -607,6 +607,7 @@ static SIMPLE_DEV_PM_OPS(amd_mp2_pm_ops, amd_mp2_pci_suspend,
 static const struct pci_device_id amd_mp2_pci_tbl[] = {
 	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_MP2) },
 	{ PCI_DEVICE_DATA(AMD, MP2_1_1, MP2_VER_1_1) },
+	{ PCI_DEVICE_DATA(AMD, MP2_1_2, MP2_VER_1_2) },
 	{ }
 };
 MODULE_DEVICE_TABLE(pci, amd_mp2_pci_tbl);
-- 
2.53.0

