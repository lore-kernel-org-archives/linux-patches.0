Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874298;
	b=EUzIQHZX6iRBlMnMlrYOPLrbtuhpJnsGHcKVN+uVu42AmCPi5ULsLORUcBQ+lAppVEZJ
	 andVL2tuvRw1+IW0sz8WnlPMt6JgX/56KfFPyzURrDdSBttO506FexdaiTvE7isZ6sWcD
	 3MTC/0oHv+9aoODdI6kIAUqnCzjUclqYwsXN+M964nHthz6+lUuOljzxFv+9GJGKppLXJ
	 12Oy9X0+ZApCfzyJObyIL03VU8xdqQJ4FmMXanZFCz+tb0HOjMrSlXj6zacz+Rao/0q+M
	 Z0wHRJIGJKRKoQa3a1CP0bgMd6gpdmpABlAO4Nu8tmR25rLmHwCkvHNqFVQxH003J4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=eoevtOe4A9qnQ+Z0eU7PcPaE4yP2AJTrzi4Xvw7Efko=;
	b=PqLxn2fiPjdQoDLfkM6xk01/nKDEzk0RYDUs0HXAYM6oCi24rFUtC5juxYkn3uPDPk6h
	 wTj01Q9C08tsPSe968xkmz/fGArMklb2Vr5rD1nc8Xxjkjgp/G+F92aL9YyLKtCjMhvzv
	 35fmOMDpbI9dgaVP1AfoacG+6+v7ZKLdjLKgQe8XPbFG+bT4vSIWxu5KvZWVnJvk1bvx9
	 z95Sv5ivJGgJqYKQO/eTdObus3KmhvBmkZ11iGDjrs1RAwxML0qlPmd1uwp618FBVDa55
	 UfYdcmi9HmTU8YmH0PhXMaiOPAGtkhu/uOZfHWhUs24Rj3WDu+BxnFldXkGBsjSTZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig9imo2v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A316104171;
	Mon, 21 Dec 2026 17:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig9imo2v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464B21F008B3;
	Mon, 21 Dec 2026 17:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874298;
	bh=eoevtOe4A9qnQ+Z0eU7PcPaE4yP2AJTrzi4Xvw7Efko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ig9imo2vMZC7o93Bk6ClLkKPiZhpWMDz+3BHlOlYx06rA2VxZtubNSDjpkxUsu6ml
	 d1DEI/OXVqVrh7jeoOjDgG/9vdE0kM5dzQSjARV2wrR4OiIsiKLWh/G7J9EZtnKBZV
	 nHmfTxVjp51eawR3oeoGSTyhBxF5SFDZUjWag2iPJBD/+NuQ24WjdFC1PzrPT/VZo6
	 RpWbvG6LZ8UXKtHbyZssT8lmTIuDoj2T/30pyD0raTKB3fnB0ecF00kbO0dObDAXb3
	 hDaGZKkdASLxvrFZdm3SxHVsFHXORTo7kT2WtUtufaoXH1bEZQhIT6NDK4MDI/Difd
	 jhvhW4OBeLN1g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Guo Zihao <guozh23@xiaopeng.com>,
	Liu Chao <liuc63@xiaopeng.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	awalls@md.metrocast.net,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] media: cx18: clamp bytesused in the single buffer MDL path
Date: Mon, 21 Dec 2026 11:58:22 -0500
Message-ID: <20261221171316.1184659-587-sashal@kernel.org>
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

From: Guo Zihao <guozh23@xiaopeng.com>

[ Upstream commit a9765e3e1dfab45718f5014e2d9ce96d4070f0ca ]

