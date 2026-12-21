Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874203;
	b=1tjY54QlzzM7TMJAgtC6shLte90od3Lkg4mJv0WCwQvbYMMkEtiV9thPiL2My4Rw/Sr2
	 2FuJi8Yw1OSKyZYReDZA0+cvg/JRWCBgfuQju/N1ekVYHmSzg0A071SIxa7P664vw5liy
	 pYeeUnSAt1lIfUxle/dr0dvLyfvotffT36kNFLUlM7dyMQsY1+Wpx624dbeBDLeCfTjIa
	 sHiFRVkKTf0JCOk0xAO2Al5DzkYSuG4o3c4EyaU7H8+MQjGBZZwKCuXA0ZvXUVfgIn/p8
	 UUJnAchtmYRhSZQpECjW5M4I8Xlxc+wt5SjdeShbZDZ3SEYCtjT09tUB/QPGVM7BWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IKhe4aGLqu9sWqhAq2Rhbigw86rLyAekpVjgupOk/5E=;
	b=EDVuUkexOGIJkz6uB37AFH/S2npnJGfWyHdv2VO+n8RQrMsGE841voZHjO7dwzqZbjiP
	 QePa9s3jTwXU3kP3at2bAB+7cskJy8CKeun/UtDcxsZrAABK/DubWid9BpOG4ILGXKLJ2
	 ZYgZGtb7xrZM+kL4WjyvQ9wT1BgB4fNKw/uyRTOC3lBGnGwummczmMaunyIY06e4BY0kH
	 IWmRO+wo/U3d9d3LvObFMaMw6T7BbHgq3ok1/QKtn/tCMUYtuSDZ+PFPGPT8/U8fif/Tt
	 vnDdyauNEj8toMXs73gP3AmWfm6aw5SPqhGkcR7iW0ar4/ZqaEQ9Rfn19VdLvkLGCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDt5hon0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05F560F5663;
	Mon, 21 Dec 2026 17:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDt5hon0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533311F000DA;
	Mon, 21 Dec 2026 17:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874203;
	bh=IKhe4aGLqu9sWqhAq2Rhbigw86rLyAekpVjgupOk/5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dDt5hon0D5fZfrWAGiFzFD9yILEejhJlVNgi6FspQ2xJsFv1WcgK6K47zDngLT1sa
	 un/FgOYZs6tdmu9HNq464DiYFyyPnmOAELVoKURWDQUhkHwDECNQSwKRFGQnF/Ar3C
	 P3MYuRW+SeNgaql3g0Z+RCP0ABDwH6wkDnPLP5b9Yv/nAIN3NN+z/t37hRV2EtUkN/
	 Wao+u9gl/zZigk0AS1lbWPz7wmjseVZaD1LT3eJ8dEGCmZxP8aGbrEt+kzCPxs9KmG
	 fD8kI1RZmWl9lcqJDFEvXZE7aitRc4rhUxwlJpcsh6BekEfhHCMel5T/WzKWN+HQMi
	 zrYp2Jmq4738Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Marco Giunta <marco_giunta@outlook.it>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda: aw88399: Switch to use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 11:57:30 -0500
Message-ID: <20261221171316.1184659-535-sashal@kernel.org>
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

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

[ Upstream commit 7df0f9ee9c5a1aa70b9b34ec719324d2961cb7a7 ]

Replace acpi_get_first_physical_node() that is slated for removal
with acpi_bus_get_primary_device() that takes a reference to the
device it is about to return.

