Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873590;
	b=DV+1LizlXjhZ9+Oqr4t7cE11x6grOYwHynz9FOF3LgNUy08CshAQ6xGjxVycwqDm3SYp
	 sIgaVAjhQrJGS/In9XaM+CsH7ORsBj/ysFmAosYg4y6u3D41I2L7ZmlSXOusAW0vVi/o3
	 hDClh7sknpq94nWigqAIRNxgw1RGdT1FDTqzL/eEvvkJ0dJa1EUpGAL1eswe6FSsG7OSq
	 fjAZo5JYGak3adPiZlVsXwQhIUPtPTQTtIyFyLlsJQLxw6sQgEYZKk0BFfWTpFu3H2sAu
	 9M/YT1roIPSsLPnWAIOCCh63JqXQ327V3kx6aEj0pxbYZ4jf95xW1Xd76dR625yOvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jTly/ZgoM0EZ/Honjww7vhfH8B4n9Xr5XY6bUPbq3H8=;
	b=bWfRWn3PWsxZFf0++VfK+xgASU5cFwY2pPuPcQB5TCPBmgYmoMzOr+TYU+SsnxhuMW6B
	 Nx56n6fFIuW/7jg13m5eYc0mzu2z5i2+Pj3njbd/JOGqwMEVUUWDbouHx6WJM/Saqrbmc
	 WQ0FRDHaIIdgwGlJGk8cubqG8IR3rVgH4cSZUIOE0LOp6gJ1hgEKvDVWQBLAQdVC7wngA
	 QFcUa3T1W7vdv7nTdkCkSAj8HpWpbiWCxAVyjrWLFDZrsuXwKlDEkJEU2BKPIpp8fma18
	 mO/5vFWLzoABE7iRz4MTmCmA1NZZLUnc2wtYWI+5xReZLzNRH5/fVMCT6M7iK3Zb6cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrQgAH7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88682606DA59;
	Mon, 21 Dec 2026 17:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrQgAH7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D211F000D9;
	Mon, 21 Dec 2026 17:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873590;
	bh=jTly/ZgoM0EZ/Honjww7vhfH8B4n9Xr5XY6bUPbq3H8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WrQgAH7KJU7yKv0DWPfD/U6gGk+yKz1Pq/N8f0ddwZOysncXMprui3TmuDgh7lWgN
	 E5YyjjlosT+3F70eKXCZwNdwptI9HI02/VeWb+LIAQshhFWRZwtBn7pfw7KBgF0N/7
	 Vg7xtrC4YNGD43z8jh5jp5HxG0QJEXBKpiibOQFBtrfi86+XupIPGvLYDlbernu8uc
	 OkUxdHxove7vOomvyxRDQAm5JU8USvT4fwWPs+lLis9B3Yhfy/mUsgtblhR0jzZsR+
	 3yW/zsQAklLdkkDYCDfb/UO0xL8/HD1RThkIsKGF/pYjFRfjTtDi38XhTPFKeDsAFj
	 i/vMrqg70ia/Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peng Fan <peng.fan@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] regmap: fix potential double-free of map->reg_defaults on cache reinit
Date: Mon, 21 Dec 2026 11:52:06 -0500
Message-ID: <20261221171316.1184659-211-sashal@kernel.org>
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

From: Peng Fan <peng.fan@nxp.com>

[ Upstream commit ca685a42b0fda83037a92e3fd58763aa033c124b ]

regcache_exit() frees map->reg_defaults but does not NULL the pointer.
If regmap_reinit_cache() is later called with a config that has neither
reg_defaults nor num_reg_defaults_raw, regcache_init() skips both
allocation branches and leaves the stale pointer in place.  Should
cache_ops->init then fail, the err_free_reg_defaults error path calls
kfree(map->reg_defaults) a second time.

NULL the pointer after freeing so the error-path kfree() is a harmless
no-op.

