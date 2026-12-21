Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875008;
	b=sDstv38IJB24FWLEZrBRO1zIZfwkaQqbdZpi2mP5pGadyO/UYMEaT/TlEusOis1M4WM+
	 wxleqdXOhUIA7LYjh7fuYQpXPRl71MkWMAAjlUJa4+ufEMSBZ9NXDUFRsMCmA2mGpeeSU
	 B+xRxJx/sDmlIhB3dv6ZLAq9nVTHhl4l4WgFdDmXV62ssuW7XX96KKsOEli86w9HYA1S9
	 0RLah/yhqR9OzMozrbKK1qvRdmWquitB2T8qfaGq+tpeBgfcGwKRBIgcOkJKh+C7E7hHb
	 VFT5I1QvCtARJR3r/C4CkpmODwynxydSMltbvNO/9hZ5/sfFdLL8x12oSw1CJRsWCiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=rdrTgvtquCC9gqYMm7nQGn6paa3BibKwK/DnMjH0XXI=;
	b=TLavvUEMBZ2v8h0DkuLHf87iAgU6XcMHAojAj5YNaRrH3UKtTI+l0mcXAnjxxonUqvia
	 J0wtXdwn/UkJeCzMk4SEt2/XAdcqZT5RDeH+51XDucXffyG4p2R/Ys73J4kGn6bUkCaIv
	 ygZR7HUPlOyBWDiEAeovu6IegpjEMFr+7n6zZ5HTIL5us1mKXHpTl5ADPwZoC+VdSstrY
	 k+odnjISJZ4wICI/JvcKUE4cmJSj/7SDkajt27j7KZbwtlVzRAJ++rxL4ztpyDB89dyCL
	 aI/iH8AeLaHqwWzOalqQCEaDoZy1UgOjBRwPZO/8CzIj0nkbP8yYRa3drJM77h+ZXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrODjuSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2059E6086CE1;
	Mon, 21 Dec 2026 17:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrODjuSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29371F000E7;
	Mon, 21 Dec 2026 17:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875007;
	bh=rdrTgvtquCC9gqYMm7nQGn6paa3BibKwK/DnMjH0XXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CrODjuSr8hx7B+/vb+vD+okJhY7g5Np6lH1XpDzmOsc/IQIzs2nwmGxivwoZ4TvgN
	 sR4B1sAug8XB94Nw2fjYdr/KMCBJWiHAF8LG0//mGKagDFUPUc/5ZE1bkBOXfJMZyT
	 BMWgDNbYy0/V3lwjxPKU+nLMpxrF6K1ap4dGWfGUXvdZ/QVZdGDQRjQ8SFudzCA7Qp
	 YQK8dLaER1QTMYkbn19JMuzFpyl/SwescTGGsxE7qNNp/P1fn13s/D6gmA/4nRrelj
	 u1YySiFAnELAjDNA3Uv2r03ZW4hpsXF1Z58cc7uYP4IjmNPdvbBoPbQsBLeJND1G+w
	 uFkczXjjP+pkA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Samuel Crossley <samuelcrossley@gmail.com>,
	Alex Williamson <alex@shazbot.org>,
	Sasha Levin <sashal@kernel.org>,
	alex.williamson@redhat.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] vfio/type1: avoid walking reserved-only mappings while unpinning
Date: Mon, 21 Dec 2026 12:05:04 -0500
Message-ID: <20261221171316.1184659-989-sashal@kernel.org>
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

From: Samuel Crossley <samuelcrossley@gmail.com>

[ Upstream commit bc78c90728cd74d1c7335fef786fa51968bdebad ]

Tearing down a large device-passthrough DMA mapping can process tens of
millions of reserved pfns in a single VFIO_IOMMU_UNMAP_DMA.  A 128 GiB
reserved mapping holds about 33.6 million 4KiB pfns, and
vfio_unpin_pages_remote() walks every one of them whenever dma->has_rsvd
is set, because reserved and non-reserved pfns might be mixed.  For a
mapping that contains only reserved pfns every put_pfn() is a no-op, but
each one still pays for the pfn_valid()/PageReserved() classification.

