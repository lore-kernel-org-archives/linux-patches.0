Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874544;
	b=Ypzi4OUdnQfWgvIuih0vEIZKPBTx/uEVx7NvDQq3Btr5PjkQZeEXd0Es7FDtL2SlAcQN
	 BM84h0iyc4lqOM4l2YhW4+16zTvcCkLgBXyegQpd63MxDE3sRyxjEJmg+zrwULu4Q08BC
	 KuDz3qRsuuK3tHLFSB3RsC5zyKPBqhLk6Yv6IILm9kK89zeE8P/dDHwzCSn4IIyDTYl9M
	 YML/M3FZ3PPmglJsz1I42NQSOitASoNcLijhSyFqSXbFQQJucXixVTa5hy5hkNYiAXLGZ
	 tS6XCa2HVuGPGJ3yRabqtIeJKQ203FlLVEbth6Wx5lpPFdzN1V65t36feqdS8AQ6yFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DBhwGg2L2LWbFAvgQMIF6phce3iJVk9DZ3PhYoYDAqQ=;
	b=bsK++WKChKPJlF0FEReC3gLC+8CpbZzAWHwhpGryCAurlToQIi20ZLz7WGz4aOhdkMm1
	 J/1dYE+MPK+r1gY/DmLmMe0pDpTQGS9HTZon/gHmY2kCzxBQjKygTJxDIlDngnOj7vZlN
	 LTZnVi/v0zhtD2q8jR09zVjz2yFffMGO5aP1KXBDSuKZe6VYZEbaBUmTHK8hXWYZWsvt7
	 enBetYbBfP3qC2A16iVi7UGpRCCG/wnzQnT0jVUuO60WDHRWD0v4qFqjjEjjOB4UKxRYt
	 pSKo3CERD2cw06VgKIHaECSRYfciFDglU5CS29JtvuuV7lScptFw+bA3RWqahFLRAYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz8R8hvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A88F61273EB;
	Mon, 21 Dec 2026 17:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz8R8hvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0759F1F000D9;
	Mon, 21 Dec 2026 17:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874544;
	bh=DBhwGg2L2LWbFAvgQMIF6phce3iJVk9DZ3PhYoYDAqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bz8R8hvDIEyw/wJtn5bMwa4EnpKnPxgI/GnvyNrzwSzOmEQw/lVctbNrtgNl4QTVy
	 IYTnSWFw9YiL9Tn/gST9CUbQzRwAY5fpninru/ry31J/Rm9VHH0tj4cwZIWAKp3gBO
	 CGXCZs2q3pd8ruRFKFpFLcdn45MEMhxZs2Wvjqrp19ymHAmvZuh7r8kjVs6yPUtsxk
	 9HvFfYAGY38e8nKx1eKYO/OwwX/MxjI2oIJiLegY2L/zdmwZERfyblsVD7ZDkIThd1
	 qxLU7a2Hq/RT6+CnUDYQrpf9OorWZEkO0n0GAbBo19ZI1pEjelMIHGjKvIc4XQ/3tL
	 M6GncZIt64LDA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: zhang jiao <zhangjiao2@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	jasowang@redhat.com,
	virtualization@lists.linux-foundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] virtio_ring: Initialize id field in packed indirect descriptors
Date: Mon, 21 Dec 2026 12:00:42 -0500
Message-ID: <20261221171316.1184659-727-sashal@kernel.org>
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

From: zhang jiao <zhangjiao2@cmss.chinamobile.com>

[ Upstream commit 92368f4fb8ff40b87faa4acf1775720ffaf5749d ]

The virtqueue_add_indirect_packed() function fills an indirect
descriptor table with addr, len, and flags for each entry, but does
not initialize the id field of struct vring_packed_desc. The table is
allocated via kmalloc() (not kzalloc) and then DMA-mapped with
DMA_TO_DEVICE, making the uninitialized 2-byte id field of each
descriptor readable by the device.

This leaks kernel heap memory to the device for every packed indirect
descriptor entry. A malicious or compromised device could extract heap
contents by reading the id fields from the DMA-mapped indirect
descriptor tables. This affects all virtio devices that use packed
virtqueues with indirect descriptors, which is the common configuration
for modern virtio devices.

