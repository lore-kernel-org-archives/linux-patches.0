Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875413;
	b=kngwqX78pWNiDu2G4Z5134Z9udUfxtiGNgcujWRLVL7psir7aoBiGYtosWaBfY3UEJQ7
	 MztyhSpCd/nibDMGGJ8fq12syyu8Cm/E92Zs3ocg5+IPkdXE6eTzJN5K4rCsQhbkn9Ei2
	 wRYUm+Z8zusV1qvDw0hB077JoH6iPow3sObHwe/o/JhB2mrFmepGi9aK6N0UrgfPBx3xy
	 y2U80GbcwSTYs9bPuedRpZC9CKXDAe1F1cqzzR2TBRxRiWwuIDxdHLYvngl4nCmE+SxFW
	 z8s0nNv1fOes7rzd0a3dF6jrL//g2tmtjXzW3tomHYH4AiSnowueKI8krMoMzwWHk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tnzHKC/l7JxDjThmXKG3LOR5DuiWU6vHDj9d6JHhWy8=;
	b=wGEWzBwymInNCRDnZORc00MRoM/mL2XN8bXe1o/O0AHL8pdDbtOTUADZVJl7nDivxd45
	 lbyk4xAKtMo4if1ACO2U/IN/NQgLpd9mKZ4DfFo1Yd9egjATiXzsPFD5twewehrdAxrpH
	 WZYKb7BUXY4snddfgI4qV2swYBT0S56TdaFLFR/2uYuRe61D/b08+ugErewFTClwwFpQe
	 RoPhlPENQaO1Y9JwBvKn9u4RzHrqDEPR1Fd0U0BR1gkIJjRgAcVz7XpDgxH5aRARC73yg
	 iukkeDddHmoKPbIjljN/ul4ZRZaQIiGK3QSo8neUgPz3CC0T1X/BtrEH9bQYmdxWM3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXD5MLMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A0D608EA96;
	Mon, 21 Dec 2026 17:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXD5MLMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3D41F000D9;
	Mon, 21 Dec 2026 17:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875412;
	bh=tnzHKC/l7JxDjThmXKG3LOR5DuiWU6vHDj9d6JHhWy8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hXD5MLMXoZiynWXObvBj/SA2zFrg0gZeCQpNud7r2aAwpfsauF36kA4x27Ps2a5RI
	 xfnCDAKvEFDg14nWWRIx+S1sAIcTv69Z26tMj7dDX9uiFnYB0qwv5xbG0EN41DeCqL
	 t3BoDmoy6yj4Azzk3+RrXOzwPLwVLahMrQQAVPldFdxVEqFW/BOua6amGUiqY0LjiD
	 3YvzxLD4EvNaor616Kq+Xd1aZFZaWt3E5z1fJt0o2ixqTOzAfzllQRZfo6TtztmxHf
	 +R62E/yasRK+lK2XiMY3wmHvJzUt7o92GNaDDDgnige+OBeazW1hcaY/r5RWEln89y
	 hyT6TMw+eR8YQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	ira.weiny@intel.com,
	bwidawsk@kernel.org,
	dan.j.williams@intel.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] cxl/region: Fix the return value in devm_cxl_add_region() kernel-doc
Date: Mon, 21 Dec 2026 12:08:41 -0500
Message-ID: <20261221171316.1184659-1206-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 2dfb4796d19b06c47f12dc358023bc00d30e500f ]

devm_cxl_add_region() returns the new struct cxl_region, or an ERR_PTR()
on failure, but its kernel-doc says "0 if the region was added to the
@cxlrd, else returns negative error code", which was never true.
Describe the pointer.

