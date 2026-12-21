Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875124;
	b=e5gERshiGH4F/nSo52ngkJBUVcF0ecijj29HYuxmTWnlQ+OY2ZgQGf6Yaap7I7BPUWMZ
	 kJYSFwsnCrhk66A3pdXEEvWq0P8hDbg9LPLtal2s/CarRPUTTIeyv9ICxT0EiL0Yh+BE4
	 q0tswZVm3O7O08sT2VEHQPYmtApDOhTSWRV5R5A6+OpvzUKLsb+XdrsuCL8vqKap/dyqu
	 QTx8QvQckzE6UY0szZhTzecTOm1BiIVlJcKgHyTBc6XaZyJApYAYGwm6aUX5cATqRxbaB
	 +KAUDc2KMvVnH82NCFF5psLRS3FCX06ume06YBFNwW1zMXlcb13K4HdaOTMTVORCF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/GAgYWdyPQE1Sr2XYEPcvb5Bqzw1zbWOnFopUEhxr/Q=;
	b=axsfmlqn5u3nJWi5295/G9WY+DP6owe/HURO2lgkgCF0jOpiwuKHjspVxcTTZFZHwIB/
	 CnyqcNlAm+maFAdpL0GgdQ4nB6kub5EjKpoHH67D7DgwH+wm2YiSvEi4Ci7TpkK/SESwJ
	 yyGu1AWoQe0qGrZMg7yQEHswn4l8Yaeu+zbzbbbGGvqovRg2tptMizyyBbKJvJjTDbJEL
	 43nVghVFxg7zL7srhCIyMtR94O9a7IHE4GMOiVHQtiK0zn2z6J98qLxAiz9ahig4IoDu6
	 MfzOjl/o7MPDJLU7Ag7eD/9ESW79S7cIMuNW/ew+0nZs9aLtwmfrsQSlAhfYt85q8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwg8AlPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8092D60895F4;
	Mon, 21 Dec 2026 17:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwg8AlPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DBE1F008B4;
	Mon, 21 Dec 2026 17:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875124;
	bh=/GAgYWdyPQE1Sr2XYEPcvb5Bqzw1zbWOnFopUEhxr/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jwg8AlPnVZC1V+UkEhzZG+Qbw2JrhNHFgsPDD45hfJB9yQV1py6KVO6ic8QHeu6vf
	 1j4Xh0ZhCMd+xHrFe8ULD4yYDhGXX+Mkoa5R37/Zy4A9O3jemTqRTTAxiWe9Q33Jz5
	 NUU+g14qt7jfVqRWPL5YIDvEht+SoSKWwzyf9MDloQX95x+L6WFmryxrpvXbDh3t8b
	 n8rEOlApano0QIxTzUyg0Ay3KC/KolNfEaMhovfxOrwPYYyICQ8EWD/qajXcuc35om
	 J4lLAbk//JkMlm5Eg4Xl69M31mhe8K2P/FoO7uLNexgum+iAuDrmssDi73aKD4A8Z+
	 AVJ9tOJKAa98w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: YuBiao Wang <YuBiao.Wang@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: fix the unit of the SR-IOV IP discovery size check
Date: Mon, 21 Dec 2026 12:06:10 -0500
Message-ID: <20261221171316.1184659-1055-sashal@kernel.org>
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

From: YuBiao Wang <YuBiao.Wang@amd.com>

[ Upstream commit 2ff39b798b8c300ddaabb9d957b5852b2a3c940b ]

ip_discovery_size_in_kb is in KB but was compared against
DISCOVERY_TMR_SIZE, a byte count, so the check never fired.