Fix this by explicitly initializing desc[i].id to zero in the
descriptor filling loop. The id field is unused in indirect descriptor
table entries per the virtio specification (only the head descriptor in
the main ring uses id for buffer identification), so setting it to zero
is semantically correct.

This matches the split ring path where all four fields of struct
vring_desc (addr, len, flags, next) are explicitly written in
virtqueue_add_desc_split().

Signed-off-by: zhang jiao <zhangjiao2@cmss.chinamobile.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261029072511.851-1-zhangjiao2@cmss.chinamobile.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `92368f4fb8ff` to the checked-out v7.3.6 tree.** The local
driver can expose two bytes of kernel heap data per packed indirect
descriptor. The patch initializes those bytes before the device can read
the table. It applies cleanly, the patched driver object builds, and a
focused test passed for every entry in a mixed input/output table.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `virtio_ring` is the subsystem. The action is
*Initialize*. The commit initializes the ID field in each packed
indirect descriptor. |
| 1.2 Tags | `Signed-off-by: zhang jiao
<zhangjiao2@cmss.chinamobile.com>`, `Signed-off-by: Michael S. Tsirkin
<mst@redhat.com>`, and `Message-ID:
<20261029072511.851-1-zhangjiao2@cmss.chinamobile.com>`. There are no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`,
or stable `Cc` trailers. |
| 1.3 Body | The author describes an information disclosure. The driver
allocates an indirect table with `kmalloc()`, writes three of the four
descriptor fields, and makes the full table readable by the device. The
message gives no affected release, observed incident, or sanitizer
trace. Its claim about how common this configuration is remains
unverified. |
| 1.4 Hidden fix | The subject sounds like routine initialization, but
the omitted field crosses the kernel-to-device boundary. That makes this
a confidentiality fix. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/virtio/virtio_ring.c`. One hunk in
`virtqueue_add_indirect_packed()`, with five additions and zero
deletions. Four lines are a comment. |
| 2.2 Before and after | On the normal submission path, the loop wrote
`flags`, `addr`, and `len` for each scatterlist entry. The patch adds
`desc[i].id = 0` in that same loop, before `vring_map_single()` exposes
the table. This covers both device-readable and device-writable payload
entries because the descriptor table itself is device-readable in both
cases. |
| 2.3 Mechanism | `id` is `__le16`. The driver publishes `total_sg *
sizeof(struct vring_packed_desc)` bytes, which includes every ID.
Without guaranteed allocation zeroing, those two bytes per entry can
retain prior heap contents. |
| 2.4 Quality | Zero is valid on either endianness. The Virtio
specification reserves Buffer ID inside the indirect table and directs
the device to ignore it. The driver separately writes the meaningful ID
into the main-ring descriptor. The fix adds one store per entry and
changes no layout, locking, error handling, or completion logic. [Virtio
1.3, §2.8.7](https://docs.oasis-
open.org/virtio/virtio/v1.3/virtio-v1.3.html) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | Blame and the original diff identify `1ce9e6055fa0`,
“virtio_ring: introduce packed ring support.” Its original allocator
used `kmalloc_array()` and its fill loop already omitted `id`. Ancestry
checks place the introduction in v5.0-rc1, after v4.20, and confirm it
is an ancestor of local `HEAD`. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. The introducing
commit was independently verified from its code. |
| 3.3 File history | `aaa789843a93` added private metadata for indirect
buffers. `f6a15d854986` added in-order support. `75d276e5bb68` fixed
stale flags after a failed packed add. The local successful indirect
path still omits the ID. |
| 3.4 Author | The path-limited history also shows zhang jiao’s
`302b49daf0c7` in `virtio_balloon`. The author is a prior contributor.
Michael S. Tsirkin, the committer and second signatory, is listed as a
Virtio core maintainer. |
| 3.5 Dependencies | The patch uses an existing field in an existing
loop. Function-name history also found an earlier allocation cleanup,
`df0bfe7501e9`, which fixes an error-path leak. The candidate applies
and compiles independently. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the patch ID. Its revision search
found one unnumbered v1. The thread contains the submission and one
reply from Tsirkin, who asked the author to use the proper list in
future. His reply raised no technical objection and made no testing
claim or stable nomination. [Submission](https://lore.kernel.org/all/202
61029072511.851-1-zhangjiao2@cmss.chinamobile.com/) · [Maintainer
reply](https://lore.kernel.org/all/20261102124927-mutt-send-email-
mst@kernel.org/) |
| 4.2 Recipients | The original recipients included Virtio maintainers
Eugenio Pérez, Michael S. Tsirkin, and Jason Wang, plus listed reviewer
Xuan Zhuo, Alexander Graf, `linux-kernel`, and `trivial`. The listed
Virtio mailing list, `virtualization@lists.linux.dev`, was absent.
Receipt does not establish review. |
| 4.3 Bug report | There is no linked or tagged external report. A lore
search for the function and “uninitialized” returned the submission and
reply. The number of users who experienced a disclosure is unknown. |
| 4.4 Series | The matching submission is a single patch. `b4` found no
companion patch or later revision. |
| 4.5 Stable discussion | Date-bounded searches by subject and bug
description found no stable-specific discussion. The direct stable
archive returned HTTP 403. The equivalent stable-filtered `b4` searches
returned no matches, while their unfiltered controls found the original
thread. This establishes only what those searches found. |

