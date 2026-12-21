Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873244;
	b=4odIpGev0BN+9YWyDiTb1KGSkObr6676Vn1q66b8eUeJmGUNBiYNZ+h+5iGXbTYftTXw
	 1fSMMeOOWTK0vEaOd7X4tWb2IgQQHbMJPcQqwoNLrQ9Zvk5TDNfGIoO+HEfydR1h3bDac
	 /x2oG4F68pMd+6YD8f8n6f032frTL7CZZ4u3ItYEAKTOietwFuoN2ucd5ACqVV1CsowQP
	 drfZhaH5QyHdnR1NzG7uM7PiaTwQu9HxWVzyBmr3ngER7sQkI5GoEXCPjFnSqRWgevqSn
	 0Pgfgjuv8qu4CFFh0dnHSo2obxzUuEi49iAZrw59Pu1CVKESuct11uomoBcGOYWyVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=MM7HLfpsBnUxeSz2hdkfAPkJaKEWqLRWc38CfG/SeDs=;
	b=Bl1uyTTiyz4GcezDDFFGTyqkgKT8gwR1wymSPOIPZ0Y2ZuGCdfrScSXjkMhRXVLyXeab
	 TueYN2AcUmeewg7ZE5SVKfxrzrT/aqctZQMHbtSeZhWAng6KCI0DIZSWK2lsWiC1/Wee1
	 oEByvgqDd73Ikex41L3YCLR9+NZf4/ZCSB+4Ou0SW5/GQaJL04NScm4jCLhfXaACwPXtn
	 WcBFxQngdh2KPoiMcS9B7HoWdG+eLKCuNe8kMVg+zv8qwylIaY+u9qnyg3hHJ6dPz22jY
	 T/FUxqYkeRZO4zJUSuQdh+SSUmo/HzCTmaAzw3FfcNEMgXWOpEObp0xFmaoWXY6Zl+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGFNcjK2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0519606A33E;
	Mon, 21 Dec 2026 17:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGFNcjK2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82A791F000D9;
	Mon, 21 Dec 2026 17:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873243;
	bh=MM7HLfpsBnUxeSz2hdkfAPkJaKEWqLRWc38CfG/SeDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WGFNcjK23oUM2iBEFATP5RFnW6XdF1fvpRNt+gvSBEBmzUE3UcM4A0YUojOayRR69
	 U50gsXE61gFmiPB8ooi81A3Hqvz+rtQ071dN5haxuIMoe5dJJTj02OTgpAichpUUi+
	 AFhMcsNHrqn9HvF28mZgauB1vLSvNx23Pqja4YFfmp2+B+R5wkwRIe35FlOiBSUYxR
	 Eqkeks62rVSWKpiFd3H46/Nb6G8gxwz4Me+8Le4nWP+DRP4AuMlO3C4HHGFLcJ9kty
	 U6mn0yU/IJeE5OUi2j/mP+pKXiigLo91zJyTKqbrYKEgYykv/+7htar3AaJuZttQJW
	 Ln4ZLMjabB+rw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: intel-uncore-freq: Add support for rugged Panther Lake
Date: Mon, 21 Dec 2026 11:49:01 -0500
Message-ID: <20261221171316.1184659-26-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit aa36a3f35df8475c8e3a3a104a789cfdbc9cad71 ]