Compare both sides in KB against a new 16KB SR-IOV bound, since 10KB does
not cover new ASICs which need 0x2840, and drop the duplicate check below.

Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2ff39b798b8c` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** Its AMDGPU virtual-function driver accepts a host-
reported IP discovery size of up to **10 MiB** and uses that size for
allocation and device-memory reads. The patch enforces the intended **16
KiB** limit before either operation. Both files merge cleanly with a
three-way merge, the patched driver object compiles, and the size check
passed boundary testing.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amdgpu`, verb `fix`. The stated intent is
to correct the units of the SR-IOV IP discovery size check. |
| 1.2 Tags | `Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>`,
`Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>`, `Signed-off-by: Alex
Deucher <alexander.deucher@amd.com>`. These are all the trailers. |
| 1.3 Body | The driver compares a size in KiB with a constant expressed
in bytes. The author reports that newer ASICs need `0x2840` bytes, or
10,304 bytes, which requires 11 whole KiB. The message gives no kernel
version, crash trace, or field failure. Its phrase “never fired” applies
to realistic discovery sizes. The old code does reject zero and values
above 10,240 KiB. |
| 1.4 Hidden fix | The subject and body explicitly identify a validation
bug. Removing the duplicate check is secondary. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | `amdgpu_discovery.h` gains one line. `amdgpu_virt.c`
gains two and loses nine. Total `+3/−9`, confined to one driver and one
function, `amdgpu_virt_init_critical_region()`. |
| 2.2 Hunks | The header defines a 16 KiB SR-IOV limit. The first C hunk
converts that limit to KiB before comparing it with the header field,
accepting `1..16` in place of `1..10240`. The second C hunk removes the
later comparison against the copied value. Rejection uses the existing
`-EINVAL` cleanup path. |
| 2.3 Mechanism | This is a unit mismatch in an upper-bound check. In
the local discovery path, the accepted value is shifted left by 10,
passed to `kzalloc()`, and used as the read length when discovery comes
from device memory. [Size conversion and allocation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:326) · [Memory
read](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:396) |
| 2.4 Quality | Removing the duplicate is sound. The driver clears the
table first and assigns the IP discovery size only after the first check
passes. An absent entry therefore has size zero, which the removed
upper-bound check also allowed. The principal compatibility risk is a
legitimate host table above 16 KiB. The size documented by the author
fits. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `07009df6494d` introduced the first comparison with SR-IOV
critical regions v2. `b4a8fcc7826a` added the duplicate and the dynamic
discovery path. Both are ancestors of local `HEAD`. Release ancestry
places their first mainline release at **v6.19**. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. I inspected
both blame-identified commits. An intervening fix, `00dc2ff51978`, made
the **init-header** VRAM range check overflow-safe. The IP discovery
entry retained its incorrect limit. |
| 3.3 File history | `4fce3dfab54d` removed a dead negative-offset check
in the same function. The upstream-side `b34364d35997` added a VRAM-size
register fallback. Neither changes the discovery-size comparison or
supplies a dependency for this patch. |
| 3.4 Author | YuBiao Wang is a recurring AMDGPU SR-IOV contributor.
Local examples include `39c21b811123` and `db5dcd476eb0`. Lijo Lazar,
the reviewer, authored the earlier discovery-size increase
`558fcb7d1157`. Alex Deucher, who signed off the candidate, is a listed
AMDGPU maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:22684) |
| 3.5 Dependencies | The candidate introduces its only new symbol. The
local tree already has the v2 parser, size field, and consumer. The
change can be backported on its own. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` encountered archive server
errors. The amd-gfx mirror yielded the September 24 standalone `[PATCH]`
and the author's September 29 follow-up. The submitted and committed
diffs have the same stable patch ID. The follow-up was a ping quoting
Lijo Lazar's review. I found no revised diff, objection, or stable
nomination in that thread. [Original submission](https://www.mail-
archive.com/amd-gfx@lists.freedesktop.org/msg152058.html) · [Review
thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260929025646.3899495-1-YuBiao.Wang@amd.com/T/) |
| 4.2 Recipients | The raw submission was addressed to `amd-
gfx@lists.freedesktop.org`, with Alex Deucher, Hawking Zhang, and Lijo
Lazar copied. The committed trailer records Lazar's review. [Original
message headers](https://lore-kernel.gnuweeb.org/amd-
gfx/20260924070131.2150481-1-YuBiao.Wang@amd.com/raw) |
| 4.3 Bug report | There is no `Reported-by:` or `Link:` trailer. The
thread gives the author's ASIC size requirement. I found no independent
incident report, affected-user count, or hardware test result. |
| 4.4 Series | The submission is unnumbered. The subject and
author/field searches found the patch and its follow-up, with no
companion patch identified. |
| 4.5 Stable discussion | Searches of the stable-list mirror for the
subject phrase and `ip_discovery_size_in_kb` returned no matches. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `amdgpu_virt_init_critical_region()` is the sole
modified function. [Local implementation](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1018) |
| 5.2 Caller | Its single direct caller is
`amdgpu_device_ip_early_init()`, inside the `amdgpu_sriov_vf(adev)`
branch. The caller propagates the error. [VF early
initialization](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:2001) |
| 5.3 Callees | The function allocates and reads the init header, checks
its signature and checksum, validates the entries, then calls
`amdgpu_ttm_init_vram_resv()` and enables dynamic critical regions.
Rejected entries exit through `kfree(init_data_hdr)` before enablement.
|
| 5.4 Call chain | `amdgpu_pci_probe()` → `amdgpu_driver_load_kms()` →
`amdgpu_device_init()` → `amdgpu_device_ip_early_init()` →
`amdgpu_virt_init_critical_region()`. The PF mailbox provides the v2
header location. This establishes reachability during guest PCI probe. I
found no direct unprivileged userspace path for supplying the size. [PCI
probe](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:2452) · [Mailbox
handling](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c:238) |
| 5.5 Similar checks | The two affected comparisons were the matching
uses of `DISCOVERY_TMR_SIZE` against KiB fields in AMDGPU. The nearby
firmware-file check compares its byte length with the discovery buffer's
byte capacity. [Firmware check](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:435) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, consistent
with the Makefile. Both faulty comparisons are present at local lines
1080 and 1155. [First comparison](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1080) ·
[Duplicate](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1155) |
| 6.2 Backport adjustment | Plain `git apply --check` accepted both C
hunks and failed on the header because its upstream context includes
`#include "discovery.h"`. Reduced-context application passed. A three-
way merge succeeded for both files and added exactly one definition to
the local header. The merged `amdgpu_virt.o` compiled. |
| 6.3 Related fixes | Local path history and direct source inspection
confirm that the earlier header-overflow fix left both IP discovery
comparisons in place. I found no equivalent 16 KiB guard on this path. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, with impact confined to the AMDGPU
virtual-function initialization path. `amdgpu_virt.o` is part of the
AMDGPU driver. |
| 7.2 Activity | The most recent 20 local AMDGPU commits include fixes
to VM handling, user queues, power management, and initialization
failures. The driver is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Guests using AMDGPU on an SR-IOV virtual function
with the v2 dynamic critical-region protocol. |
| 8.2 Trigger | During VF initialization, a host-provided header passes
the preceding validation, marks the IP discovery entry valid, and
advertises a size from 17 through 10,240 KiB. Trigger frequency in
deployed systems is unverified. |
| 8.3 Severity | **MEDIUM.** The verified consequence is an oversized
allocation request and, if allocation succeeds on the device-memory
path, an oversized discovery read. Allocation failure returns `-ENOMEM`
from discovery setup and can prevent VF initialization. I found no
evidence of a panic, corruption, or privilege escalation. |
| 8.4 Trade-off | The benefit is a reliable bound before allocation and
I/O. Regression risk is low given the narrow path, the retained error
handling, and the documented 10,304-byte table fitting the limit. A
complete inventory of host table sizes is unavailable. |

