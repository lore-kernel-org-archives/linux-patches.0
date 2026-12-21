Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874869;
	b=COkWxfZfJ4pW1ruE5GA+81UZ/drziwvvyoaBIq9q7pTFYAPhzlTVD8DjJyfxrYw+1PKp
	 D4wE0MgsAVxOYwrcE3810ntV8KLWVsNwohnJ+6sGLzpdBudlc0Z/BtriCSO/cD+726Xgm
	 iYE4p3xEiYuiInQiRGMfnLfzTq89IL1a8G5qNsMkNC+FVurR3bZ49KGRZrkqYEdG+cz3F
	 znKjNe8OLIE8lq0iHlSaeFVcVCp1FLSBLQujjaHr1sK2GE/ezAtNnKNnmHvcCICvPYg57
	 EA+e/CLOS9C4+0O1go2fZVWV/lGjn5jzkO6r+OZMya1TNuCUQF063vKsJxNz0xaaFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=6va/4l4tU2o0IbcO2x6LL9ZJFeO6LWQFTUEwH2LwAfY=;
	b=GM51xk3YQE01iaQcakWvoG2nxP/H5gpEUhe9mQ9HkDxlmupXhk5rBb8Mpg3pv5Vi81No
	 k+phych3WQ5dXFkkq7PgMY4JtqmM9eZ0IoP2vVIqoSUopgT/bCx35WJoqIYrDf1QDV6OH
	 Rt23iEs5rML/c56up5lL+hI21QHkhLOauyYQ/bdn2IqFMFvuRRaCfdD7QPDGNqurfiPxd
	 zXRgXqBjWmcrWhgX7zqDnzTeGCiWVA+mEDFkrievQANY6Jm6IsAoYeTLzBrEpTHDTtGES
	 K7C3IpWCQ35ZmbnrNZdTgnWCxi91G2dh7N+znzg2dQapLa/VthIC3N6W+sKDp68sphg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRNaayUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AB26084E87;
	Mon, 21 Dec 2026 17:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRNaayUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4CD21F000D9;
	Mon, 21 Dec 2026 17:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874869;
	bh=6va/4l4tU2o0IbcO2x6LL9ZJFeO6LWQFTUEwH2LwAfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JRNaayUTq5aTtXVzVdXwoX9rbKXtk/34XqcI8geH1/qYLSBn/PP87n00UbSKwXUXL
	 DFmiKZgN7ieukWni0ME1s/UnMu8/XVyChXlX+MxWHiilPV3W/hBOLJ1yGYsXFQAitP
	 XMxqp34mQ8m1y/QUg0J0b0BH7I2TTOp9cS7Kcb3YnkKx//j4ti2Q9jWuL5Bm9T6oi+
	 9/XypBe4BF8rwniEItRxxVybXVZD+hlosBH3hBaQNTj1GxjVgv2lcTpEqIhBQKLx0T
	 gNHgTBB42IXvqNoNtEJ3CnjaU1C0owLiz5ygzMVK/lAGsj/SyMDUv7ENru4Ri2XxjY
	 W3kK22n1ESfHw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Beno=C3=AEt=20Monin?= <benoit.monin@bootlin.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Brian Masney <bmasney@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] clk: eyeq: Use devm_platform_ioremap_resource()
Date: Mon, 21 Dec 2026 12:03:43 -0500
Message-ID: <20261221171316.1184659-908-sashal@kernel.org>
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

From: Benoît Monin <benoit.monin@bootlin.com>

[ Upstream commit 904e5ef5ac48495ed439ca37dde7f0ce1e9c4af7 ]

Convert eqc_probe() from the open-coded platform_get_resource() +
ioremap() sequence to devm_platform_ioremap_resource(). Besides less
code, this requests the memory region so the OLB registers are properly
reserved in the iomem_resource tree.

Move devm_platform_ioremap_resource() before checking for device match
data, so OLBs bound without match data also get their memory region
mapped and reserved.

Unregister the clocks before devres unmaps the region if the clock
provider registration fails.