cx18_mdl_update_bufs_for_cpu() copies mdl->bytesused straight into the
buffer when the MDL holds a single buffer:

        if (list_is_singular(&mdl->buf_list)) {
                buf = list_first_entry(&mdl->buf_list, struct cx18_buffer,
                                       list);
                buf->bytesused = mdl->bytesused;

The value originates from the firmware. cx18_queue_get_mdl() receives it
as its bytesused argument and stores it in ret->bytesused; the mailbox
handler calls it as cx18_queue_get_mdl(s, id, mdl_ack->data_used), so
data_used from the firmware ACK is what ends up in the buffer. Firmware
that reports more than the buffer holds leaves bytesused above
s->buf_size, and two paths then use it as a bound over a buffer of that
size.

cx18_buf_swap() walks the buffer in 32 bit words up to bytesused and
byteswaps them in place:

        for (i = 0; i < buf->bytesused; i += 4)
                swab32s((u32 *)(buf->buf + i));

That writes past the end of buf->buf. The call comes from
cx18_mdl_swap() for MPG streams when CX18_F_M_NEED_SWAP is set, which
cx18_queue_get_mdl() does for every type except TS.

cx18_copy_buf_to_user() computes the remaining length the same way:

        size_t len = buf->bytesused - buf->readpos;

and copies it to userspace. Here len is capped at the count the reader
asked for, so the read is bounded by the read() size, but it still
starts from a bytesused that reaches past the buffer.

The multi buffer path already guards this: _cx18_mdl_update_bufs_for_cpu()
clamps each buffer to s->buf_size before assigning. Apply the same clamp
in the single buffer case.

The single buffer path is the common one here, not a corner case:
cx18_stream_init() sets bufs_per_mdl to 1, so list_is_singular() is
normally true.

No Fixes tag. Both paths were introduced together with the driver
(1c1e45d17b66, "V4L/DVB (7786): cx18: new driver for the Conexant
CX23418 MPEG"), and the clamp in the multi buffer path was added later,
leaving this one behind.

Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Assisted-by: LLM
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a9765e3e1dfa` to the checked-out v7.3.6 tree.** Its cx18
driver trusts a firmware-reported length that can exceed the allocated
capture buffer. The MPEG byte-swap then writes beyond that buffer, and
the capture read path can use an out-of-bounds source range. The patch
applies cleanly, the patched queue object compiles, and ten isolated
tests of the patched length handling passed. A failure on physical
hardware remains unverified.

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `media: cx18`. Action `clamp`. The patch
  limits the used length of a single-buffer memory descriptor list (MDL)
  to the capacity of its buffer.
- **1.2 Record:** The complete trailers are `Reviewed-by: Liu Chao
  <liuc63@xiaopeng.com>`, `Assisted-by: LLM`, `Signed-off-by: Guo Zihao
  <guozh23@xiaopeng.com>`, and `Signed-off-by: Hans Verkuil
  <hverkuil+cisco@kernel.org>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The author describes two consequences of an oversized
  firmware DMA-completion count: an in-place write beyond the buffer and
  a possible over-read during a copy to userspace. The message supplies
  code analysis and identifies the original driver commit. It gives no
  hardware incident, crash trace, reproducer, or affected release
  number. Its account of when the two MDL paths appeared is corrected in
  Phase 3.
- **1.4 Record:** This is an explicit memory-safety fix. The subject
  names the bounds check, and the body identifies the operations that
  need it. [Original v2 submission](https://lore.kernel.org/linux-
  media/20260922075327.1325788-1-guozh23@xiaopeng.com/)

### Phase 2 · Diff analysis

- **2.1 Record:** One hunk changes `cx18_mdl_update_bufs_for_cpu()` in
  `drivers/media/pci/cx18/cx18-queue.c`, with four insertions and one
  deletion.
- **2.2 Record:** On normal DMA completion, the single-buffer branch
  previously copied `mdl->bytesused` directly to `buf->bytesused`. The
  new branch assigns `s->buf_size` when the report exceeds capacity and
  preserves the reported value otherwise. It then resets the read
  position and synchronizes the DMA buffer for CPU access as before.
- **2.3 Record:** The bug is a missing source-buffer bounds check. The
  driver allocates and DMA-maps `s->buf_size` bytes. The MPEG byte-swap
  uses `buf->bytesused` as its loop bound. The copy to userspace limits
  the transfer to the reader’s requested count, but that limit alone
  does not establish how many bytes are available in the source buffer.
  [Allocation and DMA mapping](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-queue.c:374) · [Byte-
  swap](/home/sasha/linux-cve/drivers/media/pci/cx18/cx18-queue.c:17) ·
  [Read length](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-fileops.c:259)
- **2.4 Record:** The comparison uses the actual allocation size and
  matches the per-buffer bound already enforced by the multi-buffer
  helper. Zero, partial, and exactly full completions retain their
  values. Regression risk is low. One scope limitation matters:
  `mdl->bytesused` still carries the reported total for queue
  accounting. The verified protection is the bound on `buf->bytesused`.
  [Queue accounting](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-queue.c:66)

### Phase 3 · Git history

- **3.1 Record:** Blame attributes both the unchecked single-buffer
  assignment and the bounded multi-buffer loop to `52fcb3ecc670`, which
  introduced the MDL layer. Ancestry places it after v2.6.32 and in
  v2.6.33-rc1, making **v2.6.33** the first final release with these
  paths. `ad689d54f979` subsequently combined length handling with DMA
  synchronization.
- **3.2 Record:** There is no `Fixes` tag. I checked the body’s
  reference separately. `1c1e45d17b66` introduced cx18 and already had a
  direct length assignment in `cx18_queue_find_buf()`. The specific MDL
  branches under review arrived together in `52fcb3ecc670`, including
  the multi-buffer clamp. All three historical commits are ancestors of
  the local `HEAD`.
- **3.3 Record:** Local queue-file history includes `23b53639a793` for
  DMA-map error handling and `69050f8d6d07` for an allocation-helper
  conversion. Neither supplies a prerequisite for this comparison. The
  submission is a standalone patch.
- **3.4 Record:** Guo Zihao authored the candidate and a contemporary
  bounds fix for the separate saa7146 driver, `07a721fe202f`. The path-
  limited author history returned only this candidate for cx18.
  `MAINTAINERS` lists Andy Walls for cx18. [cx18 maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:7025)
- **3.5 Record:** No prerequisite was identified. Both fields, the
  single-buffer branch, and its bounded sibling exist locally. The
  entire target file matches the upstream parent byte for byte.

### Phase 4 · Mailing-list research

- **4.1 Record:** `b4 dig` matched the September 22 v2 by patch ID. I
  also retrieved the September 18 v1. Both submissions and the commit
  have patch ID `af6bd370764983683c5343f33676f2e86ee9893f`. V2 added the
  cx18 maintainer to the recipients, documented the byte-swap write and
  the read-count limit, and added the assistance trailer. Each retrieved
  thread contained only its submission. I found no public objection,
  reviewer-requested change, or stable nomination in either thread.
  [v1](https://lore.kernel.org/linux-
  media/20260918065149.2232468-1-guozh23@xiaopeng.com/) ·
  [v2](https://lore.kernel.org/linux-
  media/20260922075327.1325788-1-guozh23@xiaopeng.com/)
- **4.2 Record:** V2 was addressed to Andy Walls and copied Mauro
  Carvalho Chehab, Hans Verkuil, Liu Chao, `linux-media`, and `linux-
  kernel`. Liu Chao is the credited reviewer. Hans Verkuil committed and
  signed off the change. The recipient list establishes that Andy Walls
  was included, without establishing a review from him. [V2 message
  headers](https://lists.openwall.net/linux-kernel/2026/09/22/934)
- **4.3 Record:** Neither the commit nor the retrieved submissions
  identifies a separate bug report, sanitizer finding, affected user
  count, or hardware observation. The available evidence for impact is
  the driver code.
- **4.4 Record:** The media-archive query returned v1 and v2 of the same
  single patch. I found no companion patch or later revision required by
  the fix.
- **4.5 Record:** The stable-archive searches yielded no relevant
  discussion, nomination, or technical objection. Exact-subject requests
  returned HTTP 404. A broader archive query succeeded, and filtering
  its 797 results found no matching subject or reference to the affected
  helper. This establishes what the search found, without ruling out
  differently worded discussion.

### Phase 5 · Code semantics

- **5.1 Record:** `cx18_mdl_update_bufs_for_cpu()` is the only modified
  function.
- **5.2 Record:** Its sole direct caller is `cx18_queue_get_mdl()`,
  after it finds the completed MDL. The caller of `cx18_queue_get_mdl()`
  is `epu_dma_done()`, which passes `mdl_ack->data_used`. The IRQ-side
  code reads the acknowledgement from encoder memory, and the completion
  processing runs in workqueue context. [Acknowledgement
  read](/home/sasha/linux-cve/drivers/media/pci/cx18/cx18-mailbox.c:435)
  · [Completion handler](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-mailbox.c:284) · [Length
  assignment](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-queue.c:177)
- **5.3 Record:** The single-buffer branch uses `list_is_singular()`,
  `list_first_entry()`, and `cx18_buf_sync_for_cpu()`. The latter passes
  `s->buf_size` to `dma_sync_single_for_cpu()`. The other branch calls
  `_cx18_mdl_update_bufs_for_cpu()`, which distributes the total across
  buffers and caps each one. [DMA sync](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-queue.h:15) · [Multi-buffer
  distribution](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-queue.c:89)
- **5.4 Record:** I traced the V4L2 read operation through
  `cx18_v4l2_read()`, `cx18_read_pos()`, and `cx18_read()`. For a
  flagged MPEG completion, `cx18_get_mdl()` calls `cx18_mdl_swap()`,
  which reaches `cx18_buf_swap()`. The copy proceeds through
  `cx18_copy_mdl_to_user()` and `cx18_copy_buf_to_user()`. A reader with
  device access can reach these consumers. The length comes from
  firmware. [Read entry](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-fileops.c:571) · [MPEG
  dispatch](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-fileops.c:200) · [Copy to
  userspace](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-fileops.c:351)
- **5.5 Record:** The multi-buffer helper provides the direct comparison
  for the fix. The DVB and ALSA delivery paths also pass
  `buf->bytesused` to their consumers, so bounding the value at
  assignment benefits more than the MPEG read path. [DVB
  delivery](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-mailbox.c:132) · [ALSA
  delivery](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-mailbox.c:215)

### Phase 6 · Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. The unchecked assignment is
  present at line 117, and the cx18 working files match `HEAD`. [Local
  assignment](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-queue.c:117)
- **6.2 Record:** `git apply --check --index` passed for the upstream
  diff. The local file and upstream preimage share blob `04d6828f0259`.
  The patched queue object compiled against this checkout. No backport
  adjustment is needed.
- **6.3 Record:** The local source still has the direct assignment.
  Path-limited history found no equivalent fix. The local VBI tail-scan
  fix `bf533acaaa7d` changes a different file and does not bound this
  assignment.

### Phase 7 · Subsystem context

- **7.1 Record:** **PERIPHERAL** in reach. This is the cx18 PCI media
  driver for Conexant CX23418 capture hardware, including the Hauppauge
  HVR-1600. The relevant configuration is `CONFIG_VIDEO_CX18`. [Driver
  Kconfig](/home/sasha/linux-cve/drivers/media/pci/cx18/Kconfig:2)
- **7.2 Record:** The driver receives ongoing maintenance. The local
  20-entry directory history includes PCI probe-failure handling, a VBI
  tail-scan correction, and DMA-map error handling. Blame shows the
  assignment under review survived those changes.

### Phase 8 · Impact and risk

- **8.1 Record:** Exposure is driver- and hardware-specific. This
  checkout’s current `.config` disables media support. The v7.3.6 source
  still ships the affected driver for configurations that enable it.
- **8.2 Record:** The required condition is a matched single-buffer
  completion whose firmware-reported length exceeds the allocation. One
  buffer per MDL is the default, and MPEG uses that configuration. The
  frequency of oversized firmware reports is unknown. I found no
  evidence that an ordinary reader can choose the firmware count.
  [Stream initialization](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-streams.c:251) · [Stream
  configuration](/home/sasha/linux-
  cve/drivers/media/pci/cx18/cx18-streams.c:736)
- **8.3 Record:** **CRITICAL consequence if triggered:** the MPEG swap
  can modify kernel memory past the capture buffer. The read path can
  also attempt to copy beyond the allocation, with possible disclosure.
  A crash, disclosure, or corruption incident on a deployed device was
  not verified.
- **8.4 Record:** **High benefit for affected devices, low regression
  risk.** The change prevents an out-of-bounds operation at the shared
  per-buffer assignment. It preserves valid lengths, adds no locking or
  allocation, and passed both a clean-application check and focused
  boundary tests.

### Phase 9 · Stable decision

- **9.1 Record:** The local unsafe assignment, verified write and read
  consumers, matching sibling bound, review, clean application, and
  focused tests favor backporting. The limits are narrow hardware
  exposure, unknown trigger frequency, and absence of hardware testing.
  The patch addresses per-buffer access while leaving aggregate MDL
  accounting outside its scope.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matches allocation capacity and
sibling behavior. Patched object compiled. Ten isolated cases passed
with DMA sync stubbed. |
| Fixes a real user-affecting bug | PASS | Firmware length reaches a
kernel buffer operation on the capture read path. |
| Important issue | PASS | An oversized report can cause an out-of-
bounds kernel write and a possible over-read. |
| Small and contained | PASS | One function, one file, four insertions
and one deletion. |
| No new feature or API | PASS | Only the internal per-buffer length
assignment changes. |
| Applies to this tree | PASS | Identical preimage and successful `git
apply --check --index`. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  memory-safety fix.
- **9.4 Record:** The technical evidence supports taking the upstream
  change verbatim for the checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by exact subject in path-limited upstream
history. Read `git show` and parsed all four trailers with `git
interpret-trailers --parse`. |
| 2 | Compared the old and new blobs, checked the commit’s numstat, and
read the allocation, DMA mapping, queue accounting, swap, and user-copy
code. Confirmed one hunk and the two distinct bounds involved. |
| 3 | Blamed the changed lines, inspected the original driver and both
MDL-history commits, checked release and local ancestry with `git merge-
base --is-ancestor`, and examined path-limited file, author, and helper
history. Confirmed the introduction in `52fcb3ecc670` and corrected the
message’s chronology. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. The first lookup returned 503
and direct archive web queries were blocked. A retry by patch ID
recovered v2. Retrieved v1 separately, inspected both threads, and
compared all three patch IDs. Queried the media and stable archives
through `liblore`. No hardware report or stable-specific technical
discussion was verified. |
| 5 | Semcode was unavailable. Used `git grep` and direct source
inspection to trace the IRQ acknowledgement read, workqueue completion,
sole helper caller, DMA-sync callee, MPEG swap, V4L2 read, user copy,
and sibling delivery paths. |
| 6 | Checked `git describe`, the Makefile, working files, blob IDs,
path-limited history, and `git apply --check --index`. Built the patched
`cx18-queue.o` against this checkout in a temporary directory and
verified its object symbols. |
| 7 | Read the cx18 and media `MAINTAINERS` entries, driver Kconfig,
local `.config`, and 20 local directory-history entries. Confirmed the
hardware scope and maintenance activity. |
| 8 | Inspected stream initialization, MPEG buffer sizing, and MDL
configuration. Compiled the patched helpers into an isolated test using
kernel-tools list operations and a DMA-sync stub. Six single-buffer and
four two-buffer cases passed, covering zero, partial, full, and
oversized counts. Hardware behavior, incident frequency, and reader
control over the firmware count remain unverified. |
| 9 | Checked the local stable rules and upstream ancestry. The verdict
rests on the verified local memory-access bounds, clean applicability,
and focused tests. |

**YES**

 drivers/media/pci/cx18/cx18-queue.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/cx18/cx18-queue.c b/drivers/media/pci/cx18/cx18-queue.c
index 04d6828f02594..a973367d4cdec 100644
--- a/drivers/media/pci/cx18/cx18-queue.c
+++ b/drivers/media/pci/cx18/cx18-queue.c
@@ -114,7 +114,10 @@ static inline void cx18_mdl_update_bufs_for_cpu(struct cx18_stream *s,
 	if (list_is_singular(&mdl->buf_list)) {
 		buf = list_first_entry(&mdl->buf_list, struct cx18_buffer,
 				       list);
-		buf->bytesused = mdl->bytesused;
+		if (mdl->bytesused > s->buf_size)
+			buf->bytesused = s->buf_size;
+		else
+			buf->bytesused = mdl->bytesused;
 		buf->readpos = 0;
 		cx18_buf_sync_for_cpu(s, buf);
 	} else {
-- 
2.53.0