### Phase 9 — Synthesis

**9.1 Record:** The local bug, downstream use of the size, matching
reviewed patch, clean three-way merge, object build, and boundary tests
support backporting. The qualifications are the header context mismatch,
limited hardware coverage, and absence of a verified field incident.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — reviewed, compiled, and
tested across the old and new boundaries. Hardware validation remains
unverified. |
| Fixes a real user-affecting bug | **PASS** — the VF probe path
consumes the incorrectly bounded size. |
| Important issue | **PASS** — medium-severity driver reliability issue
affecting allocation and device I/O during initialization. |
| Small and contained | **PASS** — `+3/−9`, one driver, one function. |
| No new feature or API | **PASS** — one internal constant and a
corrected comparison. |
| Applies to this tree | **PASS** — both files merged cleanly using the
upstream parent as the three-way base. |

**9.3 Record:** No exception is needed. This qualifies as a driver
correctness fix.

**9.4 Record:** Backport the candidate to v7.3.6 using the verified
three-way merge.

### Verification

- **Phase 1:** Located the exact subject in path-limited upstream
  history. `git show` verified the commit body, author, reviewer, and
  both sign-offs.
- **Phase 2:** Read all three hunks, checked `--numstat`, the `uint32_t`
  header field, table initialization, size conversion, allocation, and
  read sites. Confirmed `0x2840` is 10,304 bytes.