Suggested-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport this commit to the checked-out v7.3.6 tree.** If EyeQ clock-
provider registration fails, `eqc_probe()` leaves successfully
registered clocks in the common clock framework and leaks their lookup
table. On a later probe, the framework rejects the surviving clock names
with `-EEXIST`. The driver can then publish a table with error entries
for clocks that consumers need. The candidate fixes that recovery path
and reserves the OLB register range. It applies unchanged, builds for
EyeQ6, and passed six isolated probe tests. [Local
probe](/home/sasha/linux-cve/drivers/clk/clk-eyeq.c:509) · [Duplicate-
name check](/home/sasha/linux-cve/drivers/clk/clk.c:4009)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `clk: eyeq`. Action verb `Use`. The stated intent is
to map and reserve the EyeQ Other Logic Block (OLB) registers with
`devm_platform_ioremap_resource()`. |
| 1.2 | All trailers are `Suggested-by: Vladimir Kondratiev
<vladimir.kondratiev@mobileye.com>`, `Signed-off-by: Benoît Monin
<benoit.monin@bootlin.com>`, and `Signed-off-by: Brian Masney
<bmasney@redhat.com>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers in the commit. |
| 1.3 | The author identifies an unreserved MMIO range, moves its
acquisition ahead of the match-data check, and explains why clocks must
be unregistered before devres releases the mapping on failed probe. The
message gives no affected version, crash trace, reproducer, or field
incident. |
| 1.4 | The helper-conversion subject understates a real fix. The old
probe returns the provider error directly, despite already having
allocated `cells` and registered clocks through unmanaged APIs. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One function, `eqc_probe()`, in `drivers/clk/clk-eyeq.c`. The
diff has two hunks, 19 insertions, and 11 deletions. |
| 2.2 | **First hunk.** Previously, a match without data returned
immediately. Other matches obtained resource zero and called bare
`ioremap()`. The new probe first requests and maps resource zero,
propagates the helper’s error, and keeps the reservation on a successful
no-data return. **Second hunk.** Previously, the probe returned the
result of `of_clk_add_hw_provider()` directly. On failure it now
unregisters valid late clocks by their declared index, frees `cells`,
and returns the original error. |
| 2.3 | Two resource-management defects are addressed. The old driver
never marked its register range busy, and failed provider registration
left the clock objects and lookup table behind. The managed helper
claims the range in `iomem_resource`. Explicit rollback releases the
unmanaged clock objects before probe teardown. [Resource
helper](/home/sasha/linux-cve/lib/devres.c:124) |
| 2.4 | The rollback uses existing type-specific unregister callbacks,
skips error slots, and walks only late clocks. Early clocks belong to a
separate provider. The main normal-path behavior change is deliberate: a
conflicting reservation now fails probe with `-EBUSY`. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the bare mapping to `25d904946a0ba` (`clk: eyeq:
add driver`). That commit also returned provider-registration errors
without rollback. It entered mainline with v6.13 and is an ancestor of
local `HEAD`. `d75fbc82ee9c0` later consolidated the provider call into
the form seen here. |
| 3.2 | No `Fixes` trailer to follow. I inspected the introducing commit
identified by blame and verified its ancestry directly. |
| 3.3 | Relevant history includes `a922374afc369` introducing `struct
eqc_clock`, `5e80c4b4f4ae7` converting clock declarations, and
`0fe7490b034c8` removing the older representations. All three are in
this checkout. The candidate is patch 1 of 2. |
| 3.4 | Benoît Monin is a listed Mobileye MIPS SoC maintainer. His local
clock history includes the generic EyeQ clock representation, EyeQ6Lplus
support, and EyeQ7H support. Vladimir Kondratiev is also listed for this
driver. [Maintainers](/home/sasha/linux-cve/MAINTAINERS:18344) |
| 3.5 | The platform helper, clock indices, and unregister callbacks all
exist locally. Patch 2 adds a compatible to extend reservation coverage
to one more OLB. Patch 1 works independently for the existing platform
matches. |

## Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. It found v1 on September
11, v2 on September 14, and v3 on September 16, 2026. Théo Lebrun
reviewed v1 and suggested a comment correction. Brian Masney requested
the series split. On v2, Sashiko flagged the lifetime of registered
clocks after managed unmapping, and Masney suggested managed cleanup. V3
added explicit rollback. It was the latest revision found. No
outstanding objection or stable nomination appeared in those threads.
[V1 review](https://lore.kernel.org/linux-
clk/DLCH5YITTX2H.2ZSGAKJ5WFCR6@bootlin.com/) · [V2
review](https://lore.kernel.org/linux-clk/aqgnbA_yMRXczyao@redhat.com/)
· [V3 cover letter](https://lore.kernel.org/linux-clk/20260916-clk-eyeq-
res-v3-0-93a3b831a5d0@bootlin.com/) |
| 4.2 | `b4 dig -w` confirmed that the Mobileye maintainers and common-
clock maintainers Stephen Boyd, Brian Masney, and Jerome Brunet received
the patch, along with `linux-mips`, `linux-clk`, and `linux-kernel`.
Lebrun’s review applied to v1. Masney participated in the later review.
[Submission](https://lore.kernel.org/linux-clk/20260916-clk-eyeq-
res-v3-1-93a3b831a5d0@bootlin.com/) |
| 4.3 | The commit has no linked bug report. The archive search found
the review discussion. Sashiko’s finding concerned the proposed v2
conversion. No field failure, sanitizer report, or affected-user count
was verified. |
| 4.4 | Patch 2, `2b3e81a40ecf8`, adds `mobileye,eyeq6h-central-olb` to
the platform match table. That block has early clocks and no auxiliary
devices. The candidate alone fixes the existing matches, but does not
reserve that particular block. [Patch 2](https://lore.kernel.org/linux-
clk/20260916-clk-eyeq-res-v3-2-93a3b831a5d0@bootlin.com/) |
| 4.5 | The stable archive returned “No results found” for the exact
subject and for `eyeq AND OLB AND ioremap`. A broader EyeQ search
returned unrelated threads. I found no stable-specific technical
objection or nomination. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `eqc_probe()` is the only changed function. |
| 5.2 | Its sole driver reference is `eqc_driver.probe`. The platform
bus invokes it during device binding. The driver is built in and
suppresses the ordinary sysfs bind/unbind attributes. [Driver
registration](/home/sasha/linux-cve/drivers/clk/clk-eyeq.c:1203) |
| 5.3 | The probe passes the mapped base to optional auxiliary devices,
allocates the one-cell table, calls each late clock’s registration
callback, then adds the OF provider. Divider clocks retain a register
pointer derived from `base`. The provider can return `-ENOMEM` when its
own allocation fails, after those clocks have registered. [Divider
registration](/home/sasha/linux-cve/drivers/clk/clk-eyeq.c:387) ·
[Provider allocation](/home/sasha/linux-cve/drivers/clk/clk.c:5147) |
| 5.4 | The verified path is DT platform-device population → platform
probe → `eqc_probe()` → clock registration → provider registration. On
retry, duplicate names fail registration, their new table slots retain
`ERR_PTR(-EINVAL)`, and the one-cell lookup returns the stored slot.
EyeQ6H eMMC is a concrete consumer of the south OLB divider. Its host
driver returns a probe error if it cannot obtain its clock. No direct
unprivileged trigger was established. [One-cell
lookup](/home/sasha/linux-cve/drivers/clk/clk.c:5083) · [EyeQ6H
DT](/home/sasha/linux-cve/arch/mips/boot/dts/mobileye/eyeq6h.dtsi:114) ·
[Host probe](/home/sasha/linux-cve/drivers/mmc/host/sdhci-cadence.c:557)
|
| 5.5 | `eqc_early_init()` already uses the same indexed unregister-and-
free pattern on failure. The reset, pinctrl, and PHY auxiliary drivers
obtain the parent-supplied base through platform data. The generic
syscon path inspected uses `of_iomap()` without requesting the region.
[Early cleanup](/home/sasha/linux-cve/drivers/clk/clk-eyeq.c:1304) ·
[Syscon mapping](/home/sasha/linux-cve/drivers/mfd/syscon.c:58) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138e`. The
local driver contains both the bare mapping and the direct provider
return. Its complete file blob, `cf37feccc734f`, matches the candidate’s
preimage. |
| 6.2 | `git apply --check` passed unchanged. The patched object also
compiled with the local `eyeq6_defconfig`, producing a MIPS64r6 object
with `CONFIG_COMMON_CLK_EYEQ=y`. |
| 6.3 | The local file history and code show no equivalent fix. Every
non-sentinel entry in the current platform match table has match data,
so the new no-data branch does not extend normal DT coverage until a
corresponding match is added. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** by reach. This is a Mobileye-specific clock
provider. Its clocks nevertheless serve important on-platform consumers,
including storage. [Driver configuration](/home/sasha/linux-
cve/drivers/clk/Kconfig:237) |
| 7.2 | The latest 20 local `drivers/clk/` commits show active
maintenance across drivers. EyeQ’s own recent history includes clock-
description changes and SoC additions. The faulty cleanup predates those
changes. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users run a matching Mobileye EyeQ platform with
`CONFIG_COMMON_CLK_EYEQ`. The late-clock rollback matters on OLBs that
register clocks during platform probe. |
| 8.2 | The missing reservation occurs on ordinary successful probes.
The leak requires provider registration to fail after clock
registration. Its frequency in deployed systems is unknown. Neither
condition requires a timing race. |
| 8.3 | **MEDIUM** for the verified failure mode. A failed probe leaks
the lookup table, and stale clock names can prevent a retry from
restoring a required device clock. A field outage, panic, corruption, or
security impact was not verified. |
| 8.4 | **Moderate benefit, low backport risk.** The patch restores a
viable retry and establishes MMIO ownership. The main compatibility risk
is a pre-existing overlapping claimant that now gets detected. One
limitation remains: rollback covers failed provider registration. The
built-in driver has no `.remove` callback for clocks after a successful
bind. Dynamic OF device removal exists in the core, but I found no
evidence of it occurring on the affected hardware. [Driver
definition](/home/sasha/linux-cve/drivers/clk/clk-eyeq.c:1203) · [OF
removal path](/home/sasha/linux-cve/drivers/of/platform.c:761) |

## Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** a verified resource leak and retry failure, concrete
clock consumers, a reviewed fix confined to one function, an exact
preimage, a successful target build, and passing probe tests.
**Against:** new `-EBUSY` behavior for overlapping claims and narrow
platform reach. **Unresolved:** field frequency, hardware runtime
behavior, and successful-bind teardown on dynamically removed hardware.
|
| 9.2 | **1. Correct and tested — PASS.** Source inspection, EyeQ6
object build, and six isolated control-flow tests. **2. Real bug —
PASS.** Failed registration leaves allocated state and registered clock
names behind. **3. Important issue — PASS.** A transient provider
failure can impair device initialization even after retry. **4. Small
and contained — PASS.** One function, +19/−11. **5. No new feature or
API — PASS.** Uses existing resource and clock interfaces. **6. Applies
locally — PASS.** Exact preimage and clean apply check. |
| 9.3 | No exception category is needed. This qualifies as a driver
resource-management and error-recovery fix. |
| 9.4 | Recommend the candidate unchanged for this checkout. The
decisive benefit is that a transient probe failure no longer leaves
registrations that defeat recovery. |

## Verification

- **Phase 1.** Identified the checkout with `git describe HEAD`, `git
  rev-parse`, and the Makefile. Located `904e5ef5ac484` with a driver-
  path-limited subject search and read its full message and trailers
  with `git show`. The project-specific memory directory had no
  `memory/` index.
