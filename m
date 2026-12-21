Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873393;
	b=iufDdYcfLZD/M7REa9FAL1q9ggluNqMEVzXp7IWXoTt2Vtf1n4wuQcBGJ3GdCLvs12Du
	 IIj5GATgvxEFwGFCPTsjEvVwIiJMe4XWkaKR45u9t5WUF7y+PKuQickM6ICNTKDZDz5PE
	 vTLWS5weej7FclddJHQ86cbUXTyeAnVSqHIOsF2Swq9Kr+b5dCSYFEsW9UGL0IbUztIDl
	 igJFJWiGXEpC5ENakbET3PFmmrdgRwwq1klm48hoVjLQqwF5jZpUlNbxzSTPr2HbRniTK
	 IXbrLaQPsDMRQFx4xWZHSO8QK2h5VudV6SV3FkJdgnpzuQa2BpFteN1GpPm1y3NRXIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=z97b9WtVPB+UxkrB5HputVk5u4MrSzT89YhuAMtdl6A=;
	b=xmQKAznz/moTwTpG3Z+Px1uDBDMYuAr+IJi0mvzoWXLjUIyzN3Qo5LcdYEcorORS/9A6
	 D/6zFUDXiQFI55jfhK693LBggDPHiZlWX169JgBn3zoNA4/3xK88gkboQvT85LixFHQv/
	 EZesWflIi8tdpd45SpnxJ/81PRdcYfmt1xiNNygr5X0nEhSAB5wT2rSYOBetAFqmwewe7
	 9PNrVhwp0EME66jNVd9kND5pLIoDhrpu9iGpzkX2Z07zSe0MUP7ZRYFtPgjrh0LW0LIPT
	 A6uKOIWVfWmbhsUSjMz2IisUaGn/s+fpFPX9RgMxI+yT9PS8mepSzgpE/jlXCaPkExw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXH3xdQ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477796079630;
	Mon, 21 Dec 2026 17:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXH3xdQ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991161F000D9;
	Mon, 21 Dec 2026 17:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873392;
	bh=z97b9WtVPB+UxkrB5HputVk5u4MrSzT89YhuAMtdl6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LXH3xdQ0f36hqMpCTr5euOd9O7Ehy9PaALQhCBmAgCC4e6pkA5wxEXZaxmQ1Mcxa2
	 e6UulCOADp/qnbn14y/D7JPu0W9NKwrOFDNDbZKo27CRQYzmJ4Y88WxLg6lNC7t08f
	 8RqV3PjJVeG7O10X5nFl1HGJ7z+Kw9z5dt0zUlcdR5FFudkkdPuLVC41fQgOsiKZa5
	 TYtGrOiGp0L7mmG3O19lYPXFtESnTAfIJavufBMfzqgLQzYP7tmxv+fD3HDcG7PL8+
	 pINiO42+4QtrM7CEol7Fb99P9zLqZ0RfCcWpzxFvaIRLJ863rdEt3wUcIl/9iVlwpj
	 mdJol/BtoYAyA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dmaengine: mv_xor: return descriptor to free pool on io_win failure
Date: Mon, 21 Dec 2026 11:50:21 -0500
Message-ID: <20261221171316.1184659-106-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 5d5f4b3407d6ec86e76d094c332301135f493636 ]

When mv_xor_prep_dma_xor() allocates a descriptor slot and then
mv_xor_add_io_win() fails in the source-address loop, the slot
stays on the allocated list and is never reclaimed, leaking a
descriptor resource.

Return the slot to the free pool under the channel lock before
returning NULL on failure.

