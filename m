Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874439;
	b=OmDbCLAjai/HwSdESZ24xtm9/RqCjeoAfAvubfRdXwwKDsdjvlTv1y3sGBuq/7JGiXhk
	 WntorHqwIpUDp1mkPfeKZSzKDuciCgumWHM7ei3iHELLvLHekPYVm6Fr/iSG5/RFsaDR/
	 WZ1dX15C0hpeJzK7svNDYkJZZ9rZPhpkBVN2ltZHFgg/i+lyMmqRHC6bDIfR3/u6/nWgD
	 arUmkWENrewgRmUXUW47py2pD7gqZAAAecZv9dtQwtZ93AhhBdSDtA4X9CNoDS/FqSVko
	 9tsP/CWeuJwUVkt+LBS9dDDd0xKWHKBSsrexEcbi2IvJ+YkDisQ+XRRFj2t303EwW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bt6rI+4hQJiKkMee/YTSadsHp0Bqxf9FHw+eHrlvovA=;
	b=1BSJjxG/GLqzwH4eMRXyxJbbvobRKp+cNsKRUwlEJWS+bTnSp41ce/vAzYU64Bk44PgB
	 sr18XWNTdhwDHZIuHkkNsMmWBEk6r1m5vWnwoHavtD+kJkyMJq42MYv/kI06OyQBc1bva
	 MdnvMmmx+l4hPJHi69qN/9pFTLG8crpJIDVcmK2ZC8FW7Ab63dxNpcfu+P9D+TgbXO24p
	 +mR9UcHY90QFYJjsg0E3qBMG+5Fvzw/MFAHRlD6Mk1zg9FgNE1kpLivbCe/UoEKlyiqAB
	 E8t2X0mx+IBPZ70UnaMIvunpxmZdmeVXAm1Y5xD4hwLmfr/BIiaYjGxcrQiYFWMf2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZYJkrTO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE03C61168BB;
	Mon, 21 Dec 2026 17:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZYJkrTO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8C01F000DC;
	Mon, 21 Dec 2026 17:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874439;
	bh=bt6rI+4hQJiKkMee/YTSadsHp0Bqxf9FHw+eHrlvovA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aZYJkrTOw3Z5wT5zzXtSOmknG37TPXgCHiObbHL/+EmvZ27UUdR8LhhqkCzlrBp8/
	 odtw8SR6seotcjwrrXbtq1oI9uaiMFdiJ8pRUwTSc3VYd+tPQZB5gJciXfbaK58oo7
	 MmLXyzJunlJNARpUiH57TBmXOoQI2i2UXdML7bKFtSXKaSGfIHekvjY07eW8o9dB45
	 e92s9vLuZNI78vf7f/qbrVH7gb7dyCq3T61ebgqcbDMQFIavn6p7rXKkCdGSX7z8h9
	 q57Zk5zm+f68CVxADl8eRLkFXRVYtUNO1bl08Gtx/5yK3XxkmJlYmcWOHITtxuAj0N
	 zGOVEYgsJf6mA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
	Lee Jones <lee@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] mfd: cs42l43: Add support for new cs42l44 variant
Date: Mon, 21 Dec 2026 11:59:38 -0500
Message-ID: <20261221171316.1184659-663-sashal@kernel.org>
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

From: Charles Keepax <ckeepax@opensource.cirrus.com>

[ Upstream commit fdb122928afb50039af49ede49d213a01271f069 ]

The cs42l44 is a cost optimised variant of cs42l43b. Add basic support
for this new device.

Signed-off-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Link: https://patch.msgid.link/20260901151417.2546618-1-ckeepax@opensource.cirrus.com
Signed-off-by: Lee Jones <lee@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fdb122928afb5` to the checked-out v7.3.6 tree.** This tree
already documents `cirrus,cs42l44` and implements the CS42L43B driver
path that the chip uses. Two checks prevent the CS42L44 from using it.
The bus tables lack its IDs, and the boot worker rejects its hardware ID
before registering the codec. The patch addresses both, applies cleanly,
and compiled for both transports. All 25 ID-validation tests passed.
Physical-device operation remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `mfd: cs42l43`, action `Add`. The stated
  intent is basic support for the CS42L44 variant.
- **1.2 Record:** The three trailers are `Signed-off-by: Charles Keepax
  <ckeepax@opensource.cirrus.com>`, `Link:` to the submission below, and
  `Signed-off-by: Lee Jones <lee@kernel.org>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable Cc
  trailers. [Original submission](https://patch.msgid.link/2026090115141
  7.2546618-1-ckeepax@opensource.cirrus.com)
