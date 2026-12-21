Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874859;
	b=5O1OaYPyoGhxCy07f+vePH2VZauPHFXMWwqR2wT9udNSg6XqVkjy6gExL81pkzoR34u7
	 fVkS9C4OuC2xYBtkwHoENyekAXbI/BqfoBg7Uf80QltqdmKQ/3p4ut/XHIctVYHGxIsws
	 xgIO2+AGNRbvVQULfr36MTpT33WIL0umf78rSJbxcGzWovHUdUTV3qDHeVEp8kmRV+QNk
	 o6zNKJ9J/mzMjlWHpYqtst91hqit6o5LuM3Jb7sMHn64au/yED2wFdzbaFTf1QmQsqpRL
	 ztPaaYH+EEGbVdknbU4778QU6ZjlTPdT4JqnGuL8MM6JYfD18rSfvks7+SCltg8D0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2hgM7xZ6klXlr53CBBExwWBs1hYPJVEdzgSAg95fio4=;
	b=JUeaiR18OFDZuHyxop6GLeEeAfi9ecRoivHID76CgzgMAspog1o+xUWjK2eQyrMGvCmk
	 K0KUymNwmVacKlAwHxm3AYY2Qgk750J0D7qnAikiwoJ7xjq/XKIDrJLWoNd92AB0+U9AC
	 DM04rC5QWiNTVzkEH7i2RCturbzM+HzvhjTkOnOfp0Z4rL290XfPxvhjJj/0se/Nqmfg3
	 MgI9haMbJqnWLRFB4DKypBckWSUY3gqagLmibNtkCtvlwgOdf5r+0EQZ8G57IRMqyuLTo
	 T5eVJhHHt8eCx26GSqx3lWKwAlMaF/psqSCfo0HjoXQWafUQcs18ZOzqYp7rdgHemhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4uqN60S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FC960BE4E0;
	Mon, 21 Dec 2026 17:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4uqN60S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830371F008B4;
	Mon, 21 Dec 2026 17:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874859;
	bh=2hgM7xZ6klXlr53CBBExwWBs1hYPJVEdzgSAg95fio4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l4uqN60SV+J0NL97Up7L5aP7re38qH4JuSXmkXKyvDAOsXi5THCkb5ivKI0FlJVtH
	 ovFaOpIf8tzt7lF4mtEixm0Oa6EytwBp5hkN7t9i0j/q+eK3Sg+LJ1Vf+GktUOffFy
	 r02xhCKOfhdHru5VeyNqE7qIORbIGjW0/SWVKAhzvJb61xJvz7UYTTn1CN8HJvemzh
	 30cQMyl4DdozqbYVC1nOt1iZjcT23ZhSoPWkOLhYiHglBgbmKVY1zlw+HXkCZPOn8p
	 FPTeMgWnQA7CgO+2+MoVchUgAibN2l+3gmIFxSTdtZCbXvzTB8aSfu/yY9JV0Pc+u7
	 yoA+HWVSLci0w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] null_blk: reset cache state before device setup
Date: Mon, 21 Dec 2026 12:03:37 -0500
Message-ID: <20261221171316.1184659-902-sashal@kernel.org>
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

From: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>

[ Upstream commit 5a4236bf22622c291a96c139bfe54117f4cf1af6 ]

The CACHE flag belongs to nullb_device, which outlives each powered-on
nullb instance. Power-off discards the runtime cache but leaves the flag
set. If cache_size changes from 1 to 0 before the next power-on, the
queue advertises write-through while new page writes still go into the
cache tree. A completed write can then disappear at the next power-off.