Assisted-by: opencode:big-pickle
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260909234924.103418-1-rosenp@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5d5f4b3407d6` to the checked-out Linux v7.3.6 tree.** Each
failed source-window setup strands one descriptor until channel
resources are freed. Repeated failures can exhaust the pool and prevent
subsequent valid DMA requests from obtaining a descriptor. The patch
applies cleanly, and a focused test confirmed that the same slot can
serve a valid request after the error. [Local failure
path](/home/sasha/linux-cve/drivers/dma/mv_xor.c:583) · [Upstream commit
](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/com
mit/?id=5d5f4b3407d6ec86e76d094c332301135f493636)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `dmaengine: mv_xor`. Action verb `return`.
  The intent is to return an allocated descriptor to the channel’s free
  pool when source I/O-window setup fails.
- **1.2 Record:** The commit has five trailers, in order: `Assisted-by:
  opencode:big-pickle`, `Signed-off-by: Rosen Penev <rosenp@gmail.com>`,
  `Reviewed-by: Frank Li <Frank.Li@nxp.com>`, `Link:
  https://patch.msgid.link/20260909234924.103418-1-rosenp@gmail.com`,
  and `Signed-off-by: Vinod Koul <vkoul@kernel.org>`. The commit has no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer. The original submission does identify the introducing commit.
  [Original submission](https://patch.msgid.link/20260909234924.103418-
  1-rosenp@gmail.com)
- **1.3 Record:** The author describes a source-address check returning
  an error after slot allocation. The caller receives `NULL` and loses
  access to the slot. The message gives no crash trace, reproducer,
  affected release, or field report. Its “never reclaimed” wording
  applies during channel use. Channel-resource teardown explicitly
  drains `allocated_slots`. [Teardown](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:647)
- **1.4 Record:** This is an explicit resource-leak fix. Each qualifying
  error leaves one fewer descriptor available for subsequent work.

### Phase 2 — Diff and ownership

- **2.1 Record:** One file, `drivers/dma/mv_xor.c`, one hunk, one
  function, **6 insertions and 1 deletion**. The only function modified
  is `mv_xor_prep_dma_xor()`.
- **2.2 Record:** Before the patch, `mv_chan_alloc_slot()` moves a node
  from `free_slots` to `allocated_slots`. If a source-window check then
  fails, preparation returns `NULL` immediately. The patch takes
  `mv_chan->lock` with `spin_lock_bh()`, moves that node back to
  `free_slots`, releases the lock, and returns the same `NULL`. The
  destination check occurs before allocation.
  [Allocator](/home/sasha/linux-cve/drivers/dma/mv_xor.c:349) ·
  [Preparation](/home/sasha/linux-cve/drivers/dma/mv_xor.c:571)
- **2.3 Record:** The leaked resource is a slot in a bounded per-channel
  pool. Normal cleanup examines `completed_slots` and the submitted
  `chain`. The failed descriptor sits on neither. Only a later
  `mv_xor_tx_submit()` would put it on the hardware chain, and the
  failed preparation returns no descriptor to submit.
  [Cleanup](/home/sasha/linux-cve/drivers/dma/mv_xor.c:263) ·
  [Submission](/home/sasha/linux-cve/drivers/dma/mv_xor.c:382)
- **2.4 Record:** The rollback uses the allocator’s lock and reverses
  its list move. Reuse is safe even if an earlier source was already
  recorded. The next preparation resets `desc_command`, and each
  accepted source sets its enable bit anew. The additional critical
  section contains one list operation and runs only on this error path.
  [Descriptor initialization](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:48) · [Source programming](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:89)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the source-window check and bare
  `return NULL` to Stefan Roese’s `77ff7a706f01`, “dmaengine: mv_xor:
  Add support for IO (PCIe) src/dst areas.” Its diff introduced that
  return after allocation. Ancestry checks place it in v4.9-rc1 and
  v4.9, outside v4.8, and in the local `HEAD`. The first mainline
  release containing it was **v4.9**. [Introducing commit](https://git.k
  ernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=77ff7
  a706f014a56d38f07acf220f381a8fe0fd8)
