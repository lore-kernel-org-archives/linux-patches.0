Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875169;
	b=YxW8PBo/QD7MSoX2HwVgyN+kYq3gMVJrYs2Pq1MmF6133ybPX2476CIrOB9tjxii+QVG
	 VB3BuQzobcb5cxZ6luEIIvCcyzBNJsg7HE69jaAjuKGumFmObXN+G21MyKaPBxGCQ8k+F
	 YgFVxogzxf1IF+aXOZtr6cYMbDJmBPAiSvNoCnSeh6zsqW0AB3spblfFNta/UhpdrWvIo
	 1CAsrH7p0CN/XGRqg6+LVEfGClI1+kMht9BnkMlxfv1L6XZ9mXRwrNCcEMLUWCl/p3t7N
	 m+XI4LdR47zP//ptAD7dA7kSkzqBlX45RZ5QIQOJzYgs1gBd5Ob/W9Rl8aKxyVdHQxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=N8Htt1rjlFBy4kCKE34ExI2qUsgCw8q8SYuN2wY+BwE=;
	b=ebu23Li7vol065pd925TEWpkaKqUUoHX1EHHzR3O6V83oZCRudKflKOuyKJEGqGrUTyt
	 iFcT0O2hPUxjP7rhvemtV+XNPwGEacl8LZdqMOt5VduCY14e3H+uUjb/hhTRdoPmpZQFt
	 eapcLUz+c4KWnvdA3c9kYc7rslZaPwB8ewRYJ1Wh3jq8UhalefkalSIOwOr6E01/sbFxH
	 TYygecIngkdidJSu+TKMrwXTbEtJpmQRmWYJ0x/8zEbY/uQZDuQAR3q3qEg6+kB/Hlc+b
	 0rcQ6hPma0LmqYrmij/i73hDDXpcLpjHyrEnkliATkJWBo1YtxbO61cG8IWDkmX4nWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VglZSCsp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F79260CF5DC;
	Mon, 21 Dec 2026 17:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VglZSCsp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74DA1F000DA;
	Mon, 21 Dec 2026 17:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875168;
	bh=N8Htt1rjlFBy4kCKE34ExI2qUsgCw8q8SYuN2wY+BwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VglZSCsp6TrGcYIMTv6BkDFdSk7s3V4FvQYTHbZ0F+86TbXm968azMJpiS/bM2hQ5
	 Nna7Y5oekF9GvHRTNjWxbvVsRDATmW/WqRMFbMW2QuWW7eVhiFXQOQM9p6RW+Gi+Ds
	 38QvaADL96gFbSO6zdR08EZMr8PDl6fxau4bM5j6At5wWFCP6DczM4/VqS5P7jncEB
	 Rbp5EU1jArfrBwVoHRWfVfheGsAZm1kHeYOwSysW9lOPpPotMvOaqYUuSiGP6GNUfR
	 KZGEU0pRsDMFbovt8o75b46hCz3MfdI0lEK/kU0ORYcoXewX+paLG/LAcosq2kigbm
	 ygwNijVqjVeBg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] soundwire: dmi-quirks: Disable ghost Realtek on Lenovo Yoga 7 Pro
Date: Mon, 21 Dec 2026 12:06:34 -0500
Message-ID: <20261221171316.1184659-1079-sashal@kernel.org>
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

From: Bard Liao <yung-chuan.liao@linux.intel.com>

[ Upstream commit 21f4552fbaafa75628ed7bf7693303920da0545c ]

