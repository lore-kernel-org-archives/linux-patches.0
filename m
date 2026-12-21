Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874489;
	b=dPXVMBSdpdD4r8hQKtEnwPvKnedRLtNQxQ/4WFc344OlyLRmYuQ9ZD+/vu0i86rRwUrI
	 p2ucF/tj7hPT73/JIPP6MqabCL3BmpsKGIScZ6tN//EOTXMLiQz7V/EV+8QCw6smJlIba
	 xqKpig/xz3C0m+dutIS5dAxEGLynQsa8aqxFG1Rp7WJ6dTOdrZ6/RBgp65vNfPJPmf2vs
	 WTNaYEANEaUeIslmQQkHhX4UfWflcrXuPASYXx4NkK7BBJRH1Lr9H4QGql7IxwmPyCKoF
	 3tg/6irMAlUUP0X5CxO6LLvtsQI5AsyBt4VVpPGm8+4TKq+t3ZRBU2/KFzUqfQYrhQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Yr3Pd8zKuf+xKYuk7oStDBoJGi0/qDdTO4WhUbzIvLU=;
	b=xovDIabginMvMmUlclYr0zhKDi+KJWFeTXtfkUo742u3KLdc+F6VL7brUYtE/SlttnEG
	 HfcSkQVZazRvcuTmTD7KDOzz77M4K5rhadycaACC985aEkAkgyk0eygvsJIRl8KVtcA3C
	 gOhZRgkp/5e2474aqGjPiryPoqWTKnfg5seWw+R9rTg1mY9eOwgFvaFTKDba71iyikpmm
	 s7WYLy24t/wvXkgvX3YYQGx5UmfxRcDMZ2i4dG7k1ABZLUgQnPs88jIPBHo3OrrfQ+DjM
	 pNHG9KFDkMIstIOMp51ETDSP85PoBlZe+6nkSk+v6/A2kvDITm8IrlUi/4QHD0BOLHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjaCnIR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE1260A92E6;
	Mon, 21 Dec 2026 17:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjaCnIR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 556911F000E8;
	Mon, 21 Dec 2026 17:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874488;
	bh=Yr3Pd8zKuf+xKYuk7oStDBoJGi0/qDdTO4WhUbzIvLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TjaCnIR+V52nxvkE7nNRGL9WWkqw2QksyRTl7ndY6N5DXofuJT0Nm8Pi3tevWL+iB
	 JhgdGynubVB1ntnrWUVv6XwR9nuf974ps8yZJc77eo51Gcs2koqH6Pnjoo2piiwdyY
	 rYKrgIIxttZoigiCZKBpvDkE0JoOKiTa39DuaCUgpjAcEM2ZknjfmHaOyCWUuUIs4N
	 lyr+EeL/vMLBwrlYzer4jlYYWv8LXt8vld94oBi1BPUjPUrMJS3kEBFYkGhgS9yZwi
	 YvemH8lnVpTjJlS3kM/ZilXuwjCOt0C6ZK2f51Cry4qoMoknB75tpESdbavtp51DU7
	 U4mwwjoHMep4A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Harinn <prinn.dev@pm.me>,
	Mika Westerberg <westeri@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mika.westerberg@linux.intel.com,
	wsa@kernel.org,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] i2c: acpi: Force ASUE140D touchpads to 100 kHz
Date: Mon, 21 Dec 2026 12:00:10 -0500
Message-ID: <20261221171316.1184659-695-sashal@kernel.org>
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

From: Harinn <prinn.dev@pm.me>

[ Upstream commit 249fa862deccee0de8071e61fe9946f2fdeb3a8e ]

The ASUE140D touchpad on the ASUS Zenbook UX3404VC (BIOS UX3404VC.303)
starts lagging shortly after boot when the bus runs at the 400 kHz the
DSDT asks for, and only recovers after rebinding i2c-hid. Forcing
100 kHz fixes it.