- **1.3 Record:** The author describes CS42L44 as a cost-optimised
  CS42L43B. The message gives no failure report, trace, reproducer, or
  affected kernel version. The initialization failure is established by
  the local code.
- **1.4 Record:** This is explicit hardware enablement. Its stable
  justification is the device-ID exception.

### Phase 2 — Diff analysis

- **2.1 Record:** Four files change, **16 insertions and 6 deletions**.
  `drivers/mfd/cs42l43-i2c.c` adds two lines,
  `drivers/mfd/cs42l43-sdw.c` adds one, `drivers/mfd/cs42l43.c` changes
  +12/−6, and `include/linux/mfd/cs42l43-regs.h` adds one.
  `cs42l43_boot_work()` is the only function body modified.
- **2.2 Record:** The two I²C hunks add OF compatible `cirrus,cs42l44`
  and ACPI ID `CSC4244`. The SoundWire hunk adds manufacturer/part
  `01fa:4244`. Each supplies `CS42L43B_DEVID_VAL` as driver data. The
  header defines the distinct silicon ID `0x00042A44`. The boot-worker
  hunks introduce `valid_id` and check the silicon ID against its
  expected driver variant.
- **2.3 Record:** Both changes are necessary. The new bus entries let
  enumeration select the driver. The worker then accepts CS42L44 silicon
  with B-variant data. Adding the entries alone would still reach
  `Unrecognised devid` and exit before `devm_mfd_add_devices()`. [Local
  boot worker](/home/sasha/linux-cve/drivers/mfd/cs42l43.c:958)
- **2.4 Record:** Every recognized switch arm assigns `valid_id`, and
  the default exits before it is read. The original CS42L43 and CS42L43B
  acceptance and rejection cases are preserved. The change is confined
  to identification during initialization.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the original ID switch to
  `ace6d14481386`, the core driver introduced in v6.6. `a6fe20d67dc7d`
  added B-variant match data and the exact-equality check in v7.1. The
  latter is an ancestor of local `HEAD`. These are the origins of the
  relevant code; the candidate addresses a subsequently introduced chip.
- **3.2 Record:** There is no `Fixes:` target to follow. I inspected the
  B-support commit directly to establish the prerequisite.
- **3.3 Record:** Local history includes SoundWire table formatting
  (`a3027963217c5`), regmap defaults ordering (`9d0e4b1ae5b04`), and a
  change to cancel boot work during removal (`f0f44dd03f6e5`). The
  removal change shifts bus-table line numbers. The candidate applies
  across it.
- **3.4 Record:** Charles Keepax authored the original core driver and
  multiple local fixes, including the regmap-ordering and removal
  changes. `MAINTAINERS` lists Lee Jones for MFD and David Rhodes and
  Richard Fitzgerald for Cirrus audio codecs. [Cirrus
  entry](/home/sasha/linux-cve/MAINTAINERS:6245) · [MFD
  entry](/home/sasha/linux-cve/MAINTAINERS:18658)
- **3.5 Record:** The functional prerequisite is the existing B-variant
  implementation. Both its MFD support (`a6fe20d67dc7d`) and ASoC
  support (`0a208adefecb2`) are present. No prerequisite backport is
  needed.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched v2 by exact patch ID. It found a July
  8 v1 and a September 1 v2. Lee Jones questioned the grouped cases and
  initialization of `valid_id`. Keepax explained that both labels share
  one assignment and the default exits. Jones also requested a rebase.
  V2 removed the dependency on Uwe Kleine-König’s device-table series,
  and Jones accepted it upstream. No later revision, outstanding
  objection, or reviewer stable nomination appeared in the retrieved
  threads. [V1 discussion](https://lore.kernel.org/all/20260708140039.19
  93489-4-ckeepax@opensource.cirrus.com/) · [V2 discussion](https://lore
  .kernel.org/all/20260901151417.2546618-1-
  ckeepax@opensource.cirrus.com/)
- **4.2 Record:** `b4 dig -w` identified Keepax, Jones, `linux-sound`,
  the Cirrus patches list, `mfd`, and `linux-kernel`. Jones participated
  directly. The v2 thread also contains an automated review and no
  hardware test report.
- **4.3 Record:** The commit link leads to the patch submission. The
  threads and CS42L44 subject search yielded no separate user failure
  report or affected-user count.