### Phase 5 — Call paths and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `virtqueue_add_indirect_packed()` is the sole
modified function. |
| 5.2 Callers | Both `virtqueue_add_packed()` and
`virtqueue_add_packed_in_order()` call it during buffer submission. Both
use `virtqueue_use_indirect()` to select the path. |
| 5.3 Callees | `alloc_indirect_packed()` allocates the table.
`vring_map_one_sg()` handles each payload segment. `vring_map_single()`
exposes the descriptor table using a DMA mapping or the physical-address
path. The driver then writes its address and length into the ring and
publishes the head flags after `virtio_wmb()`. |
| 5.4 Reachability | A concrete path is virtio-blk request dispatch →
`virtio_queue_rq()` → `virtblk_add_req()` → `virtqueue_add_sgs()` →
packed `.add` → the affected helper. `virtblk_add_req()` supplies both a
request header and a status entry. Ordinary permitted guest I/O can
therefore cause a qualifying submission. The device is the recipient of
the exposed bytes. [virtio-blk submission](/home/sasha/linux-
cve/drivers/block/virtio_blk.c:139) |
| 5.5 Siblings | Both direct packed submission paths explicitly write
their IDs. The split helper explicitly writes its fourth field, `next`.
The omission is specific to the packed indirect builder among those
paths. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The Makefile agrees. The local allocation, missing field
write, and full-table mapping are present. [Allocator and fill
loop](/home/sasha/linux-cve/drivers/virtio/virtio_ring.c:1501) |
| 6.2 Application | `git apply --check --verbose` succeeded with a four-
line offset. The full-context hunk also passed. The patch applied to a
temporary copy of the local source without editing the hunk, and the
patched `virtio_ring.o` built. |
| 6.3 Equivalent fixes | Direct inspection rules out an equivalent local
fix. The allocator does not request zeroing itself, and the loop still
publishes the table without writing `id`. Related unmap and stale-flag
fixes address different defects. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is shared Virtio queue code. Its
impact spans drivers using the affected queue configuration, including
virtio-blk. [Virtio core maintainers and scope](/home/sasha/linux-
cve/MAINTAINERS:28889) |
| 7.2 Activity | The latest 20 local `drivers/virtio/` commits include
fixes to reset, callback synchronization, interrupt handling, and
packed-ring submission. The subsystem is active. The introducing diff
independently establishes the age of this defect. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using packed virtqueues with indirect
descriptors enabled for that queue. The local code also requires queue
creation without a per-buffer context. |
| 8.2 Trigger | The local predicate requires more than one scatterlist
entry and a free ring slot. Successful table allocation and mapping then
reach publication. No race or error path is required. An unprivileged
guest process with ordinary I/O access can cause submission; direct
disclosure to that process was not established. [Selection
predicate](/home/sasha/linux-cve/drivers/virtio/virtio_ring.c:346) |
| 8.3 Severity | **CRITICAL under the requested information-disclosure
rubric.** A device can receive two stale kernel heap bytes per entry
when the allocation contains prior data. The code establishes the
exposure. The sensitivity of any particular bytes and any observed
exploitation remain unverified. |
| 8.4 Trade-off | **High benefit, very low regression risk.** The store
closes a repeatable disclosure at the point the driver constructs the
table. It writes a protocol-reserved field and preserves the main-ring
ID used for completion. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the locally present
disclosure, a normal I/O path, a specification-compatible fix, clean
application, and successful focused testing. The limits are the absence
of a live-device test, an independent incident report, and deployment
counts. The technical decision does not depend on those counts or on an
assumption that every allocation contains sensitive data.