Another Lenovo module that has a Realtek device in the ACPI that
doesn't exist in the physical hardware.

Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Link: https://patch.msgid.link/20260928105640.3014318-2-yung-chuan.liao@linux.intel.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `21f4552fbaaf` to the checked-out v7.3.6 tree.** On the
Lenovo Yoga Pro 7 15IPH11 (`83SN`), firmware advertises a nonexistent
RT722 codec. A user reported that a duplicate sysfs entry then prevents
the internal sound card from initializing. This tree already has the
correct RT722 address filter. The candidate adds the missing model
match, and the seven-line change passed a local build and focused
enumeration tests. [Hardware report and maintainer
response](https://lore-kernel.gnuweeb.org/alsa-devel/SJ2PR11MB842439739B
72707C25A955FFFF9D2@SJ2PR11MB8424.namprd11.prod.outlook.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** `soundwire: dmi-quirks`. **Action:** “Disable.”
The subject identifies the ghost Realtek device and the affected Lenovo
model. |
| 1.2 | The complete trailers are `Signed-off-by: Bard Liao <yung-
chuan.liao@linux.intel.com>`, `Link:` to the September 28 submission,
and `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. There are no other
trailers. [Linked
submission](https://patch.msgid.link/20260928105640.3014318-2-yung-
chuan.liao@linux.intel.com) |
| 1.3 | The body identifies the root cause as an ACPI device with no
physical counterpart. It gives no kernel version, error message, or test
result. The probe failure is documented separately in the hardware
report. |
| 1.4 | This is an explicit firmware workaround. The short message
understates its impact on sound-card registration. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One hunk, one file, **7 additions and 0 deletions** in
`drivers/soundwire/dmi-quirks.c`. It adds one `adr_remap_quirk_table[]`
entry and changes no function. |
| 2.2 | Before the change, `83SN` retains the ACPI address
`0x000330025d072201`. Afterward, the `LENOVO` vendor and `83SN` product
match selects `ghost_realtek`, which maps that link-3 RT722 address to
zero. `find_slave()` then skips the child before registration. [Address
map](/home/sasha/linux-cve/drivers/soundwire/dmi-quirks.c:105) ·
[Enumeration check](/home/sasha/linux-cve/drivers/soundwire/slave.c:125)
|
| 2.3 | **Hardware-description bug.** Suppressing the phantom codec
during discovery keeps it out of the peripheral list used to construct
the sound card. |
| 2.4 | The fix reuses the same map as neighboring Lenovo entries. Its
scope is narrow, with one qualification: `DMI_MATCH` uses substring
matching for both fields. The subsequent codec-address comparison is
exact. [DMI matching](/home/sasha/linux-
cve/drivers/firmware/dmi_scan.c:847) · [Address
comparison](/home/sasha/linux-cve/drivers/soundwire/dmi-quirks.c:251) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies `4dab2b904414f` as the addition of
`ghost_realtek` and the `83QK` and `83SF` entries. Release ancestry
places that workaround first in v7.2. The firmware defect’s introduction
date is unknown. |
| 3.2 | No `Fixes:` target was supplied. The original workaround
documents that an ACPI-only codec confuses sound-card construction from
firmware topology. |
| 3.3 | File history shows other model-specific uses of the same map,
including `ca02ffd4975ca` and `6d49beec658f6`. The September submission
is a two-patch series. The candidate stands independently. |
| 3.4 | `MAINTAINERS` lists both author Bard Liao and signer Vinod Koul
as SoundWire maintainers. Liao’s local subsystem history includes
`b7a5d101d7d26`, which added the global ghost-address list.
[Maintainers](/home/sasha/linux-cve/MAINTAINERS:25714) |
| 3.5 | The address map, Intel override callback, and zero-address skip
all exist at `HEAD`. The neighboring upstream `83QM` entry is patch
context only. |

### Phase 4 — Mailing lists and hardware evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the patch ID. `-a` found a September 11
standalone posting and a September 28 resend as patch 1/2, both labeled
v1. The latter matches the commit. The retrieved thread contains Koul’s
acknowledgment of application to his subsystem tree and no objection or
stable nomination for patch 1. [First
posting](https://lists.openwall.net/linux-kernel/2026/09/11/102) ·
[Series response](https://lkml.indiana.edu/hypermail/linux/kernel/2610.0
/05583.html) |
| 4.2 | `b4 dig -w` and the message headers show the resend went to
Vinod Koul and `linux-sound`, with `linux-kernel`, Pierre-Louis Bossart,
Peter Ujfalusi, and Bard Liao copied. Charles Keepax’s `Reviewed-by`
reply explicitly names patch **2/2**. |
| 4.3 | Fabio Lima reported a duplicate sysfs entry during probe and
failure of internal audio on `LENOVO 83SN`. Liao identified this exact
commit as the fix. A separate hardware report documents the real RT721,
phantom RT722, duplicate `SDW3-Playback-SimpleJack` name, and an
equivalent DMI/address workaround. The total affected population is
unknown. [Mailing-list report](https://lore-kernel.gnuweeb.org/alsa-deve
l/SJ2PR11MB842439739B72707C25A955FFFF9D2@SJ2PR11MB8424.namprd11.prod.out
look.com/) · [Hardware test and
findings](https://github.com/tpsteiner/yoga-83sn-speaker-fix#the-issue)
|
| 4.4 | Patch 2, `e0cb731652a1b`, addresses a different codec, the RT711
on a Yoga Slim 7. Patch 1 uses none of its changes. [Series response](ht
tps://lkml.indiana.edu/hypermail/linux/kernel/2610.0/05583.html) |
| 4.5 | No stable-specific nomination or objection was verified. Direct
stable-archive queries returned HTTP 403/404, and the indexed search
found no relevant stable discussion. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The changed object is `adr_remap_quirk_table[]`. Its consumer is
`sdw_dmi_override_adr()`. |
| 5.2 | Intel installs that function as `.override_adr`. `find_slave()`
invokes it during ACPI discovery, including the duplicate-child check.
[Intel callback](/home/sasha/linux-
cve/drivers/soundwire/intel_auxdevice.c:289) · [ACPI
callers](/home/sasha/linux-cve/drivers/soundwire/slave.c:149) |
| 5.3 | The override calls `dmi_first_match()` and looks up the supplied
address in the selected map. `sdw_acpi_find_one()` returns before
`sdw_slave_add()` when `find_slave()` rejects the zero address. [Local
discovery path](/home/sasha/linux-cve/drivers/soundwire/slave.c:181) |
| 5.4 | The call path is `intel_link_probe()` → `sdw_bus_master_add()` →
`sdw_acpi_find_slaves()` → `sdw_acpi_find_one()` → `find_slave()`. Intel
collects the resulting slaves for SOF machine selection. This happens
during driver probe without a userspace audio request. [Bus
registration](/home/sasha/linux-cve/drivers/soundwire/bus.c:130) ·
[Peripheral collection](/home/sasha/linux-
cve/drivers/soundwire/intel_init.c:263) · [SOF machine
selection](/home/sasha/linux-cve/sound/soc/sof/intel/hda.c:1423) |
| 5.5 | Local Lenovo products `83QK` and `83SF` already use this exact
RT722 map. The global ghost list covers a different address. [Local
Lenovo entries](/home/sasha/linux-cve/drivers/soundwire/dmi-
quirks.c:224) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138e`.
The target file, address map, and enumeration path exist. The local
quirk table lacks `83SN`. |
| 6.2 | **Use the commit’s standard diff.** `git apply --check` passed
at a five-line offset. Applying it to a temporary copy inserted `83SN`
between `83QK` and `83SF`, with exactly seven additions. The supplied
20-line-context diff failed, and a three-way file merge conflicted
around the missing `83QM` context. No code adjustment or prerequisite
backport is needed. |
| 6.3 | Scoped code and history searches found no equivalent local
`83SN` fix. The baseline test confirmed that the checkout still accepts
the phantom address. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. The affected object belongs to
the Intel SoundWire driver and the quirk selects a particular laptop
model. [Build wiring](/home/sasha/linux-
cve/drivers/soundwire/Makefile:30) |
| 7.2 | The latest 20 local SoundWire commits show active work on
controller drivers, stream validation, and model-specific quirks. The
Lenovo change follows an established table pattern. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users run the Intel SoundWire/ACPI audio path on a
matching Lenovo `83SN` whose firmware advertises the phantom RT722.
[Driver configuration](/home/sasha/linux-
cve/drivers/soundwire/Kconfig:36) |
| 8.2 | Normal driver probe encounters the bad firmware description.
Timing and unprivileged user actions are unnecessary. |
| 8.3 | **HIGH functional severity on the affected laptop.** The
reported collision prevents the internal sound card from registering.
This establishes user impact independently of any crash or security
claim. [Hardware report](https://lore-kernel.gnuweeb.org/alsa-devel/SJ2P
R11MB842439739B72707C25A955FFFF9D2@SJ2PR11MB8424.namprd11.prod.outlook.c
om/) |
| 8.4 | **High benefit for affected users, low regression risk.** The
fix removes the false device early. Tests preserved the RT721 address,
an RT722 address on another link, and behavior on control systems. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 | **For:** model-specific failure report, maintainer
identification of the fix, existing local mechanism, successful build
and behavior tests. **Against:** limited model coverage, substring
matching, and a context conflict if using a three-way merge.
**Unverified:** an on-hardware boot of this exact v7.3.6 build, the
first affected firmware revision, and stable-list discussion. |
| 9.2 | **1. Correct and tested — PASS.** Patched object built, focused
tests passed, and equivalent hardware behavior is documented. **2. Real
user bug — PASS.** Internal audio probe failure reported on `83SN`. **3.
Important issue — PASS.** Loss of the internal sound card. **4. Small
and contained — PASS.** Seven lines in one table. **5. No new feature or
API — PASS.** Existing address map reused. **6. Applies locally —
PASS.** Standard diff applied and its result was tested. |
| 9.3 | **Hardware quirk/workaround.** The local stable rules explicitly
include hardware quirks that fix real user problems. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.4 | The benefit of fixing a documented sound-card registration
failure outweighs the narrow matching risk in this tree. |

### Verification

- **Phase 1:** Located the non-merge commit on `origin/master` with a
  path-limited subject search. Read its full message and all three
  trailers with `git show`.
- **Phase 2:** Checked `git show --numstat`, the full hunk, the local
  address map, and the DMI matching implementation. Confirmed one table
  entry, two DMI conditions, and one exact codec address.
- **Phase 3:** Ran scoped blame, file history, author history, helper-
  name searches, and release ancestry checks. Read the original
  workaround and related commits. Verified the maintainers against the
  local `MAINTAINERS` file.
- **Phase 4:** Ran `b4 dig`, `-a`, `-w`, and `-m`. Initial HTTP 503
  failures for recipient and thread retrieval were recovered on retry.
  Read the five-message series mailbox, the earlier submission, the
  independent hardware report, and Liao’s reply. Direct stable-list
  searches remained inconclusive.
- **Phase 5:** Traced the callback, both `find_slave()` callers, slave
  registration, Intel peripheral collection, and SOF machine selection
  in local source. Compared the sibling Lenovo entries and global map.
- **Phase 6:** Verified `HEAD` against the Makefile, checked local
  history and ancestry, tested both patch context widths, and tested a
  three-way file merge. Inspected the successfully patched temporary
  copy and confirmed the checkout’s source file was unchanged.
- **Phase 7:** Read the SoundWire Kconfig, Makefile, subsystem
  maintainer entry, and latest 20 path-limited subsystem commits.
- **Phase 8:** Built the patched `dmi-quirks.o` with the local kernel
  build system. Ran the local DMI matching, address override, and
  `find_slave()` code with simulated firmware inputs. **8/8 cases passed
  before and 8/8 after.** Only the target model’s link-3 RT722 changed
  from accepted to skipped. These were object and logic tests; the
  hardware evidence comes from the cited reports.
- **Phase 9:** Checked the six requested criteria against the local
  stable rules, the verified patch result, and the documented hardware
  failure.

**YES**

 drivers/soundwire/dmi-quirks.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soundwire/dmi-quirks.c b/drivers/soundwire/dmi-quirks.c
index 62a10398a973d..7156261743678 100644
--- a/drivers/soundwire/dmi-quirks.c
+++ b/drivers/soundwire/dmi-quirks.c
@@ -249,6 +249,13 @@ static const struct dmi_system_id adr_remap_quirk_table[] = {
 		},
 		.driver_data = (void *)ghost_realtek,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83SN"),
+		},
+		.driver_data = (void *)ghost_realtek,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-- 
2.53.0

