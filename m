Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874457;
	b=s5NPVSLTfo+pRlpvtmNX+mdSYphcm6eXJU0Fh3titFnOklsYtPMlFZxOaPJoZ2Bxn9Ca
	 hB0BAWnqR7x1m8TlpM+EX4peKDqXo7tDoGq8j3SZOBKMAkI4IIYrhBMrR61Y56dg5safZ
	 PZGTUWNHIiV/8C25Ib10fkO0nIw0to60sGduWbMeTA8kYAbPnm4I4wiTd3ghOev6wJxdM
	 HTwZy3UFRggNSF1G7pR6zoxcno/zzLmY1e3qgvf1hwvqXRsYrQTw37TvrQh/5kdDvjdf6
	 g4hjIPxMednWPXvy0UBf/w+MZGYmp9cazU6s6bZlt7aSVctKNwhO17QvxGuU/ziz2bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qBEfzuDgAHovmgdD76pikHbUd3XgieVlLGHv1it4Cp4=;
	b=5XTTSHzJeFSXO7xz4uJ0NIFsk4UbupFMvxc77rLrgCOwyJ/c0LqmJYSuQx5DRe7gLc1X
	 z5LTVPrmw7lteELyKvGsJFMAItDtyLRd0NJBbGYeK1TZXn+8VJcKYDQ7ogAa/vUcEayqh
	 N8fZdtxik8e9+OVnpWJrOQ0UJkxaaL8iXr/bA7Vf2G5LLZTCrn9msT1trQCXEuE9m8yO+
	 ZjEnay+w/k95HGZtPoAhnJeqykMX0AgpXZjEAc8PtZraSCTMfdSRdbIsx8KFb9iJnCZYp
	 2a7lehi1uHMfbaICYuDCIhVeq+SVZnViSHm6L3GZWCROGBaNDxiwhhJJX1oDvLDadpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/AkqJ6h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDA160A7C0C;
	Mon, 21 Dec 2026 17:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/AkqJ6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0D31F000D9;
	Mon, 21 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874457;
	bh=qBEfzuDgAHovmgdD76pikHbUd3XgieVlLGHv1it4Cp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e/AkqJ6hm3URHOA93QOi1N/14Cvms3U1ipn7dg2BxnQtM3paSl9zBVXiHURxkGEMV
	 z7Bc3XZEwcuJJDp4Sz1D1aJz7lvRVJEHr0W/HsiwfK1MyqLJZbKehjil/gYcqMK4b8
	 cEn7WTXR8RilRG04UkXTt6GrxUb0PjZmCXlw9fg/QbioX5jXktBOrrqMZjStgDuCyi
	 VPmdlh5tbH/1a1i8bI90DIFICzLGuwRTlzDRbXnS8RObW5BdCnzpnVVXolKGTBghPh
	 BeUDVy5N8RXxPm7m55ZWg6cojVXFMJB2bnxYR+yEAx0djRGZOeg5EyYAn8PcAkCrM6
	 tLvw5gZBvJ+xw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	agk@redhat.com,
	snitzer@kernel.org,
	dm-devel@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] dm-delay: advertise flush support
Date: Mon, 21 Dec 2026 11:59:50 -0500
Message-ID: <20261221171316.1184659-675-sashal@kernel.org>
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

From: Matthias Goergens <matthias.goergens@gmail.com>

[ Upstream commit 74d433a7886166108ef80862e22ea18d53c8c6c0 ]