**9.2 Record:** The six checks against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) are:

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The specification reserves
the field. The patched object built, and four synthetic cases exercised
the actual patched fill loop. |
| Fixes a real bug | **PASS** | The local driver includes the unwritten
IDs in the published table length. |
| Important issue | **PASS** | Kernel heap contents can cross a device
trust boundary. |
| Small and contained | **PASS** | One executable line and four comment
lines in one function. |
| No new feature or API | **PASS** | The patch initializes an existing
field without changing its layout or interface. |
| Applies to the local tree | **PASS** | Both applicability checks and
application to a copy of v7.3.6 succeeded. |

**9.3 Record:** No exception category is needed. The patch qualifies as
a security bug fix.

**9.4 Record:** Backport the upstream hunk to this checkout as written.

### Verification

- **Phase 1.** Located the upstream object by exact subject and file
  path. `git show` verified the author, committer, complete message,
  trailers, and diff. An ancestry check confirmed the object is in the
  local `origin/master` history.
- **Phase 2.** Compared the supplied preimage and postimage blobs. Read
  the local allocator, descriptor definition, submission loop, mapping
  length, and main-ring publication. Checked the reserved-ID rule
  against the [OASIS specification](https://docs.oasis-
  open.org/virtio/virtio/v1.3/virtio-v1.3.html). [Local descriptor
  definition](/home/sasha/linux-
  cve/include/uapi/linux/virtio_ring.h:236)
- **Phase 3.** Used line-limited blame, inspected the introducing diff,
  and checked ancestry against v4.20, v5.0-rc1, v5.0, and `HEAD`.
  Searched file, function, and author history with path limits. Compared
  the signatories with `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig` with the default, `-a`, `-w`, and `-m`
  modes. Read both messages from the matched mailbox. Direct web reads
  were unavailable, so the review findings come from the mailbox.
  Stable-list and unfiltered searches covered October 1 through November
  30, 2026.
- **Phase 5.** Semcode was unavailable. Source searches traced both
  packed callers, queue-layout dispatch, the indirect-selection
  predicate, virtio-blk submission, and block-layer dispatch. Inspected
  direct packed and split descriptor writers.
- **Phase 6.** Checked the release, relevant tracked files, local
  function, candidate-parent differences, and related fixes. Ran
  applicability checks with ordinary and expanded context. Built the
  patched source as an x86-64 kernel object in a temporary directory.
  The tracked driver source was clean afterward.
- **Phase 7.** Read the `VIRTIO CORE` maintainer entry and the latest 20
  path-limited subsystem commits.
- **Phase 8.** Checked queue creation, feature gates, free-slot and
  scatterlist conditions, allocation flags, and allocator zeroing
  policy. The local configuration enables virtio-blk and does not
  default to allocation zeroing. Actual boot settings and deployment
  prevalence are unverified.
- **Phase 9.** Checked the local stable rules. A focused test compiled
  the patched fill loop verbatim and exercised three synthetic entries
  with mixed directions across four mapping-mode combinations. Every ID
  became zero, and address, length, flags, and input-length accounting
  matched expectations. Mapping was mocked; live-device behavior was not
  tested.

**YES**

 drivers/virtio/virtio_ring.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index 122babb5b9868..f855b8d41575d 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -1575,6 +1575,11 @@ static int virtqueue_add_indirect_packed(struct vring_virtqueue *vq,
 						0 : VRING_DESC_F_WRITE);
 			desc[i].addr = cpu_to_le64(addr);
 			desc[i].len = cpu_to_le32(len);
+			/* The id field is unused in indirect descriptors but
+			 * must be initialized to prevent leaking kernel heap
+			 * memory to the device through the DMA-mapped table.
+			 */
+			desc[i].id = 0;
 
 			if (unlikely(vq->use_map_api)) {
 				extra[i].addr = premapped ? DMA_MAPPING_ERROR : addr;
-- 
2.53.0