Signed-off-by: Harinn <prinn.dev@pm.me>
Acked-by: Mika Westerberg <westeri@kernel.org>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261004-i2c-acpi-asue140d-100khz-v1-1-cc2dbad00470@pm.me
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `249fa862decce` to the checked-out Linux v7.3.6 tree.** Two
users reported that 100 kHz restored reliable input on ASUS laptops with
the `ASUE140D` touchpad. The upstream commit has a one-line context
conflict, but the author’s original posted patch applies cleanly to
v7.3.6. I compiled that version against the local kernel configuration.
[Original submission](https://lists.openwall.net/linux-
kernel/2026/10/04/382) · [Independent hardware
test](https://lkml.iu.edu/2610.1/15732.html)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `i2c: acpi:`. The verb is “Force.” The patch
  selects 100 kHz for adapters serving an `ASUE140D` touchpad.
- **1.2 Record:** The commit has four trailers. `Signed-off-by: Harinn
  <prinn.dev@pm.me>`, `Acked-by: Mika Westerberg <westeri@kernel.org>`,
  `Signed-off-by: Andi Shyti <andi.shyti@kernel.org>`, and the `Link`
  below. The independent `Tested-by` arrived later in the discussion.
  [Commit’s Link trailer](https://patch.msgid.link/20261004-i2c-acpi-
  asue140d-100khz-v1-1-cc2dbad00470@pm.me)
- **1.3 Record:** Harinn reported that the Zenbook UX3404VC, BIOS
  `UX3404VC.303`, requests 400 kHz in its DSDT. The touchpad starts
  lagging shortly after boot. Rebinding `i2c-hid` recovers it, and
  forcing 100 kHz resolves the symptom. The message identifies neither a
  first affected kernel nor the electrical or firmware cause. [Original
  report](https://lists.openwall.net/linux-kernel/2026/10/04/382)
- **1.4 Record:** This is an explicit hardware workaround. The author
  describes both the user-visible failure and the result of changing the
  bus speed.

### Phase 2 — Diff

- **2.1 Record:** One file, one insertion, zero deletions. The sole hunk
  adds `{ "ASUE140D", 0 },` to `i2c_acpi_force_100khz_device_ids[]`. It
  changes no function body. [Local quirk table](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-acpi.c:359)
- **2.2 Record:** Before the change, this ID contributes no override, so
  the reported configuration can select 400 kHz. Afterward, an ACPI
  match on the adapter sets `force_speed` to
  `I2C_MAX_STANDARD_MODE_FREQ`, defined as 100,000 Hz. The lookup
  returns the forced rate ahead of the firmware-derived minimum. This
  happens during bus configuration. [Speed lookup](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-acpi.c:381) · [Frequency
  definition](/home/sasha/linux-cve/include/linux/i2c.h:44)
- **2.3 Record:** The bug category is hardware compatibility. The fix
  reuses the existing ACPI speed override for a touchpad reported to
  malfunction at its firmware-requested rate.
- **2.4 Record:** The change is minimal and uses the same initializer as
  neighboring entries. Its material risk is scope: the ID match has no
  model or BIOS restriction, and the selected speed applies to the
  adapter, including any other clients on it. [Adapter filtering and
  override](/home/sasha/linux-cve/drivers/i2c/i2c-core-acpi.c:390)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `bfd74cd1fbc02` as the commit that
  introduced the 100 kHz table and match logic, first present in
  mainline v6.14. It added a workaround for `ELAN06FA`. The history and
  reports do not establish a Linux commit that introduced the `ASUE140D`
  hardware symptom.
- **3.2 Record:** The candidate has no `Fixes:` target to follow.
- **3.3 Record:** Local history shows analogous additions for `DLL0945`
  (`0b7c9528facdb`), `ELAN0678` (`9998e388be993`), and `ELAN1300`
  (`9e9762e578db7`). The upstream parent also has `DELL0A86` from
  `6bbac64095dfa`. That commit added a separate ID on the adjacent line.
- **3.4 Record:** The author-email search in upstream `drivers/i2c`
  found this candidate only. Local `MAINTAINERS` identifies Mika
  Westerberg as the maintainer of this exact file and Andi Shyti as I²C
  subsystem maintainer. [I²C ACPI maintainership](/home/sasha/linux-
  cve/MAINTAINERS:12231) · [I²C subsystem
  maintainership](/home/sasha/linux-cve/MAINTAINERS:12288)
- **3.5 Record:** The speed table, matcher, constant, and consumer are
  present in v7.3.6. `DELL0A86` is a patch-context difference only. The
  successful application and build without that entry verify the ASUS
  fix is standalone.

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig` found the October 4 v1 submission. Mika
  acknowledged it. Andi reported resolving a small context conflict and
  asked the author to use the subsystem development base and a full name
  for future submissions. The four-message thread contains no technical
  objection. [Submission](https://patch.msgid.link/20261004-i2c-acpi-
  asue140d-100khz-v1-1-cc2dbad00470@pm.me) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/10/06/1084)
- **4.2 Record:** `b4 dig -w` and the message headers confirm that both
  maintainers were addressed, with `linux-i2c`, `linux-acpi`, and
  `linux-kernel` copied. [Original
  headers](https://lists.openwall.net/linux-kernel/2026/10/04/382)
- **4.3 Record:** James Heppell independently identified the same ACPI
  ID on a Zenbook Flip UP3404VA. His touchpad could become unresponsive,
  most often after leaving tablet mode, until a rebind or restart. He
  built Fedora’s 7.2.10 kernel with the patch, reported that it appeared
  to resolve the issue, and supplied `Tested-by: James Heppell
  <formularsumo@outlook.com>`. That gives two identified machines with
  this ID. [Hardware test](https://lkml.iu.edu/2610.1/15732.html) · [KDE
  bug 480671](https://bugs.kde.org/show_bug.cgi?id=480671)
- **4.4 Record:** `b4 dig -a` returned one revision of one patch. The
  posted diff places the ASUS entry immediately before `DLL0945`,
  exactly the context available locally. [Posted
  diff](https://lists.openwall.net/linux-kernel/2026/10/04/382)
- **4.5 Record:** Heppell explicitly requested a stable backport in his
  test reply. The searchable stable-list mirror returned no separate
  result for `ASUE140D` or `UX3404VC`. [Stable
  request](https://lkml.iu.edu/2610.1/15732.html)

### Phase 5 — Code semantics

- **5.1 Record:** Only the ID table changes. Its direct reader is
  `i2c_acpi_lookup_speed()`, the callback passed to
  `acpi_walk_namespace()` by `i2c_acpi_find_bus_speed()`. [Callback
  registration](/home/sasha/linux-cve/drivers/i2c/i2c-core-acpi.c:429)
- **5.2 Record:** Local callers of the speed helper include DesignWare,
  AMD MP2, LS2X, SynQuacer, USBIO, and Zhaoxin I²C drivers, plus the
  Atmel I²C crypto client’s probe. The ACPI callback checks the adapter
  handle before applying an ID match. [Adapter check](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-acpi.c:390)
- **5.3 Record:** `i2c_acpi_do_lookup()` reads the device resources.
  `i2c_acpi_fill_info()` records the resource’s adapter handle and
  `connection_speed`. The callback then calls `acpi_match_device_ids()`
  to select an override. [Resource decoding](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-acpi.c:107) · [ID match](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-acpi.c:399)
- **5.4 Record:** One verified path starts at `dw_i2c_plat_probe()`,
  passes through `i2c_dw_fw_parse_and_configure()`,
  `i2c_dw_adjust_bus_speed()`, and `i2c_dw_acpi_round_bus_speed()`, then
  reaches the ACPI helper. Thus probe can configure the rate before
  ordinary touchpad use. The reports establish user-visible reachability
  without a special userspace operation. [Platform
  probe](/home/sasha/linux-cve/drivers/i2c/busses/i2c-designware-
  platdrv.c:133) · [Speed selection](/home/sasha/linux-
  cve/drivers/i2c/busses/i2c-designware-common.c:467)
- **5.5 Record:** Four local touchpad IDs already use the same 100 kHz
  path. The adjacent `MSSL1680` table uses the same matching mechanism
  for a 400 kHz override. [Sibling quirks](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-acpi.c:346)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. The checkout contains the
  affected speed-selection path and lacks the `ASUE140D` entry. [Local
  table](/home/sasha/linux-cve/drivers/i2c/i2c-core-acpi.c:359)
- **6.2 Record:** `git apply --check` on the committed diff failed at
  the missing `DELL0A86` context line. A three-way file merge isolated
  the same conflict. The original v1 passed `git apply --check --index`,
  and applying it to a temporary copy of the `HEAD` file produced
  exactly one insertion before `DLL0945`. Kbuild compiled the patched
  object, and the object contained `ASUE140D`.
- **6.3 Record:** Local driver and x86 source searches found no
  `ASUE140D`, `UX3404VC`, or `UP3404VA` match. File history identified
  the sibling quirks and an unrelated adapter-reference fix. I found no
  equivalent local workaround.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, I²C core ACPI support. Several drivers
  consume this helper, while this change takes effect on adapters with a
  matching device. [I²C ACPI support](/home/sasha/linux-
  cve/MAINTAINERS:12231)
- **7.2 Record:** The subsystem is active. The latest 20 local
  `drivers/i2c` commits include controller and ACPI fixes in November
  2026. The specific 100 kHz mechanism predates that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is hardware- and
  configuration-specific. The I²C core builds this file with
  `CONFIG_ACPI`; the local configuration enables both I²C and ACPI. The
  two documented ASUS machines identify their touchpad as `ASUE140D`.
  [Build rule](/home/sasha/linux-cve/drivers/i2c/Makefile:7) ·
  [Independent report](https://lkml.iu.edu/2610.1/15732.html)
- **8.2 Record:** The reported triggers are ordinary use shortly after
  boot and, on the convertible, returning from tablet mode. A user can
  experience the failure without privileges. Neither report gives a
  failure rate per boot or mode switch. [Original
  report](https://lists.openwall.net/linux-kernel/2026/10/04/382) ·
  [Convertible report](https://bugs.kde.org/show_bug.cgi?id=480671)
- **8.3 Record:** **MEDIUM severity.** Persistent pointer lag or loss of
  the built-in pointing device is a functional failure requiring
  recovery. The reports describe input failure without a kernel crash or
  data loss. [Hardware reports](https://lkml.iu.edu/2610.1/15732.html)
- **8.4 Record:** **High benefit on affected machines, low regression
  risk.** Two same-ID machines benefited. The residual risk is lower
  bandwidth for another client on the bus or a different implementation
  using the same ID. That concern has precedent: a tester measured lost
  frames from a 100 kHz quirk on a different touchpad ID, `DLL0945`. The
  reviewed `ASUE140D` thread contains no such report. [Related quirk
  investigation](https://lists.openwall.net/linux-
  kernel/2026/11/19/2014)

### Phase 9 — Synthesis

- **9.1 Record:** The evidence for backporting is the reported loss of
  usable input, independent testing, file-maintainer acknowledgment, an
  existing quirk mechanism, and a verified one-line backport. The
  counterweight is adapter-wide speed selection across machines sharing
  the ID. The physical cause, first affected kernel, and behavior on
  other `ASUE140D` implementations remain unverified.
- **9.2 Record:** The six stable criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing matcher selects 100,000
Hz. Two hardware reports support the workaround, and the local object
compiled. |
| Fixes a real user bug | PASS | Lag on UX3404VC and unresponsive input
on UP3404VA. |
| Important issue | PASS | Loss of reliable built-in input qualifies as
a real hardware quirk under the local rules. |
| Small and contained | PASS | One initializer, one file, zero
deletions. |
| No new feature or API | PASS | Uses an existing internal table and
speed-selection path. |
| Applies to the local tree | PASS | The original posted hunk applies
cleanly and builds on v7.3.6. |

- **9.3 Record:** The applicable exception is a hardware-specific
  workaround in existing code.
- **9.4 Record:** Use the posted v1 hunk to add `ASUE140D` immediately
  before `DLL0945`. It delivers the upstream behavior on this checkout
  without importing the unrelated Dell entry. [Applicable
  patch](https://lists.openwall.net/linux-kernel/2026/10/04/382)

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Resolved the subject with path-limited Git searches. `git show`
confirmed the SHA, message, author, committer, and four trailers. |
| 2 | Inspected `git show --numstat --patch`, the local table, matcher,
return path, and frequency definitions. Confirmed one data-only
insertion and adapter-level scope. |
| 3 | Ran line-range blame, path-limited file and author history,
targeted commit inspection, and ancestry checks. Confirmed the quirk
infrastructure is in `HEAD`, first present in mainline v6.14, and that
`DELL0A86` is an independent addition. Checked both maintainer entries.
|
| 4 | Ran `b4 dig` and its `-a`, `-w`, and `-m` modes. Exact patch-ID
lookup returned a server error, but subject/author matching recovered v1
and all four messages. Direct lore web requests were unavailable. Read
the saved thread, public mirrors, KDE report, and stable-list mirror
search results. |
| 5 | Searched local call sites and read the ACPI lookup, resource
parser, and DesignWare probe and speed-selection functions. Confirmed
the call chain, adapter check, seven driver consumers, and sibling
quirks. |
| 6 | Checked `git describe`, `HEAD`, Makefile version, local file
history, source identifiers, and the diff against the upstream parent.
Tested both patch forms and the three-way merge. Applied v1 to a
temporary `HEAD` copy, verified its exact contents, compiled `i2c-core-
acpi.o`, and checked the resulting object for the ID. The tracked source
matched `HEAD` afterward. |
| 7 | Read local `MAINTAINERS` and the latest 20 path-limited I²C
commits to verify ownership and subsystem activity. |
| 8 | Checked the Kbuild rule and local configuration. Compared the two
ASUS reports and the separate Dell report to distinguish observed impact
from residual risk. |
| 9 | Checked the local stable rules against the reviewed diff, hardware
evidence, apply checks, and object build. **Unverified:** runtime
behavior on this exact v7.3.6 build, the physical cause, the first
affected kernel, and the wider affected population. |

**YES**

 drivers/i2c/i2c-core-acpi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/i2c-core-acpi.c b/drivers/i2c/i2c-core-acpi.c
index 55830f629785b..c1e1acf44c6d1 100644
--- a/drivers/i2c/i2c-core-acpi.c
+++ b/drivers/i2c/i2c-core-acpi.c
@@ -371,6 +371,7 @@ static const struct acpi_device_id i2c_acpi_force_100khz_device_ids[] = {
 	 * the device works without issues on Windows at what is expected to be
 	 * a 400KHz frequency. The root cause of the issue is not known.
 	 */
+	{ "ASUE140D", 0 },
 	{ "DELL0A86", 0 },
 	{ "DLL0945", 0 },
 	{ "ELAN0678", 0 },
-- 
2.53.0