Seen on GPU-passthrough hosts running 6.13 with the v6.18 type1 series
backported, where a single VFIO_IOMMU_UNMAP_DMA held a CPU past the
soft-lockup watchdog (host identification, register dump and module list
trimmed):

 watchdog: BUG: soft lockup - CPU#261 stuck for 22s! [qemu-system-x86:134503]
 RIP: 0010:vfio_unpin_pages_remote+0x139/0x2a0 [vfio_iommu_type1]
 Code: 90 4c 89 e1 48 c1 e9 34 75 74 4c 89 e1 48 c1 e9 22 75 6b 48 8b 0d f7 6f c2 e3 48 85 c9 74 5f 4c 89 e2 48 c1 ea 16 48 8b 0c d1 <48> 85 c9 74 4f 41 8b 55 30 4c 89 e6 48 c1 ee 0f 83 e6 7f c1 e6 05
 Call Trace:
  <IRQ>
  ? watchdog_timer_fn+0x3d6/0x440
  ? running_clock+0x10/0x10
  ? hrtimer_interrupt+0x185/0x580
  ? __sysvec_apic_timer_interrupt+0x44/0xe0
  ? sysvec_apic_timer_interrupt+0x6b/0x80
  </IRQ>
  <TASK>
  ? asm_sysvec_apic_timer_interrupt+0x16/0x20
  ? vfio_unpin_pages_remote+0x139/0x2a0 [vfio_iommu_type1]
  vfio_sync_unpin+0x96/0xf0 [vfio_iommu_type1]
  vfio_unmap_unpin+0x324/0x3d0 [vfio_iommu_type1]
  vfio_remove_dma+0x25/0xa0 [vfio_iommu_type1]
  vfio_iommu_type1_ioctl+0xcd5/0x1760 [vfio_iommu_type1]
  ? amd_pmu_v2_enable_all+0xa/0x30
  ? perf_pmu_sched_task+0xbf/0xf0
  x64_sys_call+0x282/0x1ac0
  ? syscall_trace_enter+0x1e5/0x1f0
  do_syscall_64+0x68/0x130
  entry_SYSCALL_64_after_hwframe+0x4b/0x53

RIP is the mem_section root test in pfn_valid(), inlined into put_pfn()
through is_invalid_reserved_pfn(), so the stall is in the dma->has_rsvd
per-page loop.  mem_section[] has no root for that pfn, so pfn_valid()
returns false and put_pfn() does nothing - for every pfn in the mapping.

Track whether the mapping also contains non-reserved pfns and skip the
walk entirely for reserved-only mappings.  Mixed mappings keep the
existing per-pfn walk, and ordinary mappings keep the existing batched
unpin path.

Tested on an affected host: reserved-only mappings up to 128 GiB take the
new path and complete in microseconds.  The ordinary-page path was
exercised unchanged.