This addresses a potential use-after-free that may occur if the
device returned by acpi_get_first_physical_node() is removed right
after dropping its ACPI companion's physical_node_lock in that
function.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Marco Giunta <marco_giunta@outlook.it>
Link: https://patch.msgid.link/2568518.jE0xQCEvom@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7df0f9ee9c5a` to the checked-out **v7.3.6** tree. Its AW88399
driver takes a device reference after the ACPI lookup has released the
lock protecting that device. The replacement helper already exists in
v7.3.6 and takes the reference while holding the lock. The upstream
patch applies cleanly, and I compiled the patched driver object. Runtime
behavior on affected hardware remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: hda: aw88399`, verb **Switch**. The stated intent
is to use the reference-taking ACPI lookup in the amplifier probe. |
| 1.2 Tags | `Signed-off-by: Rafael J. Wysocki
<rafael.j.wysocki@intel.com>` · `Acked-by: Marco Giunta
<marco_giunta@outlook.it>` · `Link:
https://patch.msgid.link/2568518.jE0xQCEvom@rafael.j.wysocki`. No other
trailers are present. |
| 1.3 Body | The author describes a potential use-after-free if the
physical device is removed after lookup releases `physical_node_lock`.
The message gives no observed crash, reproducer, or affected version. |
| 1.4 Hidden fix | The subject reads like an API migration. The body
identifies a separate reason to take it for stable: the existing caller
has a gap between finding the device and acquiring its reference.
[Original submission](https://patch.msgid.link/2568518.jE0xQCEvom@rafael
.j.wysocki) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one hunk, one function, **+1/−2**. The
change is confined to `aw88399_hda_acpi_probe()`. [Driver source](
/home/sasha/linux-cve/sound/hda/codecs/side-codecs/aw88399_hda.c:212) |
| 2.2 Before and after | On the normal probe path,
`get_device(acpi_get_first_physical_node(adev))` acquires the reference
after the inner call returns. `acpi_bus_get_primary_device(adev)`
selects the same first node and calls `get_device()` before its mutex
guard goes out of scope. [Both helper
implementations](/home/sasha/linux-cve/drivers/acpi/bus.c:777) |
| 2.3 Mechanism | This is a reference-acquisition race.
`acpi_bind_one()` holds a reference for the physical-node association.
`acpi_unbind_one()` removes the entry under the same mutex, then drops
that reference. The old lookup returns a pointer without acquiring a
reference of its own. [ACPI binding and unbinding](/home/sasha/linux-
cve/drivers/acpi/glue.c:324) |
| 2.4 Quality | The new helper returns one owned reference or `NULL`.
The existing `__free(put_device)` balances that reference across all
returns, and the existing `-ENODEV` path handles `NULL`. The patch adds
no lock acquisition order or driver error path. [Cleanup
definition](/home/sasha/linux-cve/include/linux/device.h:1369) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame points to `5713fea91f18`, which
converted the release to automatic cleanup. Reading its parent history
shows that **`de7027c9149f` introduced the two-step lookup with the
driver**. Both commits are ancestors of `v7.3-rc1` and local `HEAD`, and
neither is an ancestor of `v7.2`. The first release series carrying this
driver bug was v7.3. |
| 3.2 `Fixes:` | No `Fixes:` trailer to follow. Inspection of the
driver-creation and cleanup diffs independently establishes the origin.
|
| 3.3 File history | The four local file commits cover driver creation,
two Lenovo enablement changes, and automatic cleanup. The cleanup
retained the same lookup expression. Upstream submitted this fix as
patch 11/17. |
| 3.4 Author | `MAINTAINERS` lists Rafael J. Wysocki as ACPI maintainer.
His related commits include `72530e1f72b0`, introducing the helper, and
`a9ba4dd2f18b` and `87ee7d704f69`, using it in ACPI platform and scan
code. Marco Giunta authored the original driver and acknowledged this
conversion. [ACPI maintainership](/home/sasha/linux-cve/MAINTAINERS:278)
|
| 3.5 Prerequisites | The functional prerequisite, `72530e1f72b0`, is an
ancestor of local `HEAD`. Series patch 1, `e7280ab196ba`, exposes the
header to builds without ACPI. The AW88399 I²C configuration requires
ACPI, and its existing include path already declares the helper. Patch
11 can stand alone here. [Driver Kconfig](/home/sasha/linux-
cve/sound/hda/codecs/side-codecs/Kconfig:20) · [Header
inclusion](/home/sasha/linux-cve/include/linux/acpi.h:30) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the upstream commit by
patch ID to **v1 11/17**. `b4 dig -a` found only v1. The saved thread
contains Giunta’s acknowledgement and no objection or stable nomination
for this patch. [Patch and discussion](https://lore.kernel.org/all/25685
18.jE0xQCEvom@rafael.j.wysocki/) |
| 4.2 Reviewers | `b4 dig -w` confirmed that the recipients included
sound maintainers Jaroslav Kysela and Takashi Iwai, `linux-sound`,
`linux-acpi`, and LKML. The patch-specific acknowledgement came from
Giunta. [Archived reply](https://lore.kernel.org/all/SN6PR19MB23030375FC
66A5E8F4296C9AFC832@SN6PR19MB2303.namprd19.prod.outlook.com/) |
| 4.3 Bug report | The commit link leads to the patch. Neither the patch
nor its reply reports a hardware failure or sanitizer finding. A
targeted archive search found no separate AW88399 crash report for this
issue. The number of affected users is unknown. |
| 4.4 Series | The cover letter calls out header visibility. Patches 10
and 12 convert CS35L41 and TAS2781, and patch 17 removes the old helper.
Those sibling conversions and the removal are unnecessary for this
driver change. [Series cover letter](https://lore.kernel.org/all/7995179
.EvYhyI6sBW@rafael.j.wysocki/) |
| 4.5 Stable discussion | Direct lore web requests returned HTTP 403.
The fallback archive search found no AW88399-specific stable discussion
mentioning this helper or lock. A later hardware-enablement thread
mentions the candidate because it shifts source lines. [Later
discussion](https://lists.openwall.net/linux-kernel/2026/10/10/376) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `aw88399_hda_acpi_probe()` is the sole changed
function. |
| 5.2 Callers | Its sole direct caller is `aw88399_hda_probe()`, reached
from the registered `aw88399_hda_i2c_probe()` callback during device
binding. [Common probe](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/aw88399_hda.c:260) · [I²C callback](/home/sasha/linux-
cve/sound/hda/codecs/side-codecs/aw88399_hda_i2c.c:14) |
| 5.3 Callees | The probe finds the first ACPI device matching
`AWDZ8399`, obtains its first physical device, releases the ACPI-device
reference, and uses the physical device’s handle to read `_SUB`. The
ACPI-device reference and the physical-device reference have distinct
lifetimes. [Probe body](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/aw88399_hda.c:196) |
| 5.4 Reachability | I²C device binding reaches the lookup. Device
deletion reaches `device_platform_notify_remove()`,
`acpi_device_notify_remove()`, and `acpi_unbind_one()`. The probe
performs a first-match lookup by hardware ID, so it cannot assume the
returned physical device is the I²C client already being probed.
Administrative driver binding is exposed through an owner-write-only
attribute. An unprivileged trigger was not established. [ACPI
lookup](/home/sasha/linux-cve/drivers/acpi/utils.c:1059) · [Device
deletion](/home/sasha/linux-cve/drivers/base/core.c:3970) · [Binding
attribute](/home/sasha/linux-cve/drivers/base/bus.c:277) |
| 5.5 Similar patterns | The local CS35L41 and TAS2781 I²C/SPI drivers
also use the two-step expression. Local ACPI platform code already pairs
the replacement helper with `__free(put_device)`, as proposed here.
[Existing use of the replacement](/home/sasha/linux-
cve/drivers/acpi/acpi_platform.c:148) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138`. The Makefile agrees. Both `HEAD` and the working file
have the exact upstream preimage blob, `11cef49230242`. [Affected
line](/home/sasha/linux-cve/sound/hda/codecs/side-
codecs/aw88399_hda.c:213) |
| 6.2 Backport difficulty | `git apply --check --index` passed. Applying
the patch to a temporary copy produced the exact upstream result blob,
`439ad45557a4d`. Kbuild compiled the patched x86-64 driver object, and
`nm` confirmed references to `acpi_bus_get_primary_device` and
`put_device`. No source adjustment was needed. |
| 6.3 Equivalent fix | Path-limited history found the earlier cleanup.
Reading the current caller and both helper implementations confirms that
the reference-acquisition gap is still present. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in reach. The changed code is the
ALSA HDA side-codec driver for the AW88399 amplifier. The shared ACPI
implementation is outside the diff. |
| 7.2 Activity | The 20 most recent local side-codec commits include
November fixes for CS35L41 ACPI reference handling and TAS2781
calibration. The narrower AW88399 file history contains four commits. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems that bind the AW88399 HDA I²C driver to
matching hardware. The tree includes Lenovo Legion models and an
`AWDZ8399` platform entry describing two amplifier instances. The driver
configuration depends on I²C, ACPI, and ASoC. [Platform
entry](/home/sasha/linux-cve/drivers/platform/x86/serial-multi-
instantiate.c:310) · [Lenovo model entries](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:8445) |
| 8.2 Trigger | Probe must overlap removal of the physical device
returned by the lookup, with its final reference released before the old
caller obtains one. The code establishes the ownership gap. Its
frequency on shipping hardware is unknown. |
| 8.3 Severity | **HIGH if triggered.** `get_device()` accesses the
device’s embedded kobject, so a stale pointer is a kernel memory-safety
failure. An actual crash, privilege escalation, or other observed
outcome is unverified. [Device reference
implementation](/home/sasha/linux-cve/drivers/base/core.c:3872) |
| 8.4 Trade-off | High consequence for the affected driver, narrow
exposure, and low backport risk. The patch closes the lifetime gap using
an existing exported helper, preserves the caller’s reference balance,
and compiled against the target tree. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the exact vulnerable
expression in v7.3.6, the verified teardown and reference semantics, the
available helper, the driver author’s acknowledgement, and the clean
application and compilation. The limits are the hardware-specific reach,
unknown incidence, and absence of a runtime test on an affected machine.

**9.2 Record:** Assessment against the [local stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Lock and ownership semantics
verified in source. Patched-object build passed. Test coverage was
compile-only. |
| Fixes a real bug affecting users | **PASS** | A supported hardware
probe performs a reference acquisition outside the lock protecting the
lookup. |
| Important issue | **PASS** | Potential kernel use-after-free on device
removal. |
| Small and contained | **PASS** | One driver function, +1/−2. |
| No new feature or API | **PASS** | Calls an existing GPL-exported
helper. |
| Applies to this tree | **PASS** | Exact preimage, successful
application check, exact result blob, and successful object build. |

**9.3 Record:** No exception category applies. This qualifies as a
driver memory-safety fix.

**9.4 Record:** The reference-lifetime correction has standalone value
for v7.3.6. The rest of the API migration is unnecessary for this
backport.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited upstream history. `git show`
verified the commit body, author, and three trailers against the
supplied candidate. |
| 2 | Compared both Git blobs and checked `--numstat`. Read both ACPI
lookup helpers, physical-node bind/unbind, `get_device()`, and the
cleanup definition to verify selection, locking, and reference balance.
|
| 3 | Used line-limited blame, read the original driver and cleanup
diffs, checked bounded file and author histories, and used `merge-base
--is-ancestor` to establish introduction and prerequisite availability.
Checked maintainer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig` with plain, `-a`, `-w`, and `-m` modes. Read the
cover letter, patch, acknowledgement, and sibling subjects. Direct web
fetches failed, so I checked archive mirrors and retried the targeted
queries through `b4`’s archive backend. The resulting searches
established no separate incident or stable-specific objection. |
| 5 | Semcode was unavailable. Source searches and direct reads located
the I²C caller, HID lookup, `_SUB` consumer, device-deletion callbacks,
binding permissions, and sibling lookup patterns. |
| 6 | Compared `git describe`, Makefile version, `HEAD` blob, and
working-file hash. Checked application against the index, applied the
diff in `/tmp`, verified the resulting hash, compiled the object with
Kbuild, and inspected its symbols with `nm`. The checked-out driver file
still matches `HEAD`. |
| 7 | Checked the file location, Kconfig, `MAINTAINERS`, and the latest
20 path-limited side-codec commits to establish scope and activity. |
| 8 | Checked the platform instance table, Lenovo model entries, and
driver-core lifetime paths. **Unverified:** real-world trigger
frequency, an unprivileged route, an observed crash, and runtime
behavior on AW88399 hardware. No matching ACPI device appeared on the
test host. |
| 9 | Read the local stable rules and checked the candidate’s upstream
ancestry. The recommendation rests on the target-tree code and build
evidence. |

**YES**

 sound/hda/codecs/side-codecs/aw88399_hda.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/aw88399_hda.c b/sound/hda/codecs/side-codecs/aw88399_hda.c
index 11cef49230242..439ad45557a4d 100644
--- a/sound/hda/codecs/side-codecs/aw88399_hda.c
+++ b/sound/hda/codecs/side-codecs/aw88399_hda.c
@@ -209,8 +209,7 @@ static int aw88399_hda_acpi_probe(struct aw88399_hda *aw88399)
 		return -ENODEV;
 	}
 
-	struct device *physdev __free(put_device) =
-		get_device(acpi_get_first_physical_node(adev));
+	struct device *physdev __free(put_device) = acpi_bus_get_primary_device(adev);
 	acpi_dev_put(adev);
 	if (!physdev)
 		return -ENODEV;
-- 
2.53.0