- **Phase 2.** Used `git show --numstat --patch`, read the parent and
  patched function, and followed the resource helper to
  `devm_request_mem_region()` and managed unmapping. Verified both blob
  IDs individually after a combined `rev-parse --verify` invocation
  rejected two arguments.
- **Phase 3.** Ran line-limited blame on the candidate parent and local
  `HEAD`, inspected the introducing and related commits, and checked
  ancestry with `git merge-base --is-ancestor`. The introducing commit
  is absent from v6.12 and present in v6.13-rc1 and v6.13. File-limited
  and author-limited logs and `MAINTAINERS` established the prerequisite
  and maintainer history. Temporary sandbox inode exhaustion interrupted
  some first attempts. The checks succeeded on retry.
- **Phase 4.** Ran `b4 dig -c 904e5ef5ac484`, `-a`, and `-w`. The web
  reader could not open lore directly, and some raw-message URLs
  returned HTTP 403. Retrieved and read the v1, v2, and v3 thread
  mboxes, inspected reviewer replies, and checked the stable archive’s
  search-result bodies.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  source reads to trace device population, platform probing, auxiliary-
  device ownership, clock registration, duplicate detection, provider
  lookup, driver-core cleanup, and the eMMC consumer. Compared the late
  rollback with the existing early-clock rollback.