Clear CACHE before creating the new instance. The existing cache_size
setup sets it again when the new instance needs a cache.

Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Link: https://patch.msgid.link/20261025161133.59344-1-pocj8ur4in@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5a4236bf2262` to the checked-out v7.3.6 tree.** A memory-
backed `null_blk` device can acknowledge a write while advertising
write-through, then lose that write at its next configfs power-off. The
author demonstrated the loss before the fix and verified that all 4 KiB
survived afterward. The local driver matches the upstream preimage byte
for byte. The one-line patch applies cleanly and the patched source
compiles against this checkout. [Original submission and test results](h
ttps://lore.kernel.org/all/20261025161133.59344-1-pocj8ur4in@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `null_blk`. Action `reset`. Reinitialize the
cache-active flag before setting up each powered-on device instance. |
| 1.2 Tags | `Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>` ·
`Reviewed-by: Christoph Hellwig <hch@lst.de>` · `Link:
https://patch.msgid.link/20261025161133.59344-1-pocj8ur4in@gmail.com` ·
`Signed-off-by: Jens Axboe <axboe@kernel.dk>`. These are all the
trailers. The author’s test results appear below the separator in the
submission. |
| 1.3 Body | The configfs device retains its flags across power cycles.
After `cache_size` changes from 1 to 0, queue setup advertises write-
through, but the stale flag still directs new page writes into volatile
cache storage. Power-off discards those pages. The body names no
affected release. |
| 1.4 Hidden fix | The subject describes initialization, but the body
explicitly identifies the user-visible failure: loss of a completed
write. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/block/null_blk/main.c`, **+1/−0**.
One hunk in `null_add_dev()`. |
| 2.2 Before and after | Previously, successful configuration validation
led straight to runtime allocation, preserving any old CACHE bit. The
added `clear_bit()` resets it before allocation. Existing setup sets it
again when the validated `cache_size` is positive. |
| 2.3 Mechanism | This is a device-lifetime logic bug. Queue limits are
constructed afresh at power-on, while `null_cache_active()` reads a flag
on the longer-lived `nullb_device`. The fix makes both decisions reflect
the current configuration. |
| 2.4 Quality | The change runs during setup, before disk registration.
Both callers hold the configuration mutex. It changes one bit, adds no
lock or allocation, and leaves the positive-cache-size setup intact.
Regression risk is very low. [Local setup code](/home/sasha/linux-
cve/drivers/block/null_blk/main.c:1964) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `deb78b419dfda` introduced cache
emulation in v4.14, including the persistent bit. At that point, the
configured flag still blocked changes to `cache_size` after first power-
on. `00a8cdb84fcb6`, first present in the v4.19 development cycle,
cleared that flag at power-off and made the reported reconfiguration
possible. Both commits are ancestors of local `HEAD`. |
| 3.2 Fixes tag | No `Fixes:` trailer to follow. Inspection of both
historical implementations independently established when the reported
path became reachable. |
| 3.3 File history | `1122c0c1cc71f` moved queue cache capabilities into
queue limits. More recent `4e1f23f9c33c1` serialized configfs updates
with setup. Serialization still allows the offline configuration change.
The cache reset is standalone. |
| 3.4 Author | The path-limited author search found this candidate as
Baek Kyu, Kim’s only `drivers/block/` commit through the candidate
revision. `MAINTAINERS` lists signatory Jens Axboe as the block-layer
maintainer. |
| 3.5 Prerequisites | The patch references no prerequisite. The local
tree already has the flag, bit operations, validation, and conditional
setup it uses. The identical preimage and clean application confirm that
no preparatory change is needed. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID and
found one revision, v1. The three-message thread contains the
submission, Hellwig’s review, and Axboe’s upstream application reply. It
contains no requested change, objection, or stable nomination. [Patch th
read](https://lore.kernel.org/all/20261025161133.59344-1-
pocj8ur4in@gmail.com/T/) |
| 4.2 Review | `b4 dig -w` identified Jens Axboe, `linux-block`, and
`linux-kernel` among the original recipients. Christoph Hellwig supplied
the review in a reply.
[Review](https://lore.kernel.org/all/aumyOhGLn5uosCbL@infradead.org/) |
| 4.3 Report and test | The author tested a 4 KiB direct write to a new
page on ARM64 QEMU/KVM. Immediate readback succeeded on both kernels,
and both queues advertised write-through. After a simulated power cycle,
the baseline lost the pattern and the patched kernel retained all 4 KiB.
This verifies one tester’s observation. Wider incidence is unknown.
[Author’s test report](https://lore.kernel.org/all/20261025161133.59344-
1-pocj8ur4in@gmail.com/) |
| 4.4 Related work | The cache patch was submitted individually. A later
patch for `NULLB_DEV_FL_THROTTLED` cites the cache reset as its
precedent and changes a different bit. It is not a prerequisite.
[Throttling patch](https://lore.kernel.org/all/20261105014245.436826-1-
mc@raidlab.org/) |
| 4.5 Stable discussion | The stable archive returned no exact-subject
match. A broader search found a release diff. Neither search surfaced a
nomination, objection, or technical reason to withhold this fix. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `null_add_dev()` is the only function changed.
|
| 5.2 Callers | `nullb_device_power_store()` calls it during configfs
power-on. `null_create_dev()` calls it when `null_init()` creates
default devices. The configfs caller reuses the device object across
power cycles. |
| 5.3 Callees | `null_add_dev()` validates the configuration, allocates
the runtime instance, sets up queues and tags, passes the resulting
limits to `blk_mq_alloc_disk()`, and registers the disk with
`add_disk()`. The fix precedes all allocation and registration. |
| 5.4 Reachability | An ordinary non-zoned write reaches
`null_queue_rq()` → `null_handle_cmd()` → `null_process_cmd()` →
`null_handle_memory_backed()` → `null_handle_data_transfer()` →
`null_transfer()` → `copy_to_nullb()`. For a new page without FUA, the
stale bit makes `null_insert_page()` insert into `dev->cache`. The copy
can return `BLK_STS_OK`. At power-off, `null_del_dev()` frees the cache
tree, while the backing-data tree survives until device release. [Write
path](/home/sasha/linux-cve/drivers/block/null_blk/main.c:1150) ·
[Power-off teardown](/home/sasha/linux-
cve/drivers/block/null_blk/main.c:1766) |
| 5.5 Similar patterns | Local setup also conditionally sets THROTTLED
from `mbps`. The separate follow-up confirms the analogous lifetime
issue. Its failure mode is independent of the cache data loss assessed
here. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` reports **v7.3.6** at
`1a0388846138`. The local driver sets CACHE for positive `cache_size`,
reads it on writes and teardown, and never clears it at setup or power-
off. |
| 6.2 Backport difficulty | **Clean apply.** Local `HEAD`, the working
file, and the candidate’s parent all have driver blob `6beb1f5b71acc`.
Both working-tree and index `git apply --check` passed. A patched
temporary copy matched upstream blob `ec0d7ba4d9387` and compiled to an
x86-64 object using this checkout’s prepared Kbuild configuration. |
| 6.3 Equivalent fix | File history and inspection of the flag accesses
found no equivalent correction. The existing mutex prevents concurrent
reconfiguration but cannot correct a stale bit across two successive,
serialized power cycles. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this assessment.
`CONFIG_BLK_DEV_NULL_BLK` enables a test block driver and selects
configfs. The affected storage is the emulated device’s memory backing.
[Driver Kconfig](/home/sasha/linux-cve/drivers/block/null_blk/Kconfig:6)
|
| 7.2 Activity | The latest 20 driver commits in this checkout include
work on configfs serialization, device power-off, queue setup, and
zoned-device handling. The driver has recent maintenance activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of memory-backed configfs `null_blk` devices
who disable a previously enabled cache. The driver documents zero as the
default cache size. [Driver documentation](/home/sasha/linux-
cve/Documentation/block/null_blk.rst:75) |
| 8.2 Trigger | The same configured device must be powered down,
switched from a positive cache size to zero, and powered up again. A new
non-FUA page write can then be lost at a subsequent power-off. This
requires no timing race. The power and cache-size attributes are owner-
writable and root-owned by default, so ordinary block-device write
access alone cannot initiate the configuration sequence. |
| 8.3 Severity | **CRITICAL for data integrity on the affected emulated
device.** A successful write and immediate readback can both conceal the
loss until the next power cycle. The author observed this directly. |
| 8.4 Balance | **High benefit for affected users, very low regression
risk.** One setup-time bit reset restores the advertised write-through
behavior and preserves the existing cache-enabled path. The trigger
limits exposure, while the consequence justifies the backport. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the observed loss of
acknowledged data, the matching local code path, successful before-and-
after testing, independent review, and an exact one-line backport. The
limiting factor is the narrow population using this test-driver
configuration. I compiled the patched source locally. The runtime result
is the author’s, and the number of affected users is unverified.

**9.2 Record:** The six requested stable criteria all pass. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The bit is initialized before
use and set again when needed. The author’s power-cycle test
distinguished baseline from fixed behavior. |
| Real user-visible bug | PASS | A direct write succeeded and its
contents subsequently disappeared. |
| Important failure | PASS | Silent loss of acknowledged data under an
advertised write-through policy. |
| Small and contained | PASS | One insertion in one driver setup
function. |
| No new feature or API | PASS | Uses an existing internal flag and
changes no interface. |
| Applies to this tree | PASS | Identical preimage, successful dry runs,
matching postimage, and successful object compilation. |

**9.3 Record:** No exception is needed. The patch qualifies under the
ordinary data-integrity criterion.

**9.4 Record:** Backport the upstream change as written to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by exact subject on `origin/master` after local
`master` returned no match. `git show` confirmed its identity, full
body, authorship, and four trailers. |
| 2 | Compared the supplied blob IDs and inspected the commit diff,
numstat, and whitespace check. Confirmed one added `clear_bit()` and no
other edits. |
| 3 | Ran line-limited blame on cache setup, cache lookup, teardown, and
power-off. Inspected the historical source and the `00a8cdb84fcb6` diff.
`merge-base --is-ancestor` checks bounded both introductions by release
and confirmed both ancestors of `HEAD`. Path-limited file, author, and
function-history searches established the surrounding changes. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read all three messages.
Direct browser opens failed, and one raw `linux-block` URL returned 403.
The `b4` mbox and the working lore `/all/` raw endpoint supplied the
original test and review. Searched the general and stable archives and
inspected the related throttling patch and broader search hits. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to trace
both setup callers, ordinary write completion, page insertion, power-off
teardown, and final device release. Checked `queue_wc_show()` and
`blk_queue_write_cache()` to verify the write-through advertisement. |
| 6 | Checked the Git tag, `HEAD`, Makefile version, file hashes, flag
references, clean application to worktree and index, and the patched
temporary object build. **Unverified locally:** runtime power-cycle
behavior on a booted v7.3.6 kernel. |
| 7 | Read `MAINTAINERS`, the driver Kconfig and documentation, and the
most recent 20 driver-directory commits. An initial documentation-path
lookup missed; the relevant documentation is
`Documentation/block/null_blk.rst`. |
| 8 | Checked configfs attribute permissions and default ownership,
cache-size validation, the new-page write path, and the separate
teardown of cache and backing data. Cross-checked the failure against
the author’s test. Deployment frequency remains unknown. |
| 9 | Compared the verified behavior, diff scope, test evidence, and
local application results against `Documentation/process/stable-kernel-
rules.rst`. |

**YES**

 drivers/block/null_blk/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index 6beb1f5b71acc..ec0d7ba4d9387 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1976,6 +1976,7 @@ static int null_add_dev(struct nullb_device *dev)
 	rv = null_validate_conf(dev);
 	if (rv)
 		return rv;
+	clear_bit(NULLB_DEV_FL_CACHE, &dev->flags);
 
 	nullb = kzalloc_node(sizeof(*nullb), GFP_KERNEL, dev->home_node);
 	if (!nullb) {
-- 
2.53.0