dm-delay has a flush delay class: the 9-argument table form takes
<flush_device> <flush_offset> <flush_delay>, delay_map() routes
REQ_PREFLUSH bios to it, num_flush_bios is 1, and
Documentation/admin-guide/device-mapper/delay.rst documents it. But
the target never sets ti->flush_supported, so the dm device only
supports flushes when an underlying device stacks BLK_FEAT_WRITE_CACHE
into its limits. Over a write-through device (write_cache "write
through") it does not: submit_bio_noacct() strips REQ_PREFLUSH and
REQ_FUA before any bio reaches the target, and a configured flush
delay measures nothing.

Set ti->flush_supported when dc->flush.delay is non-zero. A configured
flush delay then always sees its flushes. Without one, dm-delay keeps
stacking flush support from the underlying device like the other
targets, so an undelayed dm-delay behaves like linear for flushes.
As for any table with flush support, the dm queue then also
advertises FUA; delay_map() keeps routing REQ_FUA writes to the
write class, and only REQ_PREFLUSH goes to the flush class.

Verified in a VM with dm-delay over a write-through virtio-scsi disk,
using a 9-argument table with write delay 0 and a flush delay of 200
or 800 ms. Without this change the dm queue reports write_cache "write
through", fua 0, and five 4 KiB dd oflag=dsync writes to the dm device
complete in 0-1 ms. With it the queue reports "write back", fua 1, and
the same writes take 204-210 ms and 812-880 ms. Zero-delay tables over
the write-through disk and over a write-back disk behave the same with
and without the change and keep the underlying queue's settings.

Suggested-by: Benjamin Marzinski <bmarzins@redhat.com>
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `74d433a788616` to the checked-out v7.3.6 tree.** A user can
configure an 800 ms flush delay and see a synchronous write finish in
0–1 ms because the block layer completes the flush before dm-delay sees
it. The patch restores the documented behavior with one constructor
assignment. The patch applies cleanly, and I compiled the patched target
against this checkout. The latency measurements come from the author’s
VM test. [Author’s test and
results](https://lkml.rescloud.iu.edu/2609.2/04278.html)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `dm-delay`. Action `advertise`. The target
should advertise flush support when its configured flush delay is
nonzero. |
| 1.2 Tags | `Suggested-by: Benjamin Marzinski <bmarzins@redhat.com>` ·
`Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>` ·
`Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>`. These are the
complete trailers. |
| 1.3 Body | Over a write-through virtio-scsi disk, the author set write
delay to zero and tested five 4 KiB `dd oflag=dsync` writes. Before the
fix they took 0–1 ms. With 200 ms and 800 ms flush delays they took
204–210 ms and 812–880 ms, respectively. The DM queue changed from
`write through`/FUA `0` to `write back`/FUA `1`. Zero-flush-delay
controls retained the backing queue’s settings on both write-through and
write-back disks. The message identifies no affected kernel version.
[Test report](https://lkml.rescloud.iu.edu/2609.2/04278.html) |
| 1.4 Hidden fix | “Advertise” describes a correctness fix. The local
documentation already promises flush delays, including a delay specified
independently of write latency. [dm-delay
documentation](/home/sasha/linux-cve/Documentation/admin-guide/device-
mapper/delay.rst:15) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/md/dm-delay.c`, with **2 insertions
and 1 deletion**. The only changed function is `delay_ctr()`. The second
hunk edits the static `delay_target` descriptor. |
| 2.2 Before and after | Hunk 1 keeps `num_flush_bios = 1` and sets
`flush_supported` from `dc->flush.delay != 0` on successful
construction. Hunk 2 changes the reported target version from `1.5.0` to
`1.6.0`. `delay_iterate_devices()` appears in the hunk header but its
body is untouched. [Constructor](/home/sasha/linux-cve/drivers/md/dm-
delay.c:303) · [Target descriptor](/home/sasha/linux-cve/drivers/md/dm-
delay.c:452) |
| 2.3 Mechanism | DM inherits cache features from the backing queues. It
also enables write-cache and FUA features when a target sets both
`num_flush_bios` and `flush_supported`. Without an effective write
cache, `submit_bio_noacct()` clears `REQ_PREFLUSH` and `REQ_FUA` and
completes a zero-sector flush successfully. That early success bypasses
the configured delay. [DM queue setup](/home/sasha/linux-
cve/drivers/md/dm-table.c:2058) · [Block-layer
filter](/home/sasha/linux-cve/block/blk-core.c:854) |
| 2.4 Quality and risk | The existing flag is expressly intended for
targets that need flushes regardless of backing-device support. All
three table forms initialize `dc->flush.delay` before the assignment.
The material side effect is queue-wide FUA advertisement. A FUA-only
write still takes the write class; `REQ_PREFLUSH` selects the flush
class. The patch changes no locking, allocation, or per-I/O mapping
code. [Flag contract](/home/sasha/linux-cve/include/linux/device-
mapper.h:363) · [Class selection](/home/sasha/linux-cve/drivers/md/dm-
delay.c:370) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `cda6b5ab7f593` introduced the separate flush class and
`REQ_PREFLUSH` routing. Its constructor omitted the override, and its
contemporary block layer already filtered flushes on write-through
queues. Ancestry places the explicit flush-class bug in **v4.19** and
confirms it is in local `HEAD`. The older `num_flush_bios` assignment
blames to `55a62eef8d1b5`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. I followed the
blame result and inspected `cda6b5ab7f593` directly. Its stated purpose
was to let users control flush timing separately so that tests could
model slow sectors accurately. |
| 3.3 File history | The 20-entry local history includes `64eb88d6caee2`
for maximum-delay calculation and `33304b75df651` for worker sleeping.
Neither repairs flush advertisement. The candidate is a standalone
target change. |
| 3.4 Author | A path-limited author search found this candidate as
Goergens’s only `drivers/md/` commit through the candidate revision, and
none through local `HEAD`. The local `MAINTAINERS` file lists both
Marzinski, who suggested the condition, and Patocka, who signed off and
committed it. [Device-mapper maintainers](/home/sasha/linux-
cve/MAINTAINERS:7506) |
| 3.5 Prerequisites | The local tree already has the class field, target
flag, DM queue-limit handling and mapping callback. The target source is
byte-identical to the candidate’s parent. No prerequisite commit or
adaptation is needed. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` found v1 dated August 14 and
v2 dated September 17. Marzinski corrected v1’s claim that all backing
devices were affected and suggested conditioning the flag on a nonzero
flush delay. V2 adopted both corrections and repeated the test with zero
write delay. The commit carries v2’s functional change and uses target
version `1.6.0`; posted v2 used `1.5.1`. Patocka confirmed the update.
The retrieved thread contains no NAK or stable nomination. [Original
thread](https://lore.kernel.org/dm-
devel/20260814045813.3148127-1-matthias.goergens@gmail.com/) ·
[Maintainer reply](https://lore.kernel.org/dm-devel/0ab89280-9279-f4dd-
bf82-26997dbfcedd@redhat.com/) |
| 4.2 Recipients | `b4 dig -w` identified Goergens, Alasdair Kergon,
Mike Snitzer, Patocka, Marzinski, `dm-devel` and `linux-kernel`. The
mbox confirms substantive feedback from Marzinski and a response from
Patocka. [Marzinski’s review](https://www.mail-archive.com/linux-
kernel%40vger.kernel.org/msg2650418.html) |
| 4.3 Bug report | The author supplied the VM reproduction and controls.
There is no separate `Reported-by:` or bug-report link. The number of
other affected users is unknown. |
| 4.4 Series | The archive returned two revisions of one patch. V2 also
withdrew v1’s claim that FUA reached the physical disk. The final
rationale relies on measured flush latency. [V2
changelog](https://lkml.rescloud.iu.edu/2609.2/04278.html) |
| 4.5 Stable discussion | Stable-list searches by exact subject and by
flush-delay terms over the submission period returned no matching
discussion. A broader search returned older worker and timing
discussions. I found no stable-specific technical objection. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `delay_ctr()` is the sole modified function.
The version is descriptor data exposed by the existing target-version
query. [Version reporting](/home/sasha/linux-cve/drivers/md/dm-
ioctl.c:794) |
| 5.2 Callers | `DM_TABLE_LOAD_CMD` dispatches to `table_load()`, then
`populate_table()`, `dm_table_add_target()` and `ti->type->ctr()`. Early
DM setup also uses `dm_table_add_target()` and permits the `delay`
target. The changed assignment runs during table construction.
[Constructor dispatch](/home/sasha/linux-cve/drivers/md/dm-table.c:749)
· [Early target list](/home/sasha/linux-cve/drivers/md/dm-init.c:44) |
| 5.3 Callees | `delay_class_ctr()` parses each delay and opens its
device. The three-argument form reuses the read delay for flushes, the
six-argument form reuses the write delay, and the nine-argument form
supplies a separate flush delay. The constructor sets up the existing
worker or timer before publishing the capability. [Table
parsing](/home/sasha/linux-cve/drivers/md/dm-delay.c:240) |
| 5.4 Reachability | A buffered `O_DSYNC` block-device write can reach
`blkdev_fsync()` and `blkdev_issue_flush()`, which submits an empty
`REQ_PREFLUSH` bio. Once that bio passes the block-layer filter, DM
calls `__send_empty_flush()` and maps a clone through `delay_map()`. dm-
delay does not opt into the flush-map bypass. `delay_bio()` queues the
clone until its deadline. [Flush submission](/home/sasha/linux-
cve/block/blk-flush.c:476) · [DM flush dispatch](/home/sasha/linux-
cve/drivers/md/dm.c:1537) · [Delay deadline](/home/sasha/linux-
cve/drivers/md/dm-delay.c:319) |
| 5.5 Similar patterns | `dm-log-writes` and `dm-writecache` already use
`flush_supported` alongside `num_flush_bios`. `dm-linear` sets the count
and inherits backing capabilities. These existing uses support the
distinction the patch makes at zero delay. [Log-
writes](/home/sasha/linux-cve/drivers/md/dm-log-writes.c:572) ·
[Linear](/home/sasha/linux-cve/drivers/md/dm-linear.c:61) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. Its constructor sets `num_flush_bios` and omits
`flush_supported`. The local mapper, queue setup and early-completion
path establish the defect in this checkout. |
| 6.2 Application | The local source and candidate parent have the same
blob, `4864671c2222f`. `git apply --check --index` passed. Applying the
patch to a temporary copy produced the exact candidate blob,
`20c97e92d8061`, and Kbuild compiled it to an x86-64 object against the
local 7.3.6 headers. |
| 6.3 Equivalent fixes | The path-limited history and the live
capability checks show no equivalent fix at `HEAD`. The existing worker
and timer fixes operate after a bio reaches dm-delay. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL for this change.** Device-mapper is the
containing block subsystem. The patch touches only its optional latency-
injection target, which Kconfig identifies as useful for testing.
[DM_DELAY Kconfig](/home/sasha/linux-cve/drivers/md/Kconfig:516) |
| 7.2 Activity | The latest 20 local DM changes include active work on
snapshot, bufio, writecache and DM core. The target’s separate flush
class is longstanding, as established by its introducing commit. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of `CONFIG_DM_DELAY` with a nonzero effective
flush delay and a mapped queue that would otherwise lack write-cache
support. This includes inherited delays in short table forms. The
workspace’s saved `.config` disables this optional target;
configurations that enable it build from the affected source. |
| 8.2 Trigger | An ordinary preflush on such a mapping is sufficient.
The failure is deterministic under those conditions. Loading the table
through the control ioctl requires `CAP_SYS_ADMIN`. Once configured, a
process with write access can exercise the buffered synchronous-write
path. [Control permission check](/home/sasha/linux-cve/drivers/md/dm-
ioctl.c:2179) · [Block write path](/home/sasha/linux-
cve/block/fops.c:835) |
| 8.3 Severity | **MEDIUM.** A requested latency can disappear entirely
while I/O reports success, invalidating the storage test. The evidence
establishes faulty timing. It contains no report of corruption, a crash
or a durability failure. |
| 8.4 Trade-off | **High benefit for affected users, low regression
risk.** The fix restores an observable target function. A nonzero delay
can change the queue’s advertised FUA capability and hence upper-layer
I/O choices. The condition limits that change, and the author tested the
zero-delay controls. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The case for backporting rests on a documented feature
that silently fails, measured before-and-after behavior, maintainer
feedback incorporated into the condition, exact source compatibility and
a successful object build. The counterweights are the target’s narrow
audience and the queue-wide FUA effect. Independent local latency
measurements and the number of affected installations remain unverified.

**9.2 Record:** The local stable rules admit real, user-visible
functional failures. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The flag’s documented contract
matches the defect. The author tested two delays and both zero-delay
controls. |
| Real user-visible bug | PASS | A configured flush delay completed at
baseline latency in the author’s test. |
| Important issue | PASS | Medium-severity functional failure. The
target can silently invalidate the measurement it was configured to
make. |
| Small and contained | PASS | One constructor assignment and one
version update in one file. |
| No new feature or API | PASS | Existing table syntax, delay class and
target flag. |
| Applies to this tree | PASS | Identical preimage, clean applicability
check and successful object compilation. |

**9.3 Record:** No exception category is needed. This qualifies as a
functional bug fix.

**9.4 Record:** Backport the commit as written to v7.3.6.

### Verification

- **Phase 1.** Identified the checkout with `git describe HEAD`, `git
  rev-parse HEAD` and the Makefile. Matched the supplied subject, body
  and trailers to `git show 74d433a788616`. The checkout-specific
  project memory directory contained no `memory/` index.
- **Phase 2.** Checked both diff hunks, `--numstat`, the target
  documentation, all constructor forms, the target flag contract, queue-
  limit stacking, early bio completion and FUA routing.
- **Phase 3.** Ran range-limited blame, inspected `cda6b5ab7f593` and
  its contemporary DM and block code, and checked ancestry against
  v4.18, v4.19-rc1, v4.19 and `HEAD`. Ran path-limited target, author
  and dependency searches and checked `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, then `-a`, `-w` and `-m` separately
  after b4 rejected the combined options. Exact patch-ID lookup returned
  a server error. Author/subject lookup recovered the five-message
  thread. Direct Lore HTML requests were blocked, so I checked the
  downloaded mbox, the archived LKML submission and Lore mbox search
  results for `dm-devel` and `stable`.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body reads verified constructor dispatch, permissions, synchronous I/O
  submission, DM flush cloning, target routing, delayed completion and
  sibling-target behavior.
- **Phase 6.** Compared Git blobs, checked candidate ancestry, searched
  local history for equivalent fixes, ran the clean-apply check, applied
  in a temporary directory, verified the resulting blob and compiled
  `dm-delay.o`. The author’s VM timings were not independently rerun.
- **Phase 7.** Checked `drivers/md/Kconfig`, the target Makefile entry,
  the saved `.config` and 20 path-limited DM history entries.
- **Phase 8.** Checked the capability gate, device write path, FUA
  selection and flush-map bypass against the reported workload. Severity
  and regression risk are assessments from that evidence.
- **Phase 9.** Read the checkout’s stable rules and verified the
  candidate’s upstream ancestry. The recommendation is based on the
  defect and clean application to v7.3.6.

**YES**

 drivers/md/dm-delay.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-delay.c b/drivers/md/dm-delay.c
index 4864671c2222f..20c97e92d8061 100644
--- a/drivers/md/dm-delay.c
+++ b/drivers/md/dm-delay.c
@@ -301,6 +301,7 @@ static int delay_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 	}
 
 	ti->num_flush_bios = 1;
+	ti->flush_supported = dc->flush.delay != 0;
 	ti->num_discard_bios = 1;
 	ti->accounts_remapped_io = true;
 	ti->per_io_data_size = sizeof(struct dm_delay_info);
@@ -451,7 +452,7 @@ static int delay_iterate_devices(struct dm_target *ti,
 
 static struct target_type delay_target = {
 	.name	     = "delay",
-	.version     = {1, 5, 0},
+	.version     = {1, 6, 0},
 	.features    = DM_TARGET_PASSES_INTEGRITY | DM_TARGET_ZONED_HM,
 	.module      = THIS_MODULE,
 	.ctr	     = delay_ctr,
-- 
2.53.0