Assisted-by: LLM
Signed-off-by: Peng Fan <peng.fan@nxp.com>
Link: https://patch.msgid.link/20261002-regmap-lock-2nd-v2-5-e172b0501c52@nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `ca685a42b0fda` to the checked-out **Linux v7.3.6** tree.
`regcache_exit()` frees the defaults array while leaving its address in
a map that `regmap_reinit_cache()` reuses. Local source confirms a
second free can follow. Clearing the pointer fixes that ownership error
with one assignment. A three-way merge produced the intended change, and
the adapted `regcache.o` compiled against this checkout.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `regmap`, action `fix`. The stated intent is
to prevent a double-free of register defaults during cache
reinitialization. |
| 1.2 Trailers | `Assisted-by: LLM` · `Signed-off-by: Peng Fan
<peng.fan@nxp.com>` · `Link:` to the v2 submission · `Signed-off-by:
Mark Brown <broonie@kernel.org>`. The commit has no `Fixes`, `Reported-
by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable Cc trailer.
[Submission linked by the
commit](https://patch.msgid.link/20261002-regmap-
lock-2nd-v2-5-e172b0501c52@nxp.com) |
| 1.3 Body | The old cache owns a defaults array. After teardown, a new
configuration with neither explicit nor raw defaults skips both
assignments to `map->reg_defaults`. If backend initialization fails,
error cleanup frees the old address again. The message gives no affected
version, observed crash, stack trace, or reproducer. |
| 1.4 Hidden fix | The subject and body explicitly identify a memory-
lifetime bug. Its placement in a cleanup series understates the
standalone value of this patch. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/base/regmap/regcache.c`, **+1/−0**, one hunk
in `regcache_exit()`. |
| 2.2 Before and after | Previously, the last operation in cache
teardown was `kfree(map->reg_defaults)`. The patch adds
`map->reg_defaults = NULL` immediately afterward. It changes the state
seen by the next initialization or teardown. |
| 2.3 Mechanism | A double-free caused by stale ownership state. In
v7.3.6 the defaults assignments are conditional, and a backend
initialization error reaches an unconditional
`kfree(map->reg_defaults)`. The allocator explicitly accepts `NULL`.
[Defaults allocation](/home/sasha/linux-
cve/drivers/base/regmap/regcache.c:192) · [Error
cleanup](/home/sasha/linux-cve/drivers/base/regmap/regcache.c:262) ·
[`kfree()` contract](/home/sasha/linux-cve/mm/slub.c:6775) |
| 2.4 Quality | The assignment occurs after the backend exit callback
and after the array’s lifetime ends. It preserves callback order,
locking, return values, and allocation behavior. Its scope is the
pointer to the **old** array released by `regcache_exit()`. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame attributes the current placement of the
free to `0cb7ae981894f`, which moved an existing free. The underlying
interaction is older. Merge `8569d023a0db6` brought runtime
reinitialization from `bf315173359b2` together with config-based
defaults selection from `720e4616e8fd8` and backend-error cleanup from
`bd061c78cabc2`. The merged source contains the complete failure path.
Its first mainline release was **v3.3**, verified against the release
tags. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. The attribution
above comes from blame, parent comparisons, and inspection of the merged
source. |
| 3.3 File history | `e7662bced2e98` moved hardware readback and changed
the error label used by backend initialization. Local commit
`abff0a48b110f` changed cache lifecycle locking. Both frees remain in
v7.3.6. Upstream commit `81556a7aec225` introduced the helper visible in
the candidate’s patch context. |
| 3.4 Author | Peng Fan previously contributed regmap debugfs commit
`74edd08a4fbf5` and authored the surrounding regcache cleanup series.
`MAINTAINERS` identifies Mark Brown, the committer and final signatory,
as the regmap maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:23072) |
| 3.5 Dependencies | The assignment uses an existing field and requires
no helper from the series. The local merge and build independently
confirm it stands alone. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the committed patch by
patch ID to **v2 5/7**. `b4 dig -a` found v1 and v2. A reply in the v2
thread led to **v3**. Comparing the archived diffs showed the same fix
in v1 7/7, v2 5/7, and v3 5/7. Brown retained v2 and requested an
incremental change for a `goto` issue in another patch. I found no
objection or stable nomination specific to this fix in those threads.
[v2 discussion](https://lore.kernel.org/all/20261002-regmap-
lock-2nd-v2-0-e172b0501c52@nxp.com/) · [Maintainer’s v3
reply](https://lore.kernel.org/all/asZHudwIW5QkdhCg@sirena.co.uk/) |
| 4.2 Recipients | `b4 dig -w` listed Peng Fan, Mark Brown, Greg Kroah-
Hartman, Rafael J. Wysocki, Danilo Krummrich, LKML, and the driver-core
list. Brown confirmed taking the series into his upstream tree. No
individual formal review trailer was recorded. [Maintainer reply](https:
//lore.kernel.org/all/179130291324.150114.9760230237322324458.b4-ty@b4/)
|
| 4.3 Bug report and testing | The commit link leads to the patch
submission. The author reported running the regmap KUnit suite with
lockdep enabled and a clean sparse build. I found no separate incident
report, affected-user count, or test result specific to this double-
free. [Author’s test
report](https://lore.kernel.org/all/20261002-regmap-
lock-2nd-v2-0-e172b0501c52@nxp.com/) |
| 4.4 Series | The other v2 patches cover locking helpers, sync
dispatch, control flow, array allocation, and debugfs. The v3 review
concern concerned patch 7. The candidate’s one-line diff was identical
across revisions. [v3 cover
letter](https://lore.kernel.org/all/20261007-regmap-
lock-2nd-v3-0-0e590c4125be@nxp.com/) |
| 4.5 Stable discussion | Searches by subject and by the relevant
function and field names returned no retrievable stable-list match. The
stable archive returned HTTP 403/404 on the attempted queries. An
independent stable nomination or objection remains unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | Only `regcache_exit()` changes. [Local
function](/home/sasha/linux-cve/drivers/base/regmap/regcache.c:268) |
| 5.2 Callers | It has three direct local call sites: `__regmap_init()`
on device-attachment failure, `regmap_reinit_cache()` when replacing an
existing cache, and `regmap_exit()` during final release. The latter two
explain why a freed address can be encountered again. [Initialization
unwind](/home/sasha/linux-cve/drivers/base/regmap/regmap.c:1167) ·
[Reinitialization](/home/sasha/linux-
cve/drivers/base/regmap/regmap.c:1426) · [Final
release](/home/sasha/linux-cve/drivers/base/regmap/regmap.c:1467) |
| 5.3 Callees | Local `regcache_exit()` invokes `regcache_hw_exit()`,
the optional backend `exit`, and `kfree()`. The local flat, rbtree, and
maple backend initializers all have allocation-failure returns.
[Flat](/home/sasha/linux-cve/drivers/base/regmap/regcache-flat.c:30) ·
[Rbtree](/home/sasha/linux-cve/drivers/base/regmap/regcache-
rbtree.c:184) · [Maple](/home/sasha/linux-
cve/drivers/base/regmap/regcache-maple.c:293) |
| 5.4 Driver reachability | The SSM3515 amplifier gives a concrete local
example of the same stale ownership. Its probe initializes and then
reinitializes a managed map with explicit defaults. If copying the
**replacement** defaults fails, `regcache_init()` returns before
overwriting the old address. Managed release later calls
`regmap_exit()`. Clearing the pointer protects that teardown too. For
the commit’s exact defaults-to-no-defaults transition, I verified the
core path but found no specific in-tree driver making that transition.
OPT4001, for example, uses a defaults-free configuration both times.
[SSM3515 probe](/home/sasha/linux-cve/sound/soc/codecs/ssm3515.c:401) ·
[Copy and assignment](/home/sasha/linux-
cve/drivers/base/regmap/regcache.c:192) · [Managed
release](/home/sasha/linux-cve/drivers/base/regmap/regmap.c:1185) ·
[OPT4001 probe](/home/sasha/linux-cve/drivers/iio/light/opt4001.c:359) |
| 5.5 Sibling patterns | Flat, rbtree, and maple teardown already clear
`map->cache` after releasing backend storage. The candidate applies that
same ownership rule to the separate defaults array.
[Flat](/home/sasha/linux-cve/drivers/base/regmap/regcache-flat.c:64) ·
[Rbtree](/home/sasha/linux-cve/drivers/base/regmap/regcache-
rbtree.c:223) · [Maple](/home/sasha/linux-
cve/drivers/base/regmap/regcache-maple.c:332) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6** at
`1a0388846138e`. The Makefile independently reports 7.3.6. The old array
is freed at line 283 and the initialization error path frees the field
at line 263. [Teardown](/home/sasha/linux-
cve/drivers/base/regmap/regcache.c:283) · [Error
path](/home/sasha/linux-cve/drivers/base/regmap/regcache.c:263) |
| 6.2 Application | Plain `git apply --check` failed because this tree
open-codes the backend exit where the upstream context says
`regcache_locked_exit(map)`. With two lines of context the hunk applied
at the correct free. A three-way file merge also succeeded and produced
byte-identical source. The adapted object compiled against the local
x86-64 configuration. |
| 6.3 Equivalent fix | Scoped history, ancestry, and direct inspection
found no equivalent pointer reset. The local changes to debugfs teardown
and cache locking leave this ownership defect in place. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | **IMPORTANT** — regmap is shared driver
infrastructure. Exposure depends on a driver using a cached regmap and
reinitializing it. [Kconfig](/home/sasha/linux-
cve/drivers/base/regmap/Kconfig:6) |
| 7.2 Activity | The latest 20 local regmap history entries include
cache lifecycle, locking, synchronization, defaults sorting, and IRQ
fixes. The subsystem is active, while the ownership defect predates
those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Driver- and configuration-specific. Local
reinitialization callers include audio, IIO, MFD, and pinctrl drivers.
Calling the API alone does not establish exposure. |
| 8.2 Trigger | The old cache must have owned a defaults array, and the
map must reach another cleanup before a replacement pointer is
installed. The commit describes backend initialization failure. The
SSM3515 path establishes a separate defaults-copy failure case. Neither
requires concurrency. Frequency and direct unprivileged reachability are
unverified. |
| 8.3 Severity | **HIGH** — a second free of kernel heap storage.
Allocator corruption or a kernel fault is a possible consequence. No
observed crash, privilege escalation, or exploit is established by the
reviewed evidence. [Allocator double-free check](/home/sasha/linux-
cve/mm/slub.c:573) |
| 8.4 Risk–benefit | The benefit is preventing an invalid kernel free on
a verified ownership path. Regression risk is very low: one assignment
after the last valid use, with no change to locking, backend operations,
or interfaces. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For inclusion:** both frees exist locally, a driver
path benefits, the fix is one line, the author reported series testing,
and the local backport merges and builds. **Limitations:** the ordinary
patch context differs, no field incident was found, and exact runtime
failure coverage is unverified. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** Ownership and
`kfree(NULL)` semantics verified, author-reported KUnit and sparse
testing, local object build. **2. Real bug — PASS.** The old pointer can
reach a second free. **3. Important — PASS.** Kernel heap double-free,
high severity. **4. Small and contained — PASS.** One line in one
function. **5. No new feature or API — PASS.** Internal teardown state
only. **6. Applies locally — PASS.** Verified three-way merge and build.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8) |
| 9.3 Exception | No exception needed. This qualifies as a memory-safety
fix. |
| 9.4 Decision | Take the one-line pointer reset for v7.3.6. It requires
no companion patch from the cleanup series. |

### Verification

- **Phase 1.** Located the commit by path-limited subject search. `git
  show` and Git’s trailer parser verified the author, committer,
  message, and four trailers.
- **Phase 2.** `git show --numstat -p`, the candidate parent, local
  `regcache.c`, and the local `kfree()` implementation verified the
  diff, both frees, conditional assignments, and NULL behavior.
- **Phase 3.** Line-limited blame, path-limited logs, historical source,
  merge-parent comparisons, and `git merge-base --is-ancestor`
  distinguished the original interaction from later code movement.
  Author-scoped history and `MAINTAINERS` verified contributor roles.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Some
  individual lookups returned 503 and direct web views failed.
  Downloaded and read the v1, v2, and v3 lore mailboxes, compared the
  diffs, and checked cover letters and replies. Global archive searches
  recovered the series. Stable-specific searches yielded no retrievable
  discussion.
- **Phase 5.** Semcode was unavailable. `git grep`, `rg`, and source
  inspection identified all three direct teardown callers, driver
  reinitialization sites, backend callbacks, and managed release.
  Comparing driver configurations distinguished a verified local benefit
  from the unverified exact driver transition.
- **Phase 6.** Checked `HEAD`, version, file history, candidate
  ancestry, and current source. Ran both patch-context checks, applied
  the adjusted diff to a temporary copy, compared a three-way merge, and
  compiled `regcache.o`. The tracked regcache source stayed clean.
- **Phase 7.** Read regmap Kconfig, `MAINTAINERS`, and the latest 20
  path-limited subsystem history entries.
- **Phase 8.** Traced the SSM3515 configuration, probe, defaults-copy
  failure, and release callback. Inspected the allocator’s double-free
  check. Runtime incidence, an unprivileged trigger, and an actual crash
  remain unverified.
- **Phase 9.** Compared the evidence with the checkout’s stable rules
  and confirmed mainline ancestry. Local verification was an object
  build and source review. The KUnit and sparse results are the author’s
  series-level report.

**YES**

 drivers/base/regmap/regcache.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/base/regmap/regcache.c b/drivers/base/regmap/regcache.c
index b137ded7fdd44..9ff333940367e 100644
--- a/drivers/base/regmap/regcache.c
+++ b/drivers/base/regmap/regcache.c
@@ -281,6 +281,7 @@ void regcache_exit(struct regmap *map)
 	}
 
 	kfree(map->reg_defaults);
+	map->reg_defaults = NULL;
 }
 
 /**
-- 
2.53.0