- **4.4 Record:** V1 comprised a DT binding, SoundWire formatting, and
  the MFD change. The first two are already in this checkout as
  `d4c669890ed08` and `a3027963217c5`. V2 was submitted as one patch.
  [V1 cover letter](https://lore.kernel.org/all/20260708140039.1993489-
  1-ckeepax@opensource.cirrus.com/)
- **4.5 Record:** The stable-list search returned eight messages about
  the separate Intel SoundWire wake-capable-list change. None supplied a
  nomination, objection, or technical reason to withhold this MFD
  change.

### Phase 5 — Code semantics

- **5.1 Record:** `cs42l43_boot_work()` contains the changed executable
  code. The transport changes are declarations in three device tables.
- **5.2 Record:** I²C dispatches to `cs42l43_i2c_probe()`, which takes
  variant data from the firmware match. SoundWire dispatches to
  `cs42l43_sdw_probe()`, which takes `id->driver_data`. Both call
  `cs42l43_dev_probe()`, which initializes the worker and queues it on
  `system_long_wq`. [I²C probe](/home/sasha/linux-
  cve/drivers/mfd/cs42l43-i2c.c:37) · [SoundWire
  probe](/home/sasha/linux-cve/drivers/mfd/cs42l43-sdw.c:162) · [Work
  submission](/home/sasha/linux-cve/drivers/mfd/cs42l43.c:1176)
- **5.3 Record:** The worker waits for attachment and reads
  `CS42L43_DEVID`. After validation, it reads revision information,
  updates the MCU, applies the register patch, configures IRQs, and
  registers the pinctrl, SPI, and codec children. The ID error exits
  before those registrations. [Child definitions](/home/sasha/linux-
  cve/drivers/mfd/cs42l43.c:537) · [Registration](/home/sasha/linux-
  cve/drivers/mfd/cs42l43.c:1019)
- **5.4 Record:** The verified path is hardware enumeration → bus probe
  → common probe → queued boot work. It runs during device
  initialization. I found no direct unprivileged syscall trigger in this
  chain.