Suggested-by: Alex Williamson <alex@shazbot.org>
Link: https://lore.kernel.org/all/20260803154707.71cc0d6b@shazbot.org/
Signed-off-by: Samuel Crossley <samuelcrossley@gmail.com>
Link: https://lore.kernel.org/r/20260919-vfio-v2-1-68e7ed355972@gmail.com
Signed-off-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bc78c90728cd` to the checked-out Linux v7.3.6 tree.** A GPU-
passthrough host reported a 22-second CPU soft lockup while VFIO checked
millions of reserved page frame numbers (PFNs) that required no
unpinning. The local tree has the exact affected code. The patch removes
that walk, preserves the number of pages reported as unlocked, and
applies cleanly. [Local unpin path](/home/sasha/linux-
cve/drivers/vfio/vfio_iommu_type1.c:817) · [Report and affected-host tes
t](https://lore.kernel.org/r/20260919-vfio-v2-1-68e7ed355972@gmail.com)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `vfio/type1`, action `avoid`. Skip the per-PFN walk when
tearing down a DMA mapping containing only reserved PFNs. |
| 1.2 Trailers | `Suggested-by: Alex Williamson <alex@shazbot.org>`.
`Signed-off-by: Samuel Crossley <samuelcrossley@gmail.com>` and `Signed-
off-by: Alex Williamson <alex@shazbot.org>`. Both `Link:` trailers are
listed here. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailers. [Maintainer suggesti
on](https://lore.kernel.org/all/20260803154707.71cc0d6b@shazbot.org/) ·
[v2 submission](https://lore.kernel.org/r/20260919-vfio-v2-1-
68e7ed355972@gmail.com) |
| 1.3 Body | The author reports a QEMU unmap on a GPU-passthrough host
running 6.13 with the v6.18 type1 changes backported. The watchdog
recorded a CPU stuck for 22 seconds in `vfio_unpin_pages_remote()`. A
128 GiB mapping has 33,554,432 PFNs at 4 KiB each. The author traced the
stall to repeated `pfn_valid()` checks and reports microsecond
completion on the reserved-only path after the fix. [Report and test](ht
tps://lore.kernel.org/r/20260919-vfio-v2-1-68e7ed355972@gmail.com) |
| 1.4 Hidden fix | The subject describes a performance change. The
watchdog trace establishes its stability impact, and the original
submission also reports a host panic. [Original report](https://lore.ker
nel.org/all/20260723-vfio-v1-1-3b59579916c6@gmail.com/) |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/vfio/vfio_iommu_type1.c`, with 8
insertions and 4 deletions. Three hunks touch the private `struct
vfio_dma`, `vfio_pin_pages_remote()`, and `vfio_unpin_pages_remote()`. |
| 2.2 Hunk behavior | **Structure:** adds `has_non_rsvd` alongside
`has_rsvd`; `kzalloc_obj()` initializes both to false. **Pin:** records
`!rsvd` with `\|=` at the same point that records `rsvd`, so later runs
retain evidence of either class. **Unpin:** reserved-only mappings skip
the loop, mixed mappings call `put_pfn()` per PFN, and ordinary-only
mappings use the existing batched helper. [DMA
allocation](/home/sasha/linux-cve/drivers/vfio/vfio_iommu_type1.c:1755)
· [Pin classification](/home/sasha/linux-
cve/drivers/vfio/vfio_iommu_type1.c:675) |
| 2.3 Mechanism | `put_pfn()` returns zero for an invalid or reserved
PFN without releasing a page. For a reserved-only mapping, skipping
every call therefore produces the same `unlocked == 0` as the full walk.
The `vpfn_pages()` calculation and conditional `vfio_lock_acct(dma,
locked - unlocked, true)` still run. [PFN release](/home/sasha/linux-
cve/drivers/vfio/vfio_iommu_type1.c:472) ·
[Accounting](/home/sasha/linux-cve/drivers/vfio/vfio_iommu_type1.c:821)
|
| 2.4 Quality | Low regression risk. The decision uses the pin path’s
existing classification. Once an ordinary run has been recorded, a later
reserved run cannot cause VFIO to skip releasing ordinary pages. The
patch adds no lock, allocation, or userspace interface. An isolated
comparison also verified mixed runs in both orders and both accounting
modes. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `089722e8939e` introduced `has_rsvd`. `d14de5b92578`
introduced the current branch that batches ordinary pages and walks
reserved-containing mappings. The latter first appeared in v6.18-rc1.
Its parent already walked every PFN, and the original type1
implementation, `73fa0d10d077` in v3.6, already called `put_pfn()` per
mapped PFN. The v6.18 change dates the current branch, not the origin of
per-page work. |
| 3.2 Introducing tag | No `Fixes:` target to follow. Blame, parent
diffs, and ancestry checks establish the relevant history directly. |
| 3.3 File history | `f6c84a52cc41` optimized pinning, `d10872050ffe`
batched external-PFN lookup, and `d14de5b92578` batched ordinary
unpinning. Later address-limit and unmap changes are present in the
checkout. The candidate is a standalone patch. |
| 3.4 Author | The path-limited author search on `origin/master` found
this commit as Samuel Crossley’s only result under `drivers/vfio`. Alex
Williamson, who suggested and signed off on the fix, is the listed VFIO
maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:28654) |
| 3.5 Prerequisites | Ancestry checks confirmed that the classification,
pin batching, and unpin batching commits are in `HEAD`. No prerequisite
backport or adaptation is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched v2 by patch ID. It found two
revisions. V1 proposed periodic rescheduling. Williamson questioned the
chunk size and the evidence for changing ordinary unpins, then proposed
recording whether ordinary PFNs were present. V2 implemented that
suggestion and supplied the watchdog trace and host test. Williamson
accepted v2 for VFIO next. Neither retrieved thread contains a stable
nomination or a v2 objection. [V1 review](https://lore.kernel.org/all/20
260803154707.71cc0d6b@shazbot.org/) · [V2
reply](https://lore.kernel.org/all/20260925144932.485c2dec@shazbot.org/)
|
| 4.2 Recipients | `b4 dig -w` identified Crossley, Williamson,
`kvm@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. Williamson’s
review is documented in his replies. |
| 4.3 Bug report | Crossley supplied the host report and tested
reserved-only mappings up to 128 GiB. He also exercised the ordinary-
page path. The number of affected users and a mixed-mapping hardware
test are unverified. [V2 submission](https://lore.kernel.org/r/20260919-
vfio-v2-1-68e7ed355972@gmail.com) |
| 4.4 Series | V1 and v2 are revisions of one patch. V1 is unnecessary
for the backport. |
| 4.5 Stable history | Searches scoped to the stable list found no match
for the patch subject or the underlying VFIO soft lockup. A control
query returned the v7.3.6 stable announcement. The verdict rests on the
code and host report. |

### Phase 5 — Code paths

| Step | Record: |
|---|---|
| 5.1 Functions | `vfio_pin_pages_remote()` records the PFN class.
`vfio_unpin_pages_remote()` consumes it. |
| 5.2 Callers | Pinning has two direct callers, `vfio_pin_map_dma()` and
`vfio_iommu_replay()`. Unpinning has five call sites in four functions:
`vfio_sync_unpin()`, `unmap_unpin_slow()`, map-error cleanup in
`vfio_pin_map_dma()`, and two rollback sites in `vfio_iommu_replay()`.
[Map path](/home/sasha/linux-cve/drivers/vfio/vfio_iommu_type1.c:1580) ·
[Replay](/home/sasha/linux-cve/drivers/vfio/vfio_iommu_type1.c:1803) |
| 5.3 Callees | The pin path obtains PFNs through `vaddr_get_pfns()` and
classifies runs with `is_invalid_reserved_pfn()`. Unpinning uses
`put_pfn()` or `put_valid_unreserved_pfns()` and accounts for external
pins through `vpfn_pages()`. [Pin and unpin helpers](/home/sasha/linux-
cve/drivers/vfio/vfio_iommu_type1.c:584) |
| 5.4 Reachability | The container ioctl dispatches
`VFIO_IOMMU_UNMAP_DMA` to the type1 handler, then `vfio_dma_do_unmap()`
→ `vfio_remove_dma()` → `vfio_unmap_unpin()` → `vfio_sync_unpin()` →
`vfio_unpin_pages_remote()` on the reported path. This runs in the
calling process’s context. The reschedule point in `vfio_sync_unpin()`
comes after processing its region list. [Ioctl
dispatch](/home/sasha/linux-cve/drivers/vfio/vfio_iommu_type1.c:3081) ·
[Synchronized unpin](/home/sasha/linux-
cve/drivers/vfio/vfio_iommu_type1.c:1058) |
| 5.5 Similar patterns | Pinning already calls `cond_resched()` when
refilling a batch. External single-page pinning separately checks
reserved status. The enclosing unmap path also scans for contiguous
IOMMU translations, so removing the PFN-release walk does not establish
a constant-time bound for the entire ioctl. [Pin-side
rescheduling](/home/sasha/linux-cve/drivers/vfio/vfio_iommu_type1.c:701)
· [Unmap scan](/home/sasha/linux-
cve/drivers/vfio/vfio_iommu_type1.c:1190) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile confirms 7.3.6. The local `has_rsvd` branch
calls `put_pfn()` for each PFN. [Version](/home/sasha/linux-
cve/Makefile:2) · [Affected loop](/home/sasha/linux-
cve/drivers/vfio/vfio_iommu_type1.c:823) |
| 6.2 Backport difficulty | Clean apply. The candidate’s parent, local
`HEAD`, and working file have the identical blob
`c8151ba54de33a848803adf2c2fc53a721ef7048`. `git apply --check --index`
passed. |
| 6.3 Equivalent fixes | The local file has no `has_non_rsvd` tracking
or equivalent reserved-only bypass. The earlier batching and pin-side
rescheduling changes leave the reported loop reachable. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is the VFIO type1 IOMMU backend
used for device assignment. Its build is controlled by
`CONFIG_VFIO_IOMMU_TYPE1`. [Kconfig](/home/sasha/linux-
cve/drivers/vfio/Kconfig:39) · [Makefile](/home/sasha/linux-
cve/drivers/vfio/Makefile:12) |
| 7.2 Activity | The last 20 local `drivers/vfio` commits include fixes
to reset, migration, device mappings, and eventfd teardown. The file-
specific history and identical source blob establish compatibility more
directly than subsystem activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of VFIO type1 device passthrough with large
reserved-only DMA mappings. The documented workload is GPU passthrough.
|
| 8.2 Trigger | Teardown of one sufficiently large mapping can trigger
the stall. The report identifies a single unmap ioctl. VFIO supports
unprivileged operation when the administrator grants access to the
relevant group. Frequency across deployments is unknown. [VFIO access
model](/home/sasha/linux-cve/Documentation/driver-api/vfio.rst:159) |
| 8.3 Severity | **CRITICAL for an affected host.** V2 documents a
22-second CPU soft lockup, and v1 reports a host panic. Linux supports
panicking on a soft lockup through `kernel.softlockup_panic`. [Original
report](https://lore.kernel.org/all/20260723-vfio-v1-1-
3b59579916c6@gmail.com/) · [Watchdog setting](/home/sasha/linux-
cve/Documentation/admin-guide/sysctl/kernel.rst:1460) |
| 8.4 Trade-off | **High benefit, low backport risk.** The fix removes
millions of redundant classifications in the reported case. Mixed
mappings still require per-PFN checks. The pin flags, release counts,
and accounting behavior support the narrower change. |

### Phase 9 — Stable decision

**9.1 Record:** The watchdog trace, affected-host test, matching local
code, preserved accounting, and clean application support inclusion. The
limits are specific: mixed mappings retain the walk, and there is no
independent end-to-end timing or hardware test on this checkout.

**9.2 Record:** The requested stable criteria evaluate as follows.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reserved PFNs release zero
pages. The author tested the affected and ordinary paths. Isolated
comparison covered mixed mappings. |
| Real user-visible bug | PASS | QEMU teardown produced a watchdog trace
in the affected function. |
| Important issue | PASS | A CPU stalled for 22 seconds, with a host
panic reported in v1. |
| Small and contained | PASS | One driver file, 8 insertions, 4
deletions. |
| No new feature or API | PASS | One private mapping flag and an
internal branch. |
| Applies to this tree | PASS | Exact source-blob match and successful
indexed apply check. |

**9.3 Record:** No exception category is needed. The patch qualifies as
a runtime lockup fix.

**9.4 Record:** Backport the upstream patch as written to v7.3.6.

### Verification

- **Phase 1.** Located the candidate with a file-scoped subject search
  on `origin/master` after the local `master` search returned no match.
  Read the commit and parsed its complete trailer block with `git
  interpret-trailers --parse`.
- **Phase 2.** Checked `git show --numstat`, all three hunks, DMA
  allocation, classification, release, and accounting. `git diff
  --check` passed. Compiled the old and new unpin function bodies with
  their actual flag updates and stubbed helpers. Each passed 512 cases
  covering all 256 eight-PFN class patterns with accounting enabled and
  disabled. The new code skipped per-page calls only for the reserved-
  only case that previously walked.
- **Phase 3.** Ran line-range blame, inspected introducing commits and
  parent diffs, and checked release and `HEAD` ancestry with `git merge-
  base --is-ancestor`. File-, function-, subsystem-, and author-scoped
  history searches supplied the prerequisite and contributor findings.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`; retrieved v1
  separately and read both submissions and both maintainer replies.
  Direct web fetches failed, but the mailbox downloads succeeded. A
  single-message output-path error and an uninitialized `b4` library
  query were corrected on retry. Stable-scoped queries returned the
  archive’s no-match response; positive control queries found the
  release announcement and the KVM review thread.
- **Phase 5.** Semcode was unavailable. `git grep` and direct source
  reads verified both pin callers, all five unpin call sites, ioctl
  dispatch, rollback, rescheduling, and the separate IOMMU scan.
- **Phase 6.** Checked `git describe HEAD`, the Makefile, Git and
  working-file blob hashes, local history, and `git apply --check
  --index`. The tracked driver file remained clean.
- **Phase 7.** Read VFIO’s `MAINTAINERS`, Kconfig, and Makefile entries
  and examined the last 20 local subsystem commits.
- **Phase 8.** Cross-checked the author’s watchdog and test reports
  against the local call chain, VFIO group-access documentation, and
  watchdog panic documentation.
- **Phase 9.** Checked the local stable rules against the preceding
  results. **Unverified locally:** full-kernel build, hardware timing,
  and mixed-mapping hardware behavior. The isolated test verifies branch
  selection and accounting with supplied classifications; the hardware
  measurements come from the author.

**YES**

 drivers/vfio/vfio_iommu_type1.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index c8151ba54de33..f7addfbe1aab4 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -94,6 +94,7 @@ struct vfio_dma {
 	bool			lock_cap;	/* capable(CAP_IPC_LOCK) */
 	bool			vaddr_invalid;
 	bool			has_rsvd;	/* has 1 or more rsvd pfns */
+	bool			has_non_rsvd;	/* has 1 or more !rsvd pfns */
 	struct task_struct	*task;
 	struct rb_root		pfn_list;	/* Ex-user pinned pfn list */
 	unsigned long		*bitmap;
@@ -791,6 +792,7 @@ static long vfio_pin_pages_remote(struct vfio_dma *dma, unsigned long vaddr,
 
 out:
 	dma->has_rsvd |= rsvd;
+	dma->has_non_rsvd |= !rsvd;
 	ret = vfio_lock_acct(dma, lock_acct, false);
 
 unpin_out:
@@ -821,11 +823,13 @@ static long vfio_unpin_pages_remote(struct vfio_dma *dma, dma_addr_t iova,
 	long unlocked = 0, locked = vpfn_pages(dma, iova, npage);
 
 	if (dma->has_rsvd) {
-		unsigned long i;
+		if (dma->has_non_rsvd) {
+			unsigned long i;
 
-		for (i = 0; i < npage; i++)
-			if (put_pfn(pfn++, dma->prot))
-				unlocked++;
+			for (i = 0; i < npage; i++)
+				if (put_pfn(pfn++, dma->prot))
+					unlocked++;
+		}
 	} else {
 		put_valid_unreserved_pfns(pfn, npage, dma->prot);
 		unlocked = npage;
-- 
2.53.0

