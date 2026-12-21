Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873538;
	b=fnsmmVtnFUEolpGi8HIFBNaCHqtigaORync/uwkBX1PHTjPJzLvuDGp0waLnsLV7hbC0
	 PnFJLXi+z2WbiJQ0+2/tu+avo6UxkMCPT1gvAn7gqYl5zIJJvK3BxNoeMKlMVmoiJ2+ms
	 wQy2xKPRgtrp0H7+hY7C4BNQ+oiJDOLBpBAfP/SiTacKmYxHJtrIEs7kQtx8ITpgdGEjG
	 CE7yEnlGU0dy/iBRHxJV0Gnl1bLWXsmzBnPaVqhlbo52+QVbQwtd53Yb0CUsk52KuLM01
	 yCZ6KeRRylfE7Dqx2yK/o/J20j6LL0lk5JofEYEkSlxBJRLmI7Wqb7VJUz4Lv79szYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hGwpq6+M8pSDJGNWu3L9ZSvAyDYgCUZ4n7YWpmEcdIM=;
	b=l+iWzVYvA/Y1zftacZzhNeB5Qd8XBSUlPv53Itd8gWFpv7N83YUrs+t8B6R/AJlhvEPF
	 DgeDcerudG9sU9dkedtEP+pkobJkHkS6ZJBi2uM5BxbmsuGJMrfxWs3+jKAGhF4c0QxFa
	 +VdVqJ20wgJbwJRH2ztc+XzJxjbPbI94grzhaO8pulR9b0ymnJzZra/a+nSPd+WNpGyLo
	 QdAVjFZ+b9jvdaGezPdp+5decIJi4HYMB91CRmp/og1zMiiNlOW6l1z3LllsBXeZNNZaI
	 HDYzr7iRPva2B9nt2h+FuJ45PImecojwHvye79fKLJsfpfLl/Wla3zC4bIm6saRg9UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXEhyW+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A9C608EA91;
	Mon, 21 Dec 2026 17:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXEhyW+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324691F000DC;
	Mon, 21 Dec 2026 17:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873537;
	bh=hGwpq6+M8pSDJGNWu3L9ZSvAyDYgCUZ4n7YWpmEcdIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iXEhyW+tz7/Fz54sdZdOUTwwPOhLNA6DQpzkDyMLSZbqVoN9N+LagOp9SWypAaBBA
	 1KzarMtwy/uuRrBf8EG0dd1yRZzn9IxSptacOfOmGoQEC/JmXpcVYMG21BjXfWsNqb
	 oAGZLbgSzFgkad9mE9+cP5Gmij/69GegCXUXd+yraoptNe2MCFVdMXHLF/KK2ywbUp
	 qw24xM4C/2NAShjtiwnJFkwfvXdyHNBWlSuL9wn4OpuqaZMBom+Zj/p3sMhZ9+1Hhb
	 11MMuZChR8q+uKtJ72TjPFVpfUjHOCnXxkNpVqeQvoQO0vwTEVwzpaPXOIWtPdW3HE
	 n20Nr4+2hoT4w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] platform/x86: apple-gmux: Switch to use acpi_bus_get_primary_device()
Date: Mon, 21 Dec 2026 11:51:39 -0500
Message-ID: <20261221171316.1184659-184-sashal@kernel.org>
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

[ Upstream commit 7a4c8ddba1dcf7c63b329d81de1d494188e5d2b0 ]

Replace acpi_get_first_physical_node() that is slated for removal
with acpi_bus_get_primary_device() that takes a reference to the
device it is about to return.

This addresses a potential use-after-free that may occur if the
device returned by acpi_get_first_physical_node() is removed right
after dropping its ACPI companion's physical_node_lock in that
function.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Link: https://patch.msgid.link/2287208.Mh6RI2rZIc@rafael.j.wysocki
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7a4c8ddba1dc` to the checked-out v7.3.6 tree.** Its GMUX
detection code takes a device reference after the ACPI lookup has
released the lock protecting that device. The replacement helper already
exists in v7.3.6 and takes the reference while holding the lock. The
one-line patch applies cleanly, and a real caller compiled with GMUX
enabled. [GMUX lookup](/home/sasha/linux-cve/include/linux/apple-
gmux.h:112) · [ACPI helper](/home/sasha/linux-
cve/drivers/acpi/bus.c:801)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** The subject prefix is `platform/x86: apple-gmux`, the
  action is “Switch,” and the stated intent is to use
  `acpi_bus_get_primary_device()` for GMUX detection. A path-limited
  history search identified upstream commit
  `7a4c8ddba1dcf7c63b329d81de1d494188e5d2b0`. [Original
  submission](https://lkml.iu.edu/2609.2/14874.html)
- **1.2 Record:** `git show` found three trailers: `Signed-off-by:
  Rafael J. Wysocki <rafael.j.wysocki@intel.com>`, `Reviewed-by: Hans de
  Goede <johannes.goede@oss.qualcomm.com>`, and `Link:
  https://patch.msgid.link/2287208.Mh6RI2rZIc@rafael.j.wysocki`. There
  is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer.