- **5.5 Record:** The core already uses `variant_id` for register access
  and MCU boot-register selection, and the codec component probe selects
  B-specific behavior. Passing the B variant through the match tables
  preserves those choices for CS42L44. [Register
  selection](/home/sasha/linux-cve/drivers/mfd/cs42l43.c:409) · [MCU
  selection](/home/sasha/linux-cve/drivers/mfd/cs42l43.c:787) · [Codec
  probe](/home/sasha/linux-cve/sound/soc/codecs/cs42l43.c:2592)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138e`. Its DT binding lists `cirrus,cs42l44`. Its MFD bus
  tables omit the new identifiers, and the boot worker recognizes only
  CS42L43 and CS42L43B. [Local binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/sound/cirrus,cs42l43.yaml:26)
- **6.2 Record:** `git apply --verbose --check` succeeded for all four
  files. The I²C and SoundWire table hunks landed with seven-line
  offsets. No edits were required. An isolated patched build compiled
  the core, I²C, and SoundWire objects with both OF and ACPI enabled.
- **6.3 Record:** The existing binding and Intel wake-list entry
  describe the chip to other parts of the tree. Neither supplies the
  missing MFD bus matches or changes the boot worker. I found no
  equivalent local fix. [Intel wake list](/home/sasha/linux-
  cve/drivers/soundwire/intel_auxdevice.c:53)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this change. It affects the Cirrus
  CS42L43-family MFD driver and its transports. Generic MFD, I²C, and
  SoundWire core code is untouched.
- **7.2 Record:** The local MFD history is active. Its 20 most recent
  entries include November fixes for IRQ handling, teardown, and this
  driver’s removal path. File history and the clean application check
  establish compatibility despite that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users have CS42L44 hardware and an enabled
  `CONFIG_MFD_CS42L43_I2C` or `CONFIG_MFD_CS42L43_SDW` transport.
  [Driver Kconfig](/home/sasha/linux-cve/drivers/mfd/Kconfig:302)
- **8.2 Record:** The condition is deterministic at identification. A
  device advertising only the new ID has no native match. If
  initialization reaches the old worker with CS42L44 silicon, the worker
  rejects it. No timing window is involved.
- **8.3 Record:** **HIGH functional impact on the affected device.** The
  missing identification prevents the driver from registering the codec.
  The evidence establishes loss of device functionality; it establishes
  no panic, corruption, or security failure.
- **8.4 Record:** **High benefit for affected hardware, low regression
  risk.** A compiled test of the patched validation block exercised 25
  hardware-ID/variant combinations. Exactly three passed as intended:
  CS42L43/CS42L43, CS42L43B/CS42L43B, and CS42L44/CS42L43B. The
  remaining uncertainty is end-to-end operation on physical silicon.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the documented
  compatible, missing driver matches, existing B-variant support,
  upstream review, clean application, successful object builds, and
  passing ID tests. The limiting evidence is the lack of a physical-
  device test or user report. The patch makes no claim to resolve a
  system-wide stability failure.
- **9.2 Record:** The six requested criteria are assessed below. The
  local stable rules expressly permit adding a device ID as an
  independent qualification. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | All three affected objects
compiled. All 25 ID cases passed. Hardware operation remains unverified.
|
| Real user-facing problem | PASS | The tree documents a compatible for
which its driver cannot complete identification. |
| Crash, security, corruption, or deadlock | FAIL | The demonstrated
failure is loss of codec availability. |
| Small and contained | PASS | Four files, +16/−6, one function body; 87
lines in the ordinary Git diff including context and headers. |
| No new feature or API beyond device identification | PASS | Reuses the
B-variant implementation and adds no userspace interface. |
| Applies to this tree | PASS | Clean application and successful
targeted build on v7.3.6. |

- **9.3 Record:** **Device ID addition to an existing driver.**
  Extending the silicon-ID check is necessary for the new bus IDs to
  work.
- **9.4 Record:** Backport the candidate as written to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe`, and Makefile
version fields. Located the candidate by a path-limited subject search
on `origin/master` and read its full commit message. The matching
project-memory directory had no `memory/` index. |
| 2 | Read `git show --numstat -p`, the changed-file inventory, and the
parent’s full worker. Confirmed all six diff hunks, the line counts, and
the position of child registration after validation. |
| 3 | Ran line-limited blame on all four files, inspected prerequisite
commits, checked release ancestry with `git merge-base --is-ancestor`,
and searched path-limited file, function, and author history. Read both
applicable `MAINTAINERS` entries. |
| 4 | Ran `b4 dig -c` with the revision, recipient, and mailbox options.
Read the v1 and v2 mailboxes and searched the public archives. Direct
web access and Atom requests failed, but the public-inbox mailbox
endpoint succeeded. A compound failure-report query also failed. The
broader subject search succeeded, so the absence of a user report is
limited to the material examined. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and direct reads
verified bus dispatch, probe registration, work submission, error exits,
child registration, and downstream variant use. A sibling-driver path
lookup missed a file; the corresponding WM8994 code was found in
`wm8994-core.c`. |
| 6 | Checked the four target files against `HEAD`, ran the patch
application check, inspected local binding and wake-list history, and
compiled all three patched objects. The initial sandbox and scratch
attempt hit an exhausted `/tmp` inode pool. Workspace scratch and an
isolated configuration with ASoC enabled allowed the checks to complete.
The four target files still matched `HEAD` afterward. |
| 7 | Read the subsystem and driver history, Kconfig entries, and
maintainer records to establish the scope and recent activity. |
| 8 | Compiled and ran the extracted patched ID check against the three
silicon IDs and two unknown values in both input positions. All 25
results matched expectations. Physical-device boot, audio operation, and
affected-user count are **unverified**. |
| 9 | Compared the upstream diff, local applicability, test results, and
device-ID exception against the checked-out stable rules. |

**YES**

 drivers/mfd/cs42l43-i2c.c        |  2 ++
 drivers/mfd/cs42l43-sdw.c        |  1 +
 drivers/mfd/cs42l43.c            | 18 ++++++++++++------
 include/linux/mfd/cs42l43-regs.h |  1 +
 4 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/cs42l43-i2c.c b/drivers/mfd/cs42l43-i2c.c
index 36c5b03bae693..2f1862199618d 100644
--- a/drivers/mfd/cs42l43-i2c.c
+++ b/drivers/mfd/cs42l43-i2c.c
@@ -65,6 +65,7 @@ static void cs42l43_i2c_remove(struct i2c_client *i2c)
 static const struct of_device_id cs42l43_of_match[] = {
 	{ .compatible = "cirrus,cs42l43", .data = (void *)CS42L43_DEVID_VAL },
 	{ .compatible = "cirrus,cs42l43b", .data = (void *)CS42L43B_DEVID_VAL },
+	{ .compatible = "cirrus,cs42l44", .data = (void *)CS42L43B_DEVID_VAL },
 	{}
 };
 MODULE_DEVICE_TABLE(of, cs42l43_of_match);
