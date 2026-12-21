Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873323;
	b=Ci8JgsbRHrwWNvPb0ocDDGDsq43zVgoAd7olRzT3ZcVL+EDMZ7spxBSiL0TYbJCHZvcE
	 Kcl6bxfBCg9oWDUEiACf5hLaaOQbTTQyAYK9A/lGlEQQflGuXTrdr2X3cFmfvCQTwA4hO
	 xxCwmqZZlRnueX9NRHie9xTbyZqLzoN5oWT6DQXbcxr3MXLaJdUmW2qEcB4hYEKx6oBwZ
	 uCTp9/4BVEY+nTMDPdZn/2NvjUscYw2beq9cLKWsCs6z/x+oEAzYQ/3yT/X9wClvOwcxN
	 /MtMy+Ot2mfQGskGPqzmMmPSbMk/EbI0BQzJ+RF0w/f8RfKPwogdFclnQ3UVscV3l+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fQdEHABDbHJdDCF/HVsfX5CpAlga4TEwTPrOL6Ycqw4=;
	b=G60CTguLIT84yLPrh3L/u4b3wI0KJBZkSxCOr6ZubkE2gJ7qrGcli5qhdo8PzL8eHDOT
	 x4O5HY4F290xHq0J07K3udGCgrmgEqr44M7SfMqwKeRg9NNDG89YiPspp+pW5WRgUOiGQ
	 iJ9cFwJAvKlYgMCWIGgIoQnS9iS/JaB0wvF+Hde8uV0155OCkH5AjhobyBiMJSk0rfXfl
	 SribI2AmDpDn1Qs+txjbQHyDuumAwaeE5UEO6s3+/PHMdBu3342zpJBi6QlB9ZG3eKEkz
	 4fUHs860Wk5jKNmxHgeCc14jeLSwWRwxlAazqrF/fSHa6EB0Yez02ogfmgOz1wYfkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LondYgoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570F2606EB20;
	Mon, 21 Dec 2026 17:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LondYgoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45CB1F000E7;
	Mon, 21 Dec 2026 17:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873322;
	bh=fQdEHABDbHJdDCF/HVsfX5CpAlga4TEwTPrOL6Ycqw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LondYgozIU+6O8dDFYPs/3Za/EVuV6moijpgUpcFB4fl/5bFXBBEgE9k2Xp6ksXjq
	 /FoQpEO+Nny3oOhuIpvek7kWJvWK5PHGD0EtambQ5ggc6JnNOWymplG4fDt23fFOUX
	 iODQJibHtM78unaZH/VyTilAMD993mL7rBlochaxPZiKPTkAaDELGmPd5RFgEGPlUp
	 qmnkhJGJpkb8anrM/Xrvb8xbp2r/YyKehEE4iz1XAUSFL6zdMhgYiZDNMWiwiALyQL
	 mPzHbxJkAi+ZbL3OWGnSW7gLJZV+yQjAcwhGEkLYeFcAT1UxuU85HYKVnmDlk+k5UI
	 DHWYISlquJJ/w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chao Shi <coshi036@gmail.com>,
	Weidong Zhu <weizhu@fiu.edu>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	rpeterso@redhat.com,
	agruenba@redhat.com,
	cluster-devel@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] gfs2: check for a metadata write error with buffer_write_io_error()
Date: Mon, 21 Dec 2026 11:49:43 -0500
Message-ID: <20261221171316.1184659-68-sashal@kernel.org>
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

From: Chao Shi <coshi036@gmail.com>

[ Upstream commit 9ba9d0441569749391bea9938c91870cd1e68601 ]

gfs2_ail1_start_one() and gfs2_ail1_empty_one() decide whether a buffer on
the ail reached the disk by looking at BH_Uptodate once it is no longer
busy.  That relies on the write completion handler clearing BH_Uptodate on
error, which this series removes: a buffer whose write failed still holds
the data the filesystem asked to be written, so declaring it not up to date
is wrong and makes callers re-read it.  Test BH_Write_EIO instead.  In
gfs2_ail1_start_one() the test is the positive one, so the sense has to be
inverted rather than the flag simply swapped.

This is not a pure conversion for gfs2, because gfs2 already has a private
write completion handler that behaves the way this series is heading:
gfs2_end_log_write_bh() calls mark_buffer_write_io_error() and leaves
BH_Uptodate alone.  Buffers completed through it are therefore invisible to
both tests today, and start being caught once they look at BH_Write_EIO.
That is a real behaviour change, and it is the one gfs2 wanted: a failed
log write now withdraws the filesystem instead of passing silently.