- **3.2 Record:** The committed message has no `Fixes:` trailer to
  follow. The mailed patch names `77ff7a706f01`, independently
  confirming the blame result. The intervening file history and current
  source show that the error return survived in this checkout. [Mailed p
  atch](https://patch.msgid.link/20260909234924.103418-1-
  rosenp@gmail.com)
- **3.3 Record:** The recent local change `493949e28a12` kills a tasklet
  on channel-add failure. It is the only difference in this file between
  the candidate’s parent and local `HEAD`, and its hunk is in
  `mv_xor_channel_add()`. It does not alter descriptor preparation.
- **3.4 Record:** Rosen Penev is a recurring DMAengine contributor.
  Path-limited author history includes the separate `mv_xor` tasklet fix
  and several `fsl_raid` fixes. `MAINTAINERS` identifies Vinod Koul as
  DMAengine maintainer and Frank Li as reviewer. [DMAengine
  maintainers](/home/sasha/linux-cve/MAINTAINERS:7700)
- **3.5 Record:** The commit is standalone. All lists, lock operations,
  and descriptor fields it uses exist in this checkout. Subsequent
  upstream changes to this file also leave the repaired hunk intact.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search found one unnumbered v1, posted September 9, 2026. Frank Li
  supplied his review, and Vinod Koul linked the resulting upstream
  commit. An automated reviewer raised three explicitly pre-existing
  concerns about MBus synchronization and teardown. The four-message
  thread contains no NAK, requested change to this rollback, or stable
  nomination. [Review thread](https://lore.kernel.org/dmaengine/20260909
  234924.103418-1-rosenp@gmail.com/T/)