Add uncore frequency support for rugged Panther Lake.

Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Link: https://patch.msgid.link/20260819173933.1184291-1-sathyanarayanan.kuppuswamy@linux.intel.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `aa36a3f35df8` to **v7.3.6** (`1a0388846138`). This tree
defines rugged Panther Lake as Intel family 6, model `0xe5`, but its
uncore frequency driver omits that model and returns `-ENODEV`. The
patch applies cleanly. I compiled the driver before and after the change
and verified that the new CPU ID is the only difference in the compiled
match table. This qualifies under the stable rule for adding a device ID
to an existing driver. [CPU model definitions](/home/sasha/linux-
cve/arch/x86/include/asm/intel-family.h:154) · [Driver match and
initialization](/home/sasha/linux-cve/drivers/platform/x86/intel/uncore-
frequency/uncore-frequency.c:259) · [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `platform/x86: intel-uncore-freq`. Action
`Add`. The stated intent is to support uncore frequency control on
rugged Panther Lake. |
| 1.2 Tags | `Signed-off-by: Srinivas Pandruvada
<srinivas.pandruvada@linux.intel.com>` · `Link:` to the original
submission · `Reviewed-by: Ilpo Järvinen
<ilpo.jarvinen@linux.intel.com>` · `Signed-off-by: Ilpo Järvinen
<ilpo.jarvinen@linux.intel.com>`. These are all four trailers. [Original
submission](https://patch.msgid.link/20260819173933.1184291-1-
sathyanarayanan.kuppuswamy@linux.intel.com) |
| 1.3 Body | The author describes hardware enablement. The message gives
no affected version, error trace, reproducer, or test result. The
`-ENODEV` consequence is established by the local code. |
| 1.4 Hidden fix | The subject is literal. The entire change adds the
missing model to the driver’s supported-CPU table. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/platform/x86/intel/uncore-
frequency/uncore-frequency.c`, **+1/−0**. One hunk changes the
`intel_uncore_cpu_ids[]` initializer. No function body changes. |
| 2.2 Before and after | Before the patch, model `0xe5` has no matching
entry and `intel_uncore_init()` exits before registering the frequency
controls. Afterward, it passes the CPU-model check and proceeds through
the existing initialization path. |
| 2.3 Mechanism | The adjacent `INTEL_PANTHERLAKE_L` entry matches model
`0xcc`. `x86_match_cpu()` compares the model number, so that entry
cannot match `0xe5`. The new entry supplies the distinct model with the
same match options and `NULL` driver data. [CPU
matcher](/home/sasha/linux-cve/arch/x86/kernel/cpu/match.c:36) |
| 2.4 Quality and risk | The compiled table grew from 32 to 33 valid
entries. Removing the new entry from the comparison produced a byte-for-
byte match with the original table, including its terminator. The
remaining uncertainty is how the existing register accesses behave on
physical rugged Panther Lake hardware. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and provenance | `a229809c18926` added the adjacent Panther
Lake-L entry, first present in v6.18. `dedcf8e104414` defined rugged
Panther Lake’s `0xe5` ID, first present in v7.2. Both are ancestors of
this checkout. There is no removal or regression to attribute to the
earlier Panther Lake-L addition. |
| 3.2 Introducing commit | No `Fixes:` trailer. The relevant
prerequisite is the rugged model definition, verified directly in the
header and its introducing commit. |
| 3.3 File history | The local file’s most recent change,
`27171859d5c57`, changes how `uncore_pm_notify()` continues restoring
limits on resume. Its hunk is separate from the match table. Earlier
commits also added client processors through this table. |
| 3.4 Author | `MAINTAINERS` lists Srinivas Pandruvada as the Intel
Uncore Frequency Control maintainer. His path-limited history includes
frequency-status handling and domain reporting. Ilpo Järvinen is a
listed x86 platform-driver maintainer. [Uncore
maintainership](/home/sasha/linux-cve/MAINTAINERS:13523) · [Platform
maintainership](/home/sasha/linux-cve/MAINTAINERS:29629) |
| 3.5 Prerequisites | `INTEL_PANTHERLAKE_R`, `X86_MATCH_VFM`, the table,
and its consumer are all present locally. The candidate builds
standalone against this checkout. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found one revision, v1, submitted August 19, 2026. The retrieved thread
contains the patch and Ilpo Järvinen’s September 17 acknowledgment.
Neither message raises a technical objection, requests a revision, or
nominates the patch for stable. [Original
thread](https://lore.kernel.org/platform-driver-
x86/20260819173933.1184291-1-
sathyanarayanan.kuppuswamy@linux.intel.com/) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/17/1946) |
| 4.2 Recipients | `b4 dig -w` identified submitter Kuppuswamy
Sathyanarayanan, Hans de Goede, Ilpo Järvinen, Srinivas Pandruvada,
`platform-driver-x86`, and `linux-kernel`. Ilpo supplied the recorded
review. |
| 4.3 Bug report | The `Link:` identifies the patch submission. The
thread and targeted archive search yielded no separate user report,
affected-user count, crash, or hardware test result. |
| 4.4 Series | The maintainer identified it as patch 1/1. A
contemporaneous rugged Panther Lake PMC patch modifies a different
driver. The uncore change compiles independently of it. |
| 4.5 Stable discussion | I found no stable-specific discussion in the
accessible results. Direct stable-archive searches returned HTTP 403 or
404, so the broader stable-list history is **unverified**. It carries no
weight in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed symbols | Only `intel_uncore_cpu_ids[]` changes. |
| 5.2 Consumers | `intel_uncore_init()` passes the table to
`x86_match_cpu()`. `MODULE_DEVICE_TABLE(x86cpu, ...)` also exposes it
for module alias generation. The runtime lookup occurs during driver
initialization. |
| 5.3 Callees | After a successful match, initialization allocates per-
die state, calls `uncore_freq_common_init()`, installs CPU-hotplug
callbacks, and registers a power-management notifier. The existing read
and write callbacks access the uncore frequency registers. |
| 5.4 Reachability | Built-in initialization or module load reaches the
CPU check. On success, the CPU-online callback calls
`uncore_freq_add_entry()`, which creates the per-die sysfs group. Users
can then read the frequency limits, and authorized writers can set them.
[CPU-online callback](/home/sasha/linux-
cve/drivers/platform/x86/intel/uncore-frequency/uncore-frequency.c:149)
· [Sysfs entry creation](/home/sasha/linux-
cve/drivers/platform/x86/intel/uncore-frequency/uncore-frequency-
common.c:265) |
| 5.5 Similar patterns | Panther Lake-L, Wildcat Lake, and Nova Lake
already use `X86_MATCH_VFM(..., NULL)` in the same table. The compiled
rugged entry matches the Panther Lake-L entry in every field except
model. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, consistent
with the Makefile. The header defines `INTEL_PANTHERLAKE_R`; the
unpatched driver’s compiled table has no entry for it. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted the upstream diff against the checkout. Temporary
builds of the original and patched driver and common code both succeeded
with `CONFIG_INTEL_UNCORE_FREQ_CONTROL=m`. No source adjustment was
needed. |
| 6.3 Equivalent fix | The local table, its compiled contents, and a
path-limited history search show no equivalent rugged entry. The local
resume fix addresses a different path. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** This is the Intel x86 platform
driver for uncore frequency limits. The added match concerns one CPU
model. |
| 7.2 Activity | The last 20 commits under `uncore-frequency/` include
CPU-hotplug fixes, resume handling, sysfs changes, and CPU ID additions.
The directory has active maintenance. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of rugged Panther Lake with the x86-64
uncore frequency driver built in or enabled as a module. The checkout’s
current `.config` disables the driver, so I enabled it explicitly for
the isolated build. |
| 8.2 Trigger | The omission takes effect every time the driver
initializes on this model and reaches the CPU check. Timing and user
input play no role. Direct module loading requires `CAP_SYS_MODULE`. The
driver also returns early when it detects a hypervisor. |
| 8.3 Severity | **MEDIUM for affected users.** The driver cannot
provide its existing `min_freq_khz` and `max_freq_khz` controls on this
model. The investigated evidence establishes loss of that interface,
with no reported crash, corruption, or security impact. [Documented
controls](/home/sasha/linux-cve/Documentation/admin-
guide/pm/intel_uncore_frequency_scaling.rst:32) |
| 8.4 Trade-off | **High benefit on the target hardware, low regression
risk.** One exact model match enables the existing driver path. The
binary comparison verifies preservation of every older match. Runtime
operation on the target silicon remains unverified. |

### Phase 9 — Stable-rule decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | In favor are the demonstrable model mismatch,
the existing driver and prerequisite, maintainer review, clean
application, successful builds, and isolated binary change. The limits
are the narrow hardware population and lack of an on-silicon test. |
| 9.2 Rules | The six criteria are recorded below. |
| 9.3 Exception | **Device ID addition to an existing driver.** The
local stable rules expressly accept an ID-only change. [Applicable
rule](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) |
| 9.4 Decision | Backport the one-line upstream change to this checkout.
No prerequisite backport or adaptation is needed. |

| Criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** for the ID change. The
target objects compiled and the compiled-table comparison verified the
intended match. Physical frequency reads and writes were not tested. |
| 2. Real user issue or device ID | **PASS** under the explicit device-
ID clause. The missing match also explains the unavailable driver
interface. |
| 3. Serious crash, security, or integrity issue | **FAIL** as a
serious-bug claim. The device-ID exception independently qualifies the
patch. |
| 4. Small and contained | **PASS** — one initializer added in one
driver file. |
| 5. No new feature implementation or API | **PASS** — the model uses
the driver’s existing operations and sysfs attributes. |
| 6. Applies to the local tree | **PASS** — clean applicability check
and successful targeted builds. |

### Verification

- **Phase 1.** Located the exact subject on `origin/master`. `git show`
  verified the SHA, author, body, and four trailers.
- **Phase 2.** `git show --numstat --patch` verified the single
  insertion. Read the match macro, both model constants, the matcher,
  and the initialization return path.
- **Phase 3.** Ran line-limited `git blame`, path-limited file and
  author histories, and `git show` on the model-definition and
  neighboring-ID commits. `git merge-base --is-ancestor` established
  their presence in `HEAD` and bounded their first releases. Checked
  both maintainership entries.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Read both messages from the saved mbox and checked archive searches
  for reports, related patches, and stable discussion. The mbox supplied
  the original thread when direct web retrieval failed.
- **Phase 5.** Semcode was unavailable. `git grep` and direct source
  inspection traced the table through module initialization, CPU
  matching, hotplug setup, per-die registration, sysfs creation, and
  register access.
- **Phase 6.** Checked `HEAD`, the Makefile, `.config`, the local table,
  and related file history. Ran `git apply --check`, then built original
  and patched objects from temporary copies of `HEAD`. Used `objdump`
  and `objcopy` to compare the table records. The checkout’s driver
  files remained clean.
- **Phase 7.** Read `MAINTAINERS`, driver Kconfig, and the last 20 path-
  limited subsystem commits to verify scope and activity.
- **Phase 8.** Checked the hypervisor guard, module-loading capability
  check, sysfs attribute modes, and frequency-control documentation.
  `/proc/cpuinfo` identified the test host as AMD. **Unverified:**
  runtime behavior on rugged Panther Lake and the number of affected
  installations.
- **Phase 9.** Checked the six criteria against the local stable rules
  and the preceding evidence. The deciding facts are the exact missing
  CPU ID, successful local application and build, and the device-ID
  exception.

**YES**

 drivers/platform/x86/intel/uncore-frequency/uncore-frequency.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/uncore-frequency/uncore-frequency.c b/drivers/platform/x86/intel/uncore-frequency/uncore-frequency.c
index c44e7e38cae25..3602b370177ed 100644
--- a/drivers/platform/x86/intel/uncore-frequency/uncore-frequency.c
+++ b/drivers/platform/x86/intel/uncore-frequency/uncore-frequency.c
@@ -257,6 +257,7 @@ static const struct x86_cpu_id intel_uncore_cpu_ids[] = {
 	X86_MATCH_VFM(INTEL_ARROWLAKE_H, NULL),
 	X86_MATCH_VFM(INTEL_LUNARLAKE_M, NULL),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L, NULL),
+	X86_MATCH_VFM(INTEL_PANTHERLAKE_R, NULL),
 	X86_MATCH_VFM(INTEL_WILDCATLAKE_L, NULL),
 	X86_MATCH_VFM(INTEL_NOVALAKE, NULL),
 	X86_MATCH_VFM(INTEL_NOVALAKE_L, NULL),
-- 
2.53.0