- **Phase 6.** Compared `HEAD` and parent blobs, checked for local
  driver changes, searched its history for equivalent fixes, and ran
  `git apply --check`. Built the candidate driver in a temporary build
  directory using Clang and `eyeq6_defconfig`. The tracked driver was
  unchanged afterward.
- **Phase 7.** Checked Kconfig, Kbuild, the driver match table, both
  maintainer entries, and the 20 most recent path-limited clock-
  subsystem commits.
- **Phase 8.** Ran the candidate’s actual `eqc_probe()` body with mocked
  kernel services. All six cases passed: busy region, absent match data,
  zero late clocks, lookup-table allocation failure, partial clock
  registration followed by provider failure, and successful retry. The
  rollback test used nonsequential indices and checked which clocks were
  unregistered. **Unverified:** EyeQ hardware execution, field failure
  rates, and actual dynamic removal.
- **Phase 9.** Compared the verified scope, behavior, and test results
  with the checked-out stable rules. The decision rests on the local
  resource leak and loss of clock availability on retry. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

**YES**

 drivers/clk/clk-eyeq.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/clk-eyeq.c b/drivers/clk/clk-eyeq.c
index cf37feccc734f..3c00be00889a4 100644
--- a/drivers/clk/clk-eyeq.c
+++ b/drivers/clk/clk-eyeq.c
@@ -513,21 +513,16 @@ static int eqc_probe(struct platform_device *pdev)
 	const struct eqc_match_data *data;
 	struct clk_hw_onecell_data *cells;
 	unsigned int i, clk_count;
-	struct resource *res;
 	void __iomem *base;
 	int ret;
 
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
 	data = device_get_match_data(dev);
 	if (!data)
-		return 0; /* No clocks nor auxdevs, we are done. */
-
-	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-	if (!res)
-		return -ENODEV;
-
-	base = ioremap(res->start, resource_size(res));
-	if (!base)
-		return -ENOMEM;
+		return 0; /* No clocks nor auxdevs, stop here but keep resource reserved */
 
 	/* Init optional auxiliary devices. */
 	eqc_auxdev_create_optional(dev, base, data->reset_auxdev_name);
@@ -559,7 +554,20 @@ static int eqc_probe(struct platform_device *pdev)
 			dev_warn(dev, "failed probing clock %s: %d\n", clk->name, ret);
 	}
 
-	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, cells);
+	ret = of_clk_add_hw_provider(np, of_clk_hw_onecell_get, cells);
+	if (ret) {
+		for (i = 0; i < data->clk_count; i++) {
+			const struct eqc_clock *clk = &data->clks[i];
+			struct clk_hw *hw = cells->hws[clk->index];
+
+			if (!IS_ERR_OR_NULL(hw) && clk->unregister)
+				clk->unregister(hw);
+		}
+
+		kfree(cells);
+	}
+
+	return ret;
 }
 
 #define DIV(_index, _parent_idx, _name, _parent_name,			\
-- 
2.53.0