- **4.2 Record:** `b4 dig -w` identified Rosen Penev, Vinod Koul, Frank
  Li, Stefan Roese, `dmaengine@vger.kernel.org`, and `linux-
  kernel@vger.kernel.org`. Frank Li’s reply verifies the review
  independently of the recipient list. [Review
  reply](https://lore.kernel.org/dmaengine/aqILzde0y_CTT8gM@SMW015318/)
- **4.3 Record:** The commit link leads to the patch submission. A lore
  search for the driver, descriptor, and `io_win` returned that patch
  and its three replies. I found no separate user or sanitizer report.
  Field incidence and the number of affected users are unknown.
- **4.4 Record:** The maintainer’s reply identifies this as patch `1/1`.
  The author also posted separate tasklet and descriptor-ordering
  changes. Neither supplies anything referenced by this patch.
  [Maintainer reply](https://lore.kernel.org/dmaengine/178904943964.1183
  20.2401943102810826405.b4-ty@kernel.org/)
- **4.5 Record:** A stable-archive query for `mv_xor` and `io_win`
  returned no matches. A broader descriptor search returned other
  cleanup and ordering patches. I found no stable-specific objection or
  nomination for this change in those searches.

### Phase 5 — Call paths and semantics

- **5.1 Record:** `mv_xor_prep_dma_xor()` is the sole modified function.
- **5.2 Record:** It is the registered XOR preparation callback. The
  memcpy wrapper, the dummy-transfer interrupt-preparation wrapper, and
  the driver’s XOR self-test also call it. The memcpy self-test reaches
  it through the wrapper. The hardware IRQ handler schedules a cleanup
  tasklet. [Wrappers](/home/sasha/linux-cve/drivers/dma/mv_xor.c:599) ·
  [Callback registration](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:1098) · [IRQ handler](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:730)
- **5.3 Record:** `mv_xor_add_io_win()` accepts a cached mapping and
  treats an address without an MBus I/O-window match as SDRAM. For a
  recognized I/O region that needs a new mapping, it returns `-ENOMEM`
  when the selected index is beyond the eight hardware windows.
  `mv_chan_alloc_slot()`, `mv_desc_init()`, and `mv_desc_set_src_addr()`
  establish the ownership and partial-initialization state at that
  return. [Window lookup](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:483) · [Window count](/home/sasha/linux-
  cve/drivers/dma/mv_xor.h:75)
- **5.4 Record:** One real consumer path is MD RAID5 parity work →
  `async_xor_offs()` → `do_async_xor()` → the selected device’s XOR
  callback. `do_async_xor()` retries when preparation returns `NULL`, so
  exhaustion can prevent later XOR work from progressing. This
  establishes an impact on kernel I/O clients. I did not verify an
  unprivileged userspace path that can force the special I/O-window
  condition. [RAID5 parity](/home/sasha/linux-
  cve/drivers/md/raid5.c:1898) · [DMA selection](/home/sasha/linux-
  cve/crypto/async_tx/async_xor.c:169) · [Retry loop](/home/sasha/linux-
  cve/crypto/async_tx/async_xor.c:65)
- **5.5 Record:** The nearest comparable operations already move
  finished descriptors to `free_slots` under channel serialization. The
  destination-window failure needs no rollback because it precedes
  allocation. The memcpy wrapper shares the fixed source path.
  [Completion cleanup](/home/sasha/linux-cve/drivers/dma/mv_xor.c:234)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned **v7.3.6**,
  at `1a0388846138`. The Makefile agrees. The local driver still has the
  bare error return at line 587. [Makefile](/home/sasha/linux-
  cve/Makefile:2) · [Local error return](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:585)
- **6.2 Record:** `git apply --check --verbose` passed against the
  checkout. The exact diff also applied to a temporary copy of its
  driver source. The patched driver compiled as a kernel object with the
  non-stub MBus lookup enabled. **No backport adjustment is required.**
- **6.3 Record:** Path-limited history searches found no equivalent
  rollback. Inspection of allocation, submission, normal cleanup, and
  teardown confirms the leak remains. The checked-out driver’s blob
  matched `HEAD` after verification.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, platform-specific Marvell XOR hardware
  under DMAengine. `CONFIG_MV_XOR` selects the driver. Its table covers
  Orion, Armada 380, and Armada 3700, but the 3700 returns success
  immediately from the window helper and cannot reach this error.
  [Kconfig](/home/sasha/linux-cve/drivers/dma/Kconfig:461) · [Device
  matches](/home/sasha/linux-cve/drivers/dma/mv_xor.c:1300) · [3700
  bypass](/home/sasha/linux-cve/drivers/dma/mv_xor.c:493)
- **7.2 Record:** The latest 20 local `drivers/dma/` commits show active
  subsystem maintenance. The narrower file history and blame show that
  this particular source-error branch dates to 2016.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are those running the `mv_xor` driver
  on hardware using programmable MBus windows. Once slots are stranded,
  other DMA clients sharing that channel have fewer descriptors
  available.
- **8.2 Record:** The destination check must succeed, a slot must be
  allocated, and a source must then require an I/O window the controller
  cannot provide. Existing mappings and ordinary SDRAM take successful
  paths through the helper. Trigger frequency and direct unprivileged
  control remain unverified.
- **8.3 Record:** **HIGH if the channel pool is exhausted.** The pool
  holds at most 3,072 slots. Each qualifying failure removes one from
  circulation for the channel-resource lifetime. Even a subsequent valid
  transfer can then fail allocation, and an async XOR caller can keep
  retrying. The verified failure is loss of DMA capacity and potentially
  forward progress. I found no field evidence of a system-wide hang or
  data corruption. [Pool size](/home/sasha/linux-
  cve/drivers/dma/mv_xor.h:14) · [Pool allocator](/home/sasha/linux-
  cve/drivers/dma/mv_xor.c:434) · [Async XOR retry](/home/sasha/linux-
  cve/crypto/async_tx/async_xor.c:72)
- **8.4 Record:** **High benefit on affected channels, low regression
  risk.** The patch preserves a scarce resource after every qualifying
  failure. It adds one locked list move to the error path and preserves
  the caller’s failure result. It does not make an unmappable request
  succeed.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** The decisive evidence is the live buggy branch,
  bounded pool, lack of normal reclamation, clean application, and
  successful slot-reuse test. The limiting factors are the hardware-
  specific trigger, unknown field frequency, and absence of a physical
  Marvell hardware run.
- **9.2 Record:** Applying the six requested criteria to this checkout
  gives the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Ownership reversal verified in
code. The patched object compiled, and a focused test passed for both
source-error positions and subsequent reuse. |
| Fixes a real bug | PASS | A failed preparation leaves its allocated
node outside the lists serviced by normal cleanup. |
| Important issue | PASS | Cumulative slot loss can exhaust the channel
and prevent valid DMA work from progressing. |
| Small and contained | PASS | One error hunk in one function, +6/−1. |
| No new feature or API | PASS | Internal list rollback using existing
primitives. |
| Applies to the local tree | PASS | The upstream diff passed `git apply
--check` and applied cleanly to a copy of the local source. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  resource-leak fix.
- **9.4 Record:** The verified loss of usable descriptors and the
  narrow, tested rollback favor inclusion in v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master`. `git show` verified
the author, committer, body, and trailers. The local `master` search had
no match. |
| 2 | `git show --numstat --patch` verified the hunk and counts. Read
descriptor initialization, allocation, submission, completion, and
channel-resource teardown to check ownership and reuse. |
| 3 | Ran line-limited `git blame`, inspected `77ff7a706f01`, checked
ancestry against `HEAD` and release tags, and searched path-limited
file, function, and author histories. Compared the candidate parent with
local `HEAD` and checked subsequent upstream changes to the file. |
| 4 | Ran `b4 dig -c`, then its separate `-a`, `-w`, and `-m` modes, and
read all four archived messages. The web fetcher could not open lore
directly. `b4` and `lei` retrieved the thread and archive search
results. An initial combined `b4` invocation and an unsupported `lei`
limit option were corrected. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
for the driver callbacks, self-tests, IRQ handler, MBus implementation,
DMAengine clients, and RAID5 call chain. |
| 6 | Verified the version with Git and the Makefile, compared file
hashes, checked ancestry, dry-ran the patch, and applied it to a
temporary source copy. Kbuild produced an x86-64 compile-test object.
`nm` confirmed that it retained the real MBus lookup reference. |
| 7 | Read `MAINTAINERS`, the driver Kconfig and Makefile, platform
configuration, device matches, and the last 20 path-limited subsystem
commits. |
| 8 | Checked the pool limit, hardware window limit, allocation failure,
and client retry behavior. A host-side test used the patched preparation
and allocator function bodies with mocked window and lock operations.
Destination failure, first-source failure, later-source failure, and
successful reuse of the same slot all passed. An initial duplicate
assertion macro in the harness was removed before the successful run. |
| 9 | Compared the findings with the checked-out stable rules.
**Unverified:** physical-hardware behavior, field incidence, affected-
user count, and direct unprivileged triggering. The verdict relies on
the verified ownership defect. |

**YES**

 drivers/dma/mv_xor.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/mv_xor.c b/drivers/dma/mv_xor.c
index 24f22db5dfa11..c4e0dce3ca64e 100644
--- a/drivers/dma/mv_xor.c
+++ b/drivers/dma/mv_xor.c
@@ -583,8 +583,13 @@ mv_xor_prep_dma_xor(struct dma_chan *chan, dma_addr_t dest, dma_addr_t *src,
 		while (src_cnt--) {
 			/* Check if a new window needs to get added for 'src' */
 			ret = mv_xor_add_io_win(mv_chan, src[src_cnt]);
-			if (ret)
+			if (ret) {
+				spin_lock_bh(&mv_chan->lock);
+				list_move_tail(&sw_desc->node,
+					       &mv_chan->free_slots);
+				spin_unlock_bh(&mv_chan->lock);
 				return NULL;
+			}
 			mv_desc_set_src_addr(sw_desc, src_cnt, src[src_cnt]);
 		}
 	}
-- 
2.53.0