@@ -74,6 +75,7 @@ MODULE_DEVICE_TABLE(of, cs42l43_of_match);
 static const struct acpi_device_id cs42l43_acpi_match[] = {
 	{ "CSC4243", CS42L43_DEVID_VAL },
 	{ "CSC2A3B", CS42L43B_DEVID_VAL },
+	{ "CSC4244", CS42L43B_DEVID_VAL },
 	{}
 };
 MODULE_DEVICE_TABLE(acpi, cs42l43_acpi_match);
diff --git a/drivers/mfd/cs42l43-sdw.c b/drivers/mfd/cs42l43-sdw.c
index afed34d23af80..22e4c1fe92984 100644
--- a/drivers/mfd/cs42l43-sdw.c
+++ b/drivers/mfd/cs42l43-sdw.c
@@ -190,6 +190,7 @@ static void cs42l43_sdw_remove(struct sdw_slave *sdw)
 static const struct sdw_device_id cs42l43_sdw_id[] = {
 	SDW_SLAVE_ENTRY(0x01FA, 0x4243, (void *)CS42L43_DEVID_VAL),
 	SDW_SLAVE_ENTRY(0x01FA, 0x2A3B, (void *)CS42L43B_DEVID_VAL),
+	SDW_SLAVE_ENTRY(0x01FA, 0x4244, (void *)CS42L43B_DEVID_VAL),
 	{ }
 };
 MODULE_DEVICE_TABLE(sdw, cs42l43_sdw_id);
diff --git a/drivers/mfd/cs42l43.c b/drivers/mfd/cs42l43.c
index 3d26c33fee1d3..a83b62064dae6 100644
--- a/drivers/mfd/cs42l43.c
+++ b/drivers/mfd/cs42l43.c
@@ -959,6 +959,7 @@ static void cs42l43_boot_work(struct work_struct *work)
 {
 	struct cs42l43 *cs42l43 = container_of(work, struct cs42l43, boot_work);
 	unsigned int devid, revid, otp;
+	bool valid_id;
 	int ret;
 
 	ret = cs42l43_wait_for_attach(cs42l43);
@@ -973,19 +974,24 @@ static void cs42l43_boot_work(struct work_struct *work)
 
 	switch (devid) {
 	case CS42L43_DEVID_VAL:
+		valid_id = (cs42l43->variant_id == CS42L43_DEVID_VAL);
+		break;
 	case CS42L43B_DEVID_VAL:
-		if (devid != cs42l43->variant_id) {
-			dev_err(cs42l43->dev,
-				"Device ID (0x%06x) does not match variant ID (0x%06lx)\n",
-				devid, cs42l43->variant_id);
-			goto err;
-		}
+	case CS42L44_DEVID_VAL:
+		valid_id = (cs42l43->variant_id == CS42L43B_DEVID_VAL);
 		break;
 	default:
 		dev_err(cs42l43->dev, "Unrecognised devid: 0x%06x\n", devid);
 		goto err;
 	}
 
+	if (!valid_id) {
+		dev_err(cs42l43->dev,
+			"Device ID (0x%06x) does not match variant ID (0x%06lx)\n",
+			devid, cs42l43->variant_id);
+		goto err;
+	}
+
 	ret = regmap_read(cs42l43->regmap, CS42L43_REVID, &revid);
 	if (ret) {
 		dev_err(cs42l43->dev, "Failed to read rev: %d\n", ret);
diff --git a/include/linux/mfd/cs42l43-regs.h b/include/linux/mfd/cs42l43-regs.h
index 68831f113589d..4c00ceae8b461 100644
--- a/include/linux/mfd/cs42l43-regs.h
+++ b/include/linux/mfd/cs42l43-regs.h
@@ -1183,6 +1183,7 @@
 
 /* CS42L43B VARIANT REGISTERS */
 #define CS42L43B_DEVID_VAL					0x0042A43B
+#define CS42L44_DEVID_VAL					0x00042A44
 
 #define CS42L43B_DECIM_VOL_CTRL_CH1_CH2				0x00008280
 #define CS42L43B_DECIM_VOL_CTRL_CH3_CH4				0x00008284
-- 
2.53.0