[ dj: Dropped Fixes tag as it's a comment fix and not code fix. ]

Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Link: https://patch.msgid.link/20260911221748.7212-1-kmehltretter@gmail.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2dfb4796d19b` to the checked-out Linux v7.3.6 tree.** Its
kernel-doc tells readers that `devm_cxl_add_region()` returns zero on
success. The helper actually returns the new `struct cxl_region *` on
success and an error pointer on failure. The exact patch applies
cleanly, and I verified that it corrects the generated documentation. It
qualifies under the requested documentation-fix exception. [Local
comment and implementation](/home/sasha/linux-
cve/drivers/cxl/core/region.c:2743)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `cxl/region`. Action `Fix`. The subject identifies the
return-value description in `devm_cxl_add_region()` kernel-doc. |
| 1.2 | The committed trailers are `Assisted-by: LLM`, `Signed-off-by:
Karl Mehltretter <kmehltretter@gmail.com>`, `Reviewed-by: Jonathan
Cameron <jonathan.cameron@oss.qualcomm.com>`, `Link:` to the original
submission, and `Signed-off-by: Dave Jiang <dave.jiang@intel.com>`.
There is no committed `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`,
or stable `Cc` trailer. [Original submission](https://patch.msgid.link/2
0260911221748.7212-1-kmehltretter@gmail.com) |
| 1.3 | The author describes an integer return convention mistakenly
documented for a pointer-returning helper. The symptom is visible in the
generated **Return** section. The message gives no affected version or
runtime incident. |
| 1.4 | The fix is explicit. The maintainer identified it as a comment
correction, and the diff confirms that scope. [Maintainer reply](https:/
/lore.kernel.org/r/2a3e8c7c-4430-42fa-9489-1ced969324e6@intel.com) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `drivers/cxl/core/region.c`, **+1/−1**, one hunk. The edited
line belongs to the kernel-doc for `devm_cxl_add_region()`.
`kill_regions()` appears only as the preceding function in the hunk
header. |
| 2.2 | Before the edit, readers are told to expect zero or a negative
integer. Afterward, they are told to expect the new region or
`ERR_PTR()` carrying the error. The edit covers the descriptions of both
success and failure. |
| 2.3 | Documentation correctness. The success path returns `cxlr`. An
allocation error propagates as an error pointer. Naming, device
registration, and XArray insertion failures return `ERR_PTR(rc)`.
[Helper and return paths](/home/sasha/linux-
cve/drivers/cxl/core/region.c:2756) |
| 2.4 | The wording matches every return path. The patch edits one
comment line, and the kernel-doc output comparison shows exactly one
changed line. Runtime regression risk is negligible. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes both the incorrect comment and the pointer-
returning declaration to `779dd20cfb56` (*cxl/region: Add region
creation support*). Its original implementation already returned a
region or an error pointer. Ancestry checks place its first mainline
release at **v6.0**, present by v6.0-rc1. |
| 3.2 | The committed message has no `Fixes` target. The original
submission named `779dd20cfb56`, and Dave Jiang explained why he removed
the tag. That commit is an ancestor of local `HEAD`. An intervening fix,
`49ba7b515c4c`, addressed a memregion leak and left this documentation
error in place. [Submission](https://patch.msgid.link/20260911221748.721
2-1-kmehltretter@gmail.com) · [Maintainer reply](https://lore.kernel.org
/r/2a3e8c7c-4430-42fa-9489-1ced969324e6@intel.com) |
| 3.3 | The recent file history includes region-deletion synchronization
(`4dd86ca99fff`, abbreviated in Git as `4dd86ca99ffcc`) and error-
pointer logging (`4ee75140669c`). The documentation patch is standalone.
|
| 3.4 | Karl Mehltretter is the patch author. The path-limited author
search found this candidate alone through the upstream commit and no
authored CXL commits on local `HEAD`. Jonathan Cameron and Dave Jiang
are listed CXL maintainers. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:6563) |
| 3.5 | No prerequisite is needed. The local tree already has the
documented signature and return behavior, and the upstream hunk applies
directly. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the original submission by patch ID. It found
one revision, v1, with two replies. Cameron supplied his review. Jiang
explained the trailer change. Neither reply raised a technical objection
or requested a stable backport. [Submission](https://patch.msgid.link/20
260911221748.7212-1-kmehltretter@gmail.com) · [Review](https://lore.kern
el.org/r/20260912000612.04db0b2a@jic23-hlaptop) · [Maintainer reply](htt
ps://lore.kernel.org/r/2a3e8c7c-4430-42fa-9489-1ced969324e6@intel.com) |
| 4.2 | `b4 dig -w` confirmed that all six listed CXL maintainers were
included, along with `linux-cxl` and `linux-kernel`. Cameron was the
reviewer of record. |
| 4.3 | The `Link` points to the patch submission. The thread contains
no separate incident report, crash trace, or affected-user count. |
| 4.4 | The archive search and `b4 dig -a` identified a single
`[PATCH]`. There are no companion patches in the matched series. |
| 4.5 | Stable-archive searches for the helper plus `kernel-doc`, and
for the helper plus the patch-body wording, returned no matches. No
stable-specific discussion was found in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `devm_cxl_add_region()` is the sole documented function
affected. No function body is edited. |
| 5.2 | Its sole direct caller, `__create_region()`, forwards the
pointer. Its two callers, `create_region_store()` and
`construct_region()`, both test `IS_ERR(cxlr)`. [Direct
caller](/home/sasha/linux-cve/drivers/cxl/core/region.c:2829) · [Sysfs
caller](/home/sasha/linux-cve/drivers/cxl/core/region.c:2847) ·
[Construction caller](/home/sasha/linux-
cve/drivers/cxl/core/region.c:3779) |
| 5.3 | The helper calls `cxl_region_alloc()`, `dev_set_name()`,
`device_add()`, and `xa_insert()`. Its cleanup paths call `put_device()`
or `unregister_region()`. Each failure returns an encoded error pointer.
[Implementation](/home/sasha/linux-cve/drivers/cxl/core/region.c:2746) |
| 5.4 | RAM and persistent-memory region creation reach the helper
through sysfs. Endpoint probe also reaches it through
`discover_region()`, `cxl_add_to_region()`, and `construct_region()`.
Both paths use the actual pointer contract. [Sysfs
attributes](/home/sasha/linux-cve/drivers/cxl/core/region.c:2854) ·
[Endpoint discovery](/home/sasha/linux-cve/drivers/cxl/port.c:155) |
| 5.5 | The nearby allocator returns `ERR_PTR(-ENOMEM)` on allocation
failure, consistent with the corrected text. A search of `drivers/cxl`
found the erroneous phrase only in this comment.
[Allocator](/home/sasha/linux-cve/drivers/cxl/core/region.c:2596) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
incorrect comment is present at line 2743, directly above the pointer-
returning declaration. [Local source](/home/sasha/linux-
cve/drivers/cxl/core/region.c:2743) |
| 6.2 | `git apply --check --verbose` accepted the exact upstream patch
with a 12-line offset. Applying it to a temporary copy also succeeded.
No backport adjustment is required. |
| 6.3 | The local history search for changes to this return sentence
found only its introduction. Generating kernel-doc from the checkout
reproduced the incorrect wording. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, specific to CXL region management.
`CONFIG_CXL_REGION` controls compilation of `region.o`. The
documentation audience is developers and maintainers working with this
helper. [Kconfig](/home/sasha/linux-cve/drivers/cxl/Kconfig:197) ·
[Build rule](/home/sasha/linux-cve/drivers/cxl/core/Makefile:18) |
| 7.2 | The subsystem is actively maintained. The latest 20 local
`drivers/cxl` commits include region, port, PCI, and core changes. The
line-level history independently establishes the age of this particular
error. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is readers of the CXL helper
documentation. The inspected callers already handle error pointers
correctly. |
| 8.2 | Reading the source or generating the helper’s kernel-doc exposes
the error. No hardware, timing condition, or privileged operation is
required to observe it. There is no runtime failure to trigger through
sysfs. |
| 8.3 | **LOW severity.** The documentation gives the wrong success
value and error representation. The commit and review thread identify no
operational failure. |
| 8.4 | **Modest benefit, negligible runtime risk.** Stable-tree readers
get an accurate contract for both success and failure. The one-line
correction applies cleanly and produces the intended output. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** a reproducible error in local documentation, verified
return paths, maintainer review, a clean apply, and a tested
documentation change. **Against:** low severity and no demonstrated
runtime incident. **Unresolved:** the number of readers affected is
unknown and carries no weight in the decision. |
| 9.2 | **1. Correct and tested — PASS.** Checked every return and
generated kernel-doc before and after. **2. Real bug — PASS.** The local
documentation gives readers a demonstrably false contract. **3.
Important operational issue — FAIL.** Severity is low. **4. Small and
contained — PASS.** One comment line. **5. No new feature or API —
PASS.** The declaration and implementation are identical. **6. Applies
locally — PASS.** The exact hunk applied cleanly. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 | **Documentation-fix exception.** The correction changes the
technical meaning of the return contract, which gives it a concrete
benefit beyond editorial cleanup. |
| 9.4 | The documentation exception, verified local mismatch, and clean
rendering support backporting the commit to **v7.3.6**. |

### Verification

- **Phase 1.** Located the candidate by exact subject in path-limited
  history. `git show` confirmed upstream SHA `2dfb4796d19b`, the body,
  author, and all trailers.
- **Phase 2.** `git show --numstat -p` confirmed one replacement in one
  file. Read the local allocator, success return, and all failure exits.
  `git show --check` reported no whitespace issue.
- **Phase 3.** Ran line-limited `git blame`, inspected `779dd20cfb56`,
  and checked ancestry against v5.19, v6.0-rc1, v6.0, and local `HEAD`.
  Reviewed path-limited file, helper, and author histories, the
  intervening leak fix, and the CXL maintainer entry.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and
  read all three messages from the retrieved thread. Direct web opens
  failed and the Atom searches returned HTTP 403. Lore’s mbox search
  endpoint worked, finding the CXL submission and returning explicit no-
  match responses for the stable queries.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source inspection to trace both caller paths, the helper’s
  callees, and sibling error-pointer handling. Checked the sysfs ABI and
  endpoint discovery source.
- **Phase 6.** Checked the Git description, Makefile version, local file
  status, and history of the return sentence. Ran the applicability
  check against the checkout, applied the patch to a temporary copy, and
  rendered both versions with `scripts/kernel-doc`. Both runs exited
  successfully without diagnostics. Their output differed only in the
  corrected return line.
- **Phase 7.** Checked `MAINTAINERS`, CXL Kconfig and Makefile entries,
  and the latest 20 path-limited subsystem commits.
- **Phase 8.** Compared observed documentation output with the actual
  caller behavior and the three-message review thread. No runtime or
  hardware test was performed. The verified effect is the change in
  documentation.
- **Phase 9.** Read the checkout’s stable rules, verified mainline
  ancestry, and applied the requested documentation exception separately
  from the operational-severity criterion.

**YES**

 drivers/cxl/core/region.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 66d240c4265d3..468cfe707ced3 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2745,7 +2745,7 @@ void kill_regions(struct cxl_root_decoder *cxlrd)
  * This is the second step of region initialization. Regions exist within an
  * address space which is mapped by a @cxlrd.
  *
- * Return: 0 if the region was added to the @cxlrd, else returns negative error
+ * Return: the new region if it was added to the @cxlrd, else an ERR_PTR() with the error
  * code. The region will be named "regionZ" where Z is the unique region number.
  */
 static struct cxl_region *devm_cxl_add_region(struct cxl_root_decoder *cxlrd,
-- 
2.53.0