gfs2_pin() is a different case and gets a different treatment.  Its
!buffer_uptodate() test is not only a proxy for a failed write - a buffer
with no valid contents at all is equally a reason to withdraw before
pinning it into a transaction - so the write error test is added to it
rather than replacing it.

Left alone deliberately: the BUG_ON(!buffer_uptodate(bh)) in gfs2_unpin()
and the two WARN_ON()s in fs/gfs2/rgrp.c.  After this series they simply
stop firing for write errors, which is correct; turning them into
BUG_ON(buffer_write_io_error(bh)) would newly panic on an I/O error.

Acked-by: Weidong Zhu <weizhu@fiu.edu>
Signed-off-by: Chao Shi <coshi036@gmail.com>
Link: https://patch.msgid.link/a09b6d08d31d24f69b833e4d855ed88875e87780.1785951556.git.coshi036@gmail.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9ba9d0441569` to the checked-out Linux `v7.3.6` tree.** The
strongest reason is an in-place metadata write failure. A subsequent
successful read of the same buffer restores `BH_Uptodate` while leaving
`BH_Write_EIO` set. The current GFS2 code can then treat the failed
write as complete or pin the buffer into another transaction. The patch
detects the outstanding write error in both places. [Metadata read
path](/home/sasha/linux-cve/fs/gfs2/meta_io.c:259) · [Buffer completion
handlers](/home/sasha/linux-cve/fs/buffer.c:166) · [AIL
processing](/home/sasha/linux-cve/fs/gfs2/log.c:109) · [Transaction
pinning](/home/sasha/linux-cve/fs/gfs2/lops.c:42)

The commit message overstates the benefit for **journal writes**. On
this tree, `gfs2_end_log_write()` records a failed journal bio and calls
`gfs2_withdraw()` **before** invoking `gfs2_end_log_write_bh()`. The
recommendation rests on the separate in-place writeback path. [Journal
completion](/home/sasha/linux-cve/fs/gfs2/lops.c:200) · [In-place
metadata writeback](/home/sasha/linux-cve/fs/gfs2/meta_io.c:34)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `gfs2`, action **check**. Use the buffer’s
write-error flag when deciding whether metadata reached disk. |
| 1.2 Tags | `Acked-by: Weidong Zhu <weizhu@fiu.edu>` · `Signed-off-by:
Chao Shi <coshi036@gmail.com>` · `Reviewed-by: Jan Kara <jack@suse.cz>`
· `Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>`.
The `Link` trailer points to the submission below. No `Fixes`,
`Reported-by`, `Tested-by`, or stable `Cc` trailer. [Submission](https:/
/patch.msgid.link/a09b6d08d31d24f69b833e4d855ed88875e87780.1785951556.gi
t.coshi036@gmail.com) |
| 1.3 Body | The author explains why an in-memory buffer can contain
valid data after its write fails, identifies the private journal
completion handler, and preserves the separate content-validity check at
pin time. The message gives no affected release, GFS2 crash trace, or
reproducer. Its claim about silent journal failure is contradicted by
the local completion order. |
| 1.4 Hidden fix | The correctness change is explicit. The additional
stable-relevant case is that a successful metadata reread can also
separate the two flags on this checkout, before the wider buffer-layer
conversion. |

## Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | `fs/gfs2/log.c` +2/−2 and `fs/gfs2/lops.c` +1/−1.
Three predicates change in three existing functions. |
| 2.2 Hunks | `gfs2_ail1_start_one()` advances an idle buffer to AIL2
when its write-error bit is clear. `gfs2_ail1_empty_one()` records the
first `-EIO` when that bit is set, before the existing revoke or list-
move logic. `gfs2_pin()` invokes the existing error handler if the
contents are invalid **or** a write error is recorded. |
| 2.3 Mechanism | Write-completion accounting. With `BH_Uptodate=1` and
`BH_Write_EIO=1`, all three old predicates miss the error. All three new
predicates recognize it. `buffer_busy()` tests dirty, locked, and pinned
state, so it does not resolve the ambiguity. [Busy
test](/home/sasha/linux-cve/fs/gfs2/meta_io.h:74) |
| 2.4 Quality and risk | The polarity of the positive test in
`start_one()` is correct. There is also a change in the opposite
direction: with **both bits clear**, the new AIL checks no longer
diagnose a write failure. Pinning still rejects invalid contents, and
unpinning checks validity before adding the buffer to AIL1. Existing
locks, error handlers, and interfaces are preserved. [Unpin and AIL
insertion](/home/sasha/linux-cve/fs/gfs2/lops.c:102) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Both AIL checks and the pin-time use of
`BH_Uptodate` can be traced to `b3b94faa5fe5`, the GFS2 core import
first released in `v2.6.19`. Blame attributes the present spellings to
later changes including `30fe70a85a90`, `b524abcc0148`, and
`9b9107a5a8b1`. That dates the assumption, not a reported incident. |
| 3.2 Fixes target | No `Fixes` trailer to follow. Independently,
`8daf6c2b3d8c` put the direct `gfs2_withdraw()` call in journal
completion. An ancestry check confirmed it is in local `HEAD`. |
| 3.3 File history | Relevant local history includes `0a828c3ab07d` for
journal bio status and `0e2038a90cad` for immediate withdrawal on log
errors. The candidate belongs to a larger series, but its three
expressions use helpers already present here. |
| 3.4 Author | Chao Shi authored the GFS2 conversion and the related
`336e794c5917` write-error lifetime change. Local `MAINTAINERS` lists
Andreas Gruenbacher for GFS2, Jan Kara as a VFS reviewer, and Christian
Brauner as a VFS maintainer. [GFS2 maintainership](/home/sasha/linux-
cve/MAINTAINERS:11083) · [VFS maintainership](/home/sasha/linux-
cve/MAINTAINERS:10061) |
| 3.5 Dependencies | Later series commit `9f08e58149dc` changes generic
completion’s handling of `BH_Uptodate`. The local reread case exists
without it. Separate series patches change when `BH_Write_EIO` is
cleared on forget, discard, and rewrite. Those affect the risk
assessment, but none is needed to compile the candidate or detect a
failed write on the **same** buffer before any rewrite. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the committed patch by
patch ID. The GFS2 change was v1 **15/19** on August 1 and v2 **16/21**
on August 6. I compared the archived diffs and obtained the same patch
ID for both. V2 was the latest matching revision found. [V1
thread](https://lore-kernel.gnuweeb.org/gfs2/e7e644120766bc3e7ea9598754f
7b56000da42c6.1785621505.git.coshi036%40gmail.com/T/) · [V2
thread](https://lore-kernel.gnuweeb.org/linux-
ext4/cover.1785951556.git.coshi036%40gmail.com/T/) |
| 4.2 Review | Original recipients included Gruenbacher, the GFS2 list,
Kara, Brauner, and `linux-fsdevel`. Kara gave his review and asked for a
GFS2 developer’s ack. The commit carries Zhu’s ack. I found no NAK or
stable nomination in the patch-specific reply. [Kara’s review](https://l
ore.kernel.org/all/va2zqnkuvzoj3y4bqft2nj6ul2diw36huhhgna4hgxqqdwksvl@di
z4rmm3nbz2/) |
| 4.3 Bug report and tests | The original fuzzer finding concerned a
generic `mark_buffer_dirty()` warning on a block device. The cover
letter explicitly identifies GFS2 as **compile-tested only**. I found no
GFS2 incident count or runtime reproduction in the discussion. [Original
discussion](https://lists.openwall.net/linux-kernel/2026/04/30/503) ·
[Series cover letter](https://lore-kernel.gnuweeb.org/linux-
ext4/cover.1785951556.git.coshi036%40gmail.com/T/) |
| 4.4 Series context | Patches 5–6 address forgotten and invalidated
buffers, patch 20 changes generic write completion, and patch 21 moves
write-error clearing to successful completion. Patch 16 changes the GFS2
consumers. [Series overview](https://lore-kernel.gnuweeb.org/linux-
ext4/cover.1785951556.git.coshi036%40gmail.com/T/) |
| 4.5 Stable discussion | Searches of the stable archive mirror by patch
subject, series subject, and GFS2 plus the helper name found no relevant
stable-specific discussion or objection. Direct lore access was
incomplete. |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `gfs2_ail1_start_one()`, `gfs2_ail1_empty_one()`, and
`gfs2_pin()`. |
| 5.2 Callers | `gfs2_ail1_flush()` calls `start_one()` during
writeback. `gfs2_ail1_empty()` calls `empty_one()` from paths including
logd and revoke processing. Both `gfs2_trans_add_meta()` and
`gfs2_trans_add_data()` call `gfs2_pin()`. The private journal buffer
completion has one caller, `gfs2_end_log_write()`. [Log
daemon](/home/sasha/linux-cve/fs/gfs2/log.c:1339) · [Transaction
callers](/home/sasha/linux-cve/fs/gfs2/trans.c:196) |
| 5.3 Callees | The AIL helpers use `cmpxchg()` to record the first log
error and call `gfs2_io_error_bh()` to start withdrawal. Pinning calls
the same error handler. In-place metadata writeback uses generic
`bh_end_async_write()`, which sets `BH_Write_EIO`, clears `BH_Uptodate`,
and unlocks the buffer. It records a mapping error without directly
withdrawing GFS2. [Write completion](/home/sasha/linux-
cve/fs/buffer.c:398) · [Mapping error recording](/home/sasha/linux-
cve/include/linux/pagemap.h:238) · [GFS2 error
handler](/home/sasha/linux-cve/fs/gfs2/util.c:425) |
| 5.4 User-reachable path | A permitted hard link reaches `gfs2_link()`,
which reads the inode buffer and adds it to a transaction. If in-place
writeback failed and no earlier check has withdrawn the filesystem,
`gfs2_meta_read()` can reread that same cached buffer. Successful read
completion sets `BH_Uptodate` and leaves `BH_Write_EIO` set. An older
on-disk inode with the expected magic and type passes the metadata-type
check. The old pin predicate accepts that state. The patched predicate
initiates withdrawal. [Hard-link path](/home/sasha/linux-
cve/fs/gfs2/inode.c:1125) · [Metadata validation](/home/sasha/linux-
cve/fs/gfs2/meta_io.c:447) · [Read completion](/home/sasha/linux-
cve/fs/buffer.c:166) |
| 5.5 Similar patterns | `gfs2_trans_add_databufs()` itself sets
`BH_Uptodate` before adding journaled data to a transaction. This is
another reason pinning cannot infer write success from that flag. The
existing `gfs2_unpin()` assertion and resource-group warnings continue
to test content validity. [Journaled data buffers](/home/sasha/linux-
cve/fs/gfs2/trans.c:236) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Present in this tree | `git describe HEAD` returned `v7.3.6`,
commit `1a0388846138`. All three original predicates, the in-place write
completion, and the metadata reread path are present. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted both files. The local `lops.c` difference from the
upstream parent is in the separate escaped-block copy. I applied the
candidate to a temporary copy of the local sources and compiled both
changed objects against the checkout’s generated headers. |
| 6.3 Existing fixes | Existing journal-bio withdrawal covers the
private completion path. Local in-place completion still clears
`BH_Uptodate`, successful reads still restore it, and the AIL and pin
predicates still consult it. No equivalent protection for that sequence
was found. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — GFS2 journal checkpointing and
metadata transaction integrity. Scope is mounts using `CONFIG_GFS2_FS`,
including configurations using the built-in `nolock` lock module. [GFS2
configuration](/home/sasha/linux-cve/fs/gfs2/Kconfig:2) |
| 7.2 Activity | The 20 most recent path-limited GFS2 commits include
journaled truncate, escaped-block copy, inode validation, and glock
changes. The affected predicates are much older than these recent
changes. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of writable GFS2 filesystems encountering a
storage write error. |
| 8.2 Trigger | An in-place write fails, the same buffer is successfully
reread before GFS2 acts on the failure, and an AIL check or pin examines
it before a rewrite. An ordinary user with directory permissions can
reach the metadata operation. The storage error is an additional
prerequisite. Its frequency is unknown. |
| 8.3 Severity | **HIGH — metadata integrity.** The verified failure is
false write-success accounting. GFS2 can advance an AIL entry despite
the outstanding error, and AIL1 membership determines how far the
journal tail may advance. Actual on-disk corruption was not
demonstrated. [Tail calculation](/home/sasha/linux-
cve/fs/gfs2/log.c:252) · [Journal space release](/home/sasha/linux-
cve/fs/gfs2/log.c:666) |
| 8.4 Trade-off | **High benefit when triggered, low-to-moderate
regression risk.** The principal concern is the error bit’s lifetime:
this tree clears it on write resubmission, and generic discard does not
clear it. A stale bit on a reused buffer could cause an unnecessary
withdrawal. I did not verify such an incident. The same-buffer reread
path needs no reuse and gives the patch independent value. [Write
resubmission](/home/sasha/linux-cve/fs/buffer.c:1098) · [Discard
mask](/home/sasha/linux-cve/fs/buffer.c:1482) |

## Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a source-traced metadata
operation, a tested difference in all three predicates for the relevant
buffer state, a clean application, and a successful build. The
counterevidence is the existing protection for journal bios, the wider
series’ changes to flag lifetime, and the limited GFS2 runtime evidence.
Field frequency, actual data loss, and stale-bit withdrawal on reuse
remain unverified.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** for the identified state
transition. Both patched objects compiled, and an isolated check
exercised the original and patched predicates for all four flag
combinations. No mounted-GFS2 fault-injection test was performed. |
| Fixes a real bug affecting users | **PASS** — a successful reread can
mask an outstanding in-place write failure from checkpointing and
pinning. |
| Important issue | **PASS** — the error affects journal checkpoint and
metadata-integrity decisions. |
| Small and contained | **PASS** — three changed conditions in two GFS2
files, +3/−3. |
| No new features or APIs | **PASS** — existing flags and existing error
handling. |
| Applies to the local tree | **PASS** — clean application and
successful compilation. |

**9.3 Record:** No exception category applies. This qualifies as a
filesystem correctness fix.

**9.4 Record:** The same-buffer reread case warrants the backport to
`v7.3.6` independently of the broader series.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `git describe HEAD`, and Makefile
version. The matching project directory had no memory index. Resolved
the candidate by a path-limited subject search and read its full message
and trailers. The hash embedded in the submission Message-ID did not
resolve as a local commit. |
| 2 | Used `git show --numstat`, the three diff hunks, and local
function bodies. Extracted the original and patched C predicates and
exercised all four flag combinations. With both bits set, the old start
path advanced and both old error checks missed the failure. All three
patched decisions changed as intended. |
| 3 | Ran targeted `git blame`, inspected the GFS2 import and later
changes with `git show`, checked release tags and `HEAD` with `git
merge-base --is-ancestor`, and searched file, author, function, and
series history with path limits. Checked maintainer roles in the local
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and the separate `-a`, `-w`, and `-m` modes. The
tool rejected combining those modes, then succeeded separately. Read the
44-message saved thread, compared v1/v2 patch IDs, followed the
originating warning discussion, and searched the stable archive mirror.
Direct archive requests returned 403/503 or web-fetch errors on some
requests. The saved mail and mirrors supplied the cited review and test
evidence. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace VFS hard links, GFS2 transactions, both completion paths,
read validation, withdrawal, AIL processing, and tail release. |
| 6 | Compared both local files with the upstream parent, checked series
ancestry, searched for equivalent fixes, and ran `git apply --check
--verbose`. Built temporary patched `log.o` and `lops.o` with
`CONFIG_GFS2_FS=m` and verified both object files. The checkout’s saved
configuration has GFS2 disabled. No tracked source was modified. |
| 7–8 | Read GFS2 Kconfig, the latest 20 subsystem commits, error-flag
setting and clearing, buffer invalidation, and journal-tail accounting.
These establish the affected population and integrity exposure. Runtime
incidence and actual corruption remain unverified. |
| 9 | Checked the findings against the local [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6). The verdict relies on the verified local code path and
predicate behavior. |

**YES**

 fs/gfs2/log.c  | 4 ++--
 fs/gfs2/lops.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
index 78bba8cc10b8f..e3e0dcb1f5673 100644
--- a/fs/gfs2/log.c
+++ b/fs/gfs2/log.c
@@ -107,7 +107,7 @@ __acquires(&sdp->sd_ail_lock)
 		gfs2_assert(sdp, bd->bd_tr == tr);
 
 		if (!buffer_busy(bh)) {
-			if (buffer_uptodate(bh)) {
+			if (!buffer_write_io_error(bh)) {
 				list_move(&bd->bd_ail_st_list,
 					  &tr->tr_ail2_list);
 				continue;
@@ -321,7 +321,7 @@ static int gfs2_ail1_empty_one(struct gfs2_sbd *sdp, struct gfs2_trans *tr,
 			active_count++;
 			continue;
 		}
-		if (!buffer_uptodate(bh) &&
+		if (buffer_write_io_error(bh) &&
 		    !cmpxchg(&sdp->sd_log_error, 0, -EIO))
 			gfs2_io_error_bh(sdp, bh);
 		/*
diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
index b8c9024c9fede..84b1adb21be4d 100644
--- a/fs/gfs2/lops.c
+++ b/fs/gfs2/lops.c
@@ -48,7 +48,7 @@ void gfs2_pin(struct gfs2_sbd *sdp, struct buffer_head *bh)
 	clear_buffer_dirty(bh);
 	if (test_set_buffer_pinned(bh))
 		gfs2_assert_withdraw(sdp, 0);
-	if (!buffer_uptodate(bh))
+	if (!buffer_uptodate(bh) || buffer_write_io_error(bh))
 		gfs2_io_error_bh(sdp, bh);
 	bd = bh->b_private;
 	/* If this buffer is in the AIL and it has already been written
-- 
2.53.0