- **1.3 Record:** The author describes a potential use-after-free if the
  physical device is removed after the old helper releases
  `physical_node_lock`. The message gives no affected version, observed
  crash, stack trace, or reproducer. [Original
  submission](https://lkml.iu.edu/2609.2/14874.html)
- **1.4 Record:** The API migration fixes a lifetime bug explicitly
  described in the body. The important change is when the caller
  acquires ownership of the returned device.

### Phase 2 — Diff and correctness

- **2.1 Record:** `git show --numstat` and the full diff show one
  insertion and one deletion, both in `apple_gmux_detect()` in
  `include/linux/apple-gmux.h`.
- **2.2 Record:** The sole hunk affects detection when the caller
  supplies `pnp_dev == NULL`. Previously, GMUX obtained a physical-
  device pointer and then called `get_device()`. The replacement helper
  performs both operations under the ACPI mutex. A missing device still
  returns `false`, and the common exit still calls `put_device(dev)`.
  [Detection and cleanup](/home/sasha/linux-cve/include/linux/apple-
  gmux.h:98) · [Both ACPI lookup implementations](/home/sasha/linux-
  cve/drivers/acpi/bus.c:778)
- **2.3 Record:** This is a reference-acquisition race.
  `acpi_bind_one()` takes a reference when it adds the physical node.
  `acpi_unbind_one()` removes the node under the same mutex, unlocks,
  and drops that reference. The old GMUX caller therefore had no
  reference of its own between lookup and acquisition. Holding a
  reference to the ACPI companion does not close that gap. [ACPI
  binding](/home/sasha/linux-cve/drivers/acpi/glue.c:294) · [ACPI
  unbinding](/home/sasha/linux-cve/drivers/acpi/glue.c:324)
- **2.4 Record:** Both lookup helpers select the same first physical
  node. The new helper acquires exactly the reference the existing GMUX
  exit releases. The patch changes neither the hardware probe nor its
  return conditions. Regression risk is low. [Helper
  implementations](/home/sasha/linux-cve/drivers/acpi/bus.c:801)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** `git blame -L 107,117` and `git show` identify
  `d143908f80f3`, “platform/x86: apple-gmux: Add apple_gmux_detect()
  helper,” as introducing this exact expression. Ancestry checks place
  it after `v6.2-rc5`, in `v6.2-rc6`, and in local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. The introducing
  diff independently verifies the origin.
- **3.3 Record:** Path-limited header history shows subsequent GMUX type
  refactoring, MMIO support, documentation, and an I/O annotation fix.
  The local header still contains the original lookup. The candidate
  belongs to a series converting callers of the old ACPI helper.
- **3.4 Record:** Author-filtered history shows Rafael J. Wysocki made
  related conversions in Yoga Book, serdev helpers, and x86 Android
  tablets. Local `MAINTAINERS` lists him as ACPI maintainer and reviewer
  Hans de Goede as an x86 platform maintainer. Hans also authored the
  original GMUX helper. [ACPI maintainers](/home/sasha/linux-
  cve/MAINTAINERS:278) · [x86 platform maintainers](/home/sasha/linux-
  cve/MAINTAINERS:29629)
- **3.5 Record:** `git merge-base --is-ancestor` confirms
  `72530e1f72b05`, which introduced and exported
  `acpi_bus_get_primary_device()`, is in `HEAD`. The series-wide header
  change `e7280ab196ba4` is absent, but GMUX requires `CONFIG_ACPI`,
  under which the declaration is already visible. The enabled-caller
  build in Phase 6 confirms this patch stands alone here. [GMUX
  Kconfig](/home/sasha/linux-cve/drivers/platform/x86/Kconfig:205) ·
  [ACPI header inclusion](/home/sasha/linux-cve/include/linux/acpi.h:38)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig -c 7a4c8ddba1dc` matched v1 patch **07/17** by
  patch ID. `b4 dig -a` found v1 for this patch. The later v2 was a
  partial resend and omitted GMUX. Direct lore requests returned HTTP
  403 or 503, and `b4 dig -m` could not save the thread. I retrieved the
  38-message v1 thread from an archive mirror and verified the GMUX
  submission and reply there. [Original
  patch](https://lkml.iu.edu/2609.2/14874.html) · [v2 cover
  letter](https://lkml.iu.edu/2609.3/16399.html)
- **4.2 Record:** `b4 dig -w` listed Hans de Goede, Ilpo Järvinen,
  `platform-driver-x86`, `linux-acpi`, and LKML among the recipients.
  Hans explicitly reviewed the GMUX patch. His reply raised no objection
  or testing claim. [Reviewer’s
  reply](https://lkml.iu.edu/2609.2/17909.html)
- **4.3 Record:** The commit link leads to the patch submission. An ACPI
  archive search for `apple-gmux` and `use-after-free` returned the
  patch and its review. I found no independent incident report,
  sanitizer result, or affected-user count.
- **4.4 Record:** The v1 cover letter identifies patch 01 as preparation
  for configurations without ACPI. That dependency matters to the wider
  conversion. The GMUX configuration and local build establish why this
  individual change can be taken independently. [Series cover
  letter](https://lkml.iu.edu/2609.2/14901.html)
- **4.5 Record:** The stable archive mirror returned no matches for the
  combined GMUX and replacement-helper terms. I found no stable-specific
  nomination, objection, or technical reason to withhold this patch in
  the reviewed discussion. Direct stable archive access was unavailable,
  so this search was not exhaustive.

### Phase 5 — Callers, callees, and reachability

- **5.1 Record:** `apple_gmux_detect()` is the only modified function.
  Semcode was unavailable, so I used source searches, `git grep`, and
  direct inspection.
- **5.2 Record:** Four direct callers exist. ACPI backlight selection,
  AMDGPU switcheroo detection, and HDA’s `get_bound_vga()` pass `NULL`
  and can take the changed branch. The GMUX driver’s own `gmux_probe()`
  supplies its PnP device and bypasses the lookup. [ACPI
  video](/home/sasha/linux-cve/drivers/acpi/video_detect.c:1022) ·
  [AMDGPU](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:3752) ·
  [HDA](/home/sasha/linux-cve/sound/hda/controllers/intel.c:1480) ·
  [GMUX probe](/home/sasha/linux-cve/drivers/platform/x86/apple-
  gmux.c:797)
- **5.3 Record:** The changed branch looks up ACPI ID `APP000B`,
  acquires the physical device, releases the companion, and uses PnP
  resources to detect the GMUX type. The acquired physical reference
  remains held until detection finishes. [Detection
  implementation](/home/sasha/linux-cve/include/linux/apple-gmux.h:98)
- **5.4 Record:** I traced the lookup from first-time backlight
  selection, AMDGPU initialization and teardown, and HDA
  probe/switcheroo handling. On the release side, device-core removal
  and registration-error cleanup call the ACPI removal notifier. PnP
  ACPI drops its device reference on registration failure, and the PnP
  release callback frees the containing object. These paths establish
  the lifetime issue in code. A concurrent occurrence on GMUX hardware
  and a direct unprivileged trigger remain unverified. [Device-core
  cleanup](/home/sasha/linux-cve/drivers/base/core.c:3824) · [PnP
  registration error](/home/sasha/linux-
  cve/drivers/pnp/pnpacpi/core.c:271) · [PnP release](/home/sasha/linux-
  cve/drivers/pnp/core.c:109)
- **5.5 Record:** Local searches found the same old nested lookup in
  Yoga Book and serdev code. ACPI scan already uses the reference-taking
  helper with a matching release. [Yoga Book](/home/sasha/linux-
  cve/drivers/platform/x86/lenovo/yogabook.c:356) ·
  [serdev](/home/sasha/linux-
  cve/drivers/platform/x86/serdev_helpers.h:78) · [ACPI
  scan](/home/sasha/linux-cve/drivers/acpi/scan.c:2213)

### Phase 6 — Local applicability and testing

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The Makefile agrees. The affected header at `HEAD` is
  byte-for-byte identical to the upstream patch’s preimage, blob
  `206d97ffda79`. [Kernel version](/home/sasha/linux-cve/Makefile:2) ·
  [Affected line](/home/sasha/linux-cve/include/linux/apple-gmux.h:112)
- **6.2 Record:** `git apply --check --verbose` passed. The checkout’s
  `.config` has GMUX disabled, so I compiled the real `video_detect.c`
  caller in isolation with GMUX enabled against each header. Both builds
  passed. `nm -u` showed the original object referenced
  `acpi_get_first_physical_node` and `get_device`. The patched object
  referenced `acpi_bus_get_primary_device` and retained `put_device`.
- **6.3 Record:** Header history, the current source, and the preimage
  match exclude an equivalent local fix. Both headers also passed five
  mocked detection cases covering missing companion, missing physical
  node, missing resources, successful PIO detection, and a caller-
  supplied PnP device. Return values and reference balances matched.
  These were compile and control-flow tests. Hardware behavior and
  concurrent removal were not runtime-tested.

### Phase 7 — Subsystem context

- **7.1 Record:** The change is **PERIPHERAL** in scope: Apple GMUX
  platform detection, shared by backlight, graphics, and audio code. It
  changes no ACPI core implementation. [GMUX header](/home/sasha/linux-
  cve/include/linux/apple-gmux.h:1)
- **7.2 Record:** A path-limited 20-commit log shows ongoing fixes in
  `drivers/platform/x86`. The narrower header log shows its last local
  change was the April 2023 I/O annotation fix `fb131c472df92`.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is platform- and configuration-specific. The
  active helper requires GMUX support, a matching `APP000B` ACPI device,
  and a physical node for the affected reference acquisition.
  [Configuration](/home/sasha/linux-
  cve/drivers/platform/x86/Kconfig:205) · [Lookup
  conditions](/home/sasha/linux-cve/include/linux/apple-gmux.h:107)
- **8.2 Record:** The trigger requires a lookup to overlap removal and
  final reference release. Ordinary detection exercises the lookup.
  Trigger frequency and unprivileged control are unverified.
- **8.3 Record:** **HIGH potential severity.** `get_device()` accesses
  the embedded kobject, so acquiring the reference after the containing
  PnP object has been freed is a kernel use-after-free. No crash or
  privilege escalation was verified. [Device reference
  acquisition](/home/sasha/linux-cve/drivers/base/core.c:3872) · [Object
  release](/home/sasha/linux-cve/drivers/pnp/core.c:109)
- **8.4 Record:** The benefit is preventing a serious lifetime error on
  a limited hardware population. Regression risk is low because the
  helper already exists, selects the same node, preserves the caller’s
  reference balance, and passes the local build and control-flow checks.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting includes the verified
  reference gap, three callers that use the affected branch, maintainer
  review, a clean application, and local tests. The limiting evidence is
  the lack of a reported GMUX failure, hardware concurrency test, or
  measured incidence. The decision rests on the verified ownership error
  and the narrow correction.
- **9.2 Record:** I checked the six requested criteria against the local
  source and stable rules. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The reference is acquired under
the removal mutex. The enabled caller compiled and five mocked control-
flow cases passed. |
| Fixes a real bug | PASS | The current caller uses a physical-device
pointer after its lookup protection ends and before acquiring its own
reference. |
| Important issue | PASS | Final release in that interval permits a
kernel use-after-free. |
| Small and contained | PASS | One line replaced in one inline helper. |
| No new feature or API | PASS | Uses an existing exported helper. |
| Applies to this tree | PASS | Exact preimage match, clean apply check,
and successful enabled-caller build on v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  memory-lifetime fix.
- **9.4 Record:** Take the GMUX commit on its own for v7.3.6. It closes
  the reference gap without requiring another patch from the conversion
  series.

**YES**

 include/linux/apple-gmux.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/apple-gmux.h b/include/linux/apple-gmux.h
index 206d97ffda79a..d7939c3a08fdc 100644
--- a/include/linux/apple-gmux.h
+++ b/include/linux/apple-gmux.h
@@ -109,7 +109,7 @@ static inline bool apple_gmux_detect(struct pnp_dev *pnp_dev, enum apple_gmux_ty
 		if (!adev)
 			return false;
 
-		dev = get_device(acpi_get_first_physical_node(adev));
+		dev = acpi_bus_get_primary_device(adev);
 		acpi_dev_put(adev);
 		if (!dev)
 			return false;
-- 
2.53.0