- **Phase 3:** Used line-limited `git blame` on both files, inspected
  the introducing and intervening commits, and ran path-limited file,
  author, and function-history searches. `git merge-base --is-ancestor`
  verified both introductions in `HEAD` and established the v6.19
  release boundary.
- **Phase 4:** `b4 dig -c`, `-a`, and `-w` could not retrieve results.
  Direct archive queries, the mirror's raw headers, and the two-message
  thread supplied the submission and recipients. `git patch-id --stable`
  returned `8d898db4f752a04b77ed7003fe0d2d3bf619ca77` for both the email
  and commit. The stable-list mirror returned no results for either
  query.
- **Phase 5:** Semcode was unavailable. `git grep`, `rg`, and source
  reads verified the caller chain, VF and protocol gates, PF mailbox
  input, error propagation, discovery allocation, and memory-read
  length.
- **Phase 6:** Checked `git describe HEAD`, the Makefile, recent file
  history, and the relevant working files against `HEAD`. Ran plain and
  reduced-context apply checks, then merged each file independently with
  `git merge-file`. All checks completed.
- **Phase 7:** Read `MAINTAINERS`, AMDGPU Kconfig and Makefiles, and the
  20 most recent path-limited AMDGPU commits.
- **Phase 8:** Compiled the predicates extracted from the original and
  merged C source. All **10,243** tested inputs passed, covering
  `0..10241` KiB and `UINT32_MAX`. Built the merged `amdgpu_virt.o` with
  Kbuild in isolation and verified its dependency on the merged header.
  The first build lacked the AMD RAS include path and succeeded after
  using the driver's RAS Makefile.
- **Phase 9:** Compared the results with the [local stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9). The scope of testing was the changed object and size
  predicate. A full driver build, an SR-IOV hardware run, field
  incidence, and compatibility with every host firmware remain
  unverified.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 11 ++---------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.h
index 5b2b16f68576c..f66c3cb17e424 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.h
@@ -27,6 +27,7 @@
 #include <linux/debugfs.h>
 
 #define DISCOVERY_TMR_SIZE      (10 << 10)
+#define DISCOVERY_TMR_SIZE_SRIOV (16 << 10)
 #define DISCOVERY_TMR_OFFSET    (64 << 10)
 
 struct ip_discovery_top;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 7a007f4916bcc..182f8bff30a1e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -1077,7 +1077,8 @@ int amdgpu_virt_init_critical_region(struct amdgpu_device *adev)
 	/* Validation and initialization for each table entry */
 	if (IS_SRIOV_CRIT_REGN_ENTRY_VALID(init_data_hdr, AMD_SRIOV_MSG_IPD_TABLE_ID)) {
 		if (!init_data_hdr->ip_discovery_size_in_kb ||
-				init_data_hdr->ip_discovery_size_in_kb > DISCOVERY_TMR_SIZE) {
+				init_data_hdr->ip_discovery_size_in_kb >
+					(DISCOVERY_TMR_SIZE_SRIOV >> 10)) {
 			dev_err(adev->dev, "Invalid %s size: 0x%x\n",
 				amdgpu_virt_dynamic_crit_table_name[AMD_SRIOV_MSG_IPD_TABLE_ID],
 				init_data_hdr->ip_discovery_size_in_kb);
@@ -1151,14 +1152,6 @@ int amdgpu_virt_init_critical_region(struct amdgpu_device *adev)
 			init_data_hdr->bad_page_size_in_kb;
 	}
 
-	/* Validation for critical region info */
-	if (adev->virt.crit_regn_tbl[AMD_SRIOV_MSG_IPD_TABLE_ID].size_kb > DISCOVERY_TMR_SIZE) {
-		dev_err(adev->dev, "Invalid IP discovery size: 0x%x\n",
-				adev->virt.crit_regn_tbl[AMD_SRIOV_MSG_IPD_TABLE_ID].size_kb);
-		r = -EINVAL;
-		goto out;
-	}
-
 	/* reserved memory starts from crit region base offset with the size of 5MB */
 	amdgpu_ttm_init_vram_resv(adev, AMDGPU_RESV_FW_VRAM_USAGE,
 				  adev->virt.crit_regn.offset,
-- 
2.53.0

