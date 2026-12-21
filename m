Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874161;
	b=Qp5L3/sPjZ6pqZoOV7+TYQcJujte4MuxR5kolbDLj63co57TkDo4eZ/CqHxWQTU7WLku
	 UXcE2e0rLBd8hvF7RUqrq9jxuqt2L5GUBnQavm/uxDZ3sNO6Y3V0dountTW4LFJk+zIYa
	 jj0yfmXmMtcyOpEx9XjOKRxAHxywDjiDOawZN1pcZzC/JUqO3rjMfrOOkcaghDR05BKP8
	 f7SDW6A1dVG4PqaIbDc3SQExNZ6LCQ2Fr5deDl2FUOwUbcWpkDCVEZhsvQNOnSF0lbY5o
	 k4be/meJCnXzrGavpWm/zrc+1L9WEKwjQ9l+gA6ra7viNZGP6rjGaPvDweexX+JNPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=sc0wYZEdQAkVOx9ynLP6qbouqx4JWs2hmpopzxR/zBU=;
	b=y0zDEy2jLIPlsCm2ylQaUH78mjSp4jhUXOQvi8l24MYzlfd2nwLZOJ8Q4VS0N+okN5kS
	 d7nDJEGJBs7YA8RS3aGxx+AmWWZUnghlPIy3p7G453zVtWIAkq0texd3xlga+oVjGgCdv
	 SazIXVvJ0Q4SebeOQe1lramKB1aLngNC5kFwe5I4kCfGiWOZdzOLkBD2ORHR4lIC280xB
	 rgR4CYnzpqrtlFtgEbo3wCBloV1fsyCOd1vKJakgInBiUpXFbf5yh6q0VakRppH09VGft
	 kH4Owgshx4dwyIrlOD3YB10TCQaRDw9u0nq4FApj5crxgwndzgTAJ9c6qehMT6Rq4tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDRhB8W7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7ED606CBBC;
	Mon, 21 Dec 2026 17:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDRhB8W7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E701F000D9;
	Mon, 21 Dec 2026 17:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874161;
	bh=sc0wYZEdQAkVOx9ynLP6qbouqx4JWs2hmpopzxR/zBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gDRhB8W70YZ8F3rfyC+JbtcWCYfFcONEBHKhbqY5NLM6LdZE/sGxiD/nz8vSRHMdS
	 YA/QJhDjX4OMFkgsHnzeolsk5QcFb5ef5v8Pv5/Ee53Cq9mlaxQthm6r4juFCN3jOE
	 UTr4I0mqmpvdA76DIeOCtkU9c83d2msX4J4P0uVYoowCQ4KIdKkUeNs+Z4rurcfFaT
	 kSFsDna/RPgecBAJil2KDZ3hT0DFSXkgTYPpK9X/iI7RtsocbwwDtJswQDO66/Ujlu
	 aALNH+j4W/JG+0kLnv1+kAxwTsGrklfEEIXtsfWiUQEYAhbNE3XxVxiC16K/IXKmyy
	 rViDIMEWGf94w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	syzbot+7134530b25073b4ef373@syzkaller.appspotmail.com,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rihyeon Kim <rihyeon8648@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] PCI/sysfs: Reject unaligned resource I/O port accesses
Date: Mon, 21 Dec 2026 11:57:07 -0500
Message-ID: <20261221171316.1184659-512-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Deepanshu Kartikey <kartikey406@gmail.com>

[ Upstream commit c6479aac4f877d2c64b0eb3553ddd529423a9074 ]

pci_resource_io() validates that off+count stays within the BAR's range but
never checks that the resulting port is aligned to the access size. A
pwrite64()/pread64() on a resourceN file with an odd offset and count=2 or
count=4 reaches outw()/outl() with a misaligned address. On arm64 this
becomes a store/load to a Device-memory mapping (PCI_IOBASE + port), which
architecturally requires natural alignment, causing an alignment fault and
kernel oops.

Reject misaligned accesses before they reach the low-level accessor.

Reported-by: syzbot+7134530b25073b4ef373@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=7134530b25073b4ef373
Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Tested-by: Rihyeon Kim <rihyeon8648@gmail.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260809045946.15638-1-kartikey406@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The lore search for stable-list discussion timed out, so I'm writing up
with that check marked unverified.

## Analysis: PCI/sysfs: Reject unaligned resource I/O port accesses
(upstream c6479aac4f877)

### Phase 1: Commit message
- **1.1** Subsystem is `PCI/sysfs`. The verb is "Reject", which adds a
  missing input check. The commit stops unaligned 2- and 4-byte I/O port
  accesses through the `resourceN` sysfs files.
- **1.2** Tags:
  - Reported-by: syzbot+7134530b25073b4ef373, with a Closes: link to the
    syzkaller report. It is fuzzer-found.
  - Tested-by: Rihyeon Kim.
  - Acked-by: Manivannan Sadhasivam (PCI controller co-maintainer).
  - Applied by Bjorn Helgaas, the PCI maintainer.
  - Link: to the patch.msgid of the v1 submission.
  - No Fixes: or Cc: stable tag, which is expected for a commit that
    needs manual review.
- **1.3** The bug: `pci_resource_io()` checks that `off + count` stays
  inside the BAR, but it never checks that the port is aligned to the
  access size. `pread64()` or `pwrite64()` with an odd offset and
  `count` of 2 or 4 then calls `inw()/outw()/inl()/outl()` on a
  misaligned port. On arm64 that becomes an access to Device memory at
  `PCI_IOBASE + port`, which must be naturally aligned. The result is an
  alignment fault and a kernel oops.
- **1.4** This is an explicit crash fix, not a hidden one.

### Phase 2: Diff analysis
- **2.1** One file, `drivers/pci/pci-sysfs.c`, gains 3 lines in
  `pci_resource_io()`. It is a surgical, single-function change.
- **2.2** Before the change, any in-bounds offset with `count` of 1, 2
  or 4 went straight to the port accessor. After it, a port not aligned
  to `count` returns -EINVAL first.
- **2.3** The bug class is missing input validation that leads to an
  alignment fault and an oops.
- **2.4** The fix is obviously correct:
  - For `count` of 1, 2 or 4, `IS_ALIGNED(port, count)` is exactly the
    right check.
  - For any other `count`, the mask test is meaningless, but the
    `switch` already rejects those sizes with -EINVAL. Sashiko raised
    this point, and both the tester and Maciej Rozycki confirmed it
    makes no difference.
  - The only behaviour change is that unaligned multi-byte accesses now
    fail. On x86 those used to succeed, because unaligned `in`/`out`
    instructions are legal there. Such accesses are nonsensical for
    device registers, so the regression risk is negligible.

### Phase 3: Git history
- **3.1** Blame shows the bounds checks date from 8633328be2426 (Alex
  Williamson, 2010) and dca40b186b757 (2017). The bug has existed since
  the I/O BAR read/write support was added.
- **3.2** There is no Fixes: tag. The bug predates every active stable
  tree.
- **3.3** Recent file history includes 04fbecc947ec3 ("Only allow
  supported resource types in I/O and MMIO helpers"), which is already
  in this tree. Upstream, the only change to this file between v7.3 and
  c6479aac4f877 is c6479aac4f877 itself. The commit is standalone, not
  part of a series.
- **3.4** The author is an occasional syzbot-fix contributor. The commit
  went in through Bjorn's `pci/sysfs` branch.
- **3.5** No prerequisites. `IS_ALIGNED` is long-standing.

### Phase 4: Mailing list
- **4.1** `b4 dig` found `[PATCH] PCI: sysfs: Reject unaligned resource
  I/O port accesses` at 20260809045946.15638-1-kartikey406@gmail.com.
  The thread went as follows:
  - Sashiko flagged the non-power-of-two `count` point.
  - David Laight suggested putting per-case `& 1` / `& 3` checks in the
    switch instead, and the author sent a v2 along those lines.
  - Maciej Rozycki argued that v1 was clearer and correct.
  - Bjorn applied v1 to `pci/sysfs` for v7.4. The upstream diff matches
    v1.
  - There were no NAKs.
- **4.2** Bjorn Helgaas applied it, Manivannan Sadhasivam acked it, and
  both are PCI maintainers.
- **4.3** Rihyeon Kim tested it on v7.2-rc4 arm64 defconfig under QEMU,
  over every offset and width on an I/O BAR:
  - Unaligned 2- and 4-byte accesses went from an oops to -EINVAL, in
    both read and write directions.
  - Aligned accesses were unchanged.

  Rihyeon also noted that the read path has no lockdown check, so reads
still fault even when lockdown is at integrity level or above.
- **4.4** The patch is standalone. v2 was not applied.
- **4.5** A lore search for stable discussion timed out (UNVERIFIED).

### Phase 5: Code semantics
- **5.1/5.2** `pci_resource_io()` is called only from
  `pci_read_resource()` and `pci_write_resource()`. Those are the
  read/write handlers of the `resourceN` bin attributes, which are mode
  0600 (`pci-sysfs.c:1298`, `:1307`).
- **5.3** It calls `inb/inw/inl` and `outb/outw/outl`. On arm64,
  `_inw()` in `include/asm-generic/io.h:596` does
  `__raw_readw(PCI_IOBASE + addr)`, which is a Device-memory MMIO
  access.
- **5.4** The crash is reachable from userspace via `pread`/`pwrite` on
  `/sys/bus/pci/devices/*/resourceN` for any I/O BAR. It needs root, and
  syzbot reproduced it.
- **5.5** No sibling accessors with the same issue are in scope.

### Phase 6: The local tree
- **6.1** The tree is v7.3.6, and the buggy code is present at
  `drivers/pci/pci-sysfs.c:1195-1239`.
- **6.2** The local blob `1f21856aac8a7` is exactly the pre-image index
  in the upstream commit, and `git apply --check` succeeds. It applies
  cleanly.
- **6.3** No equivalent fix is already in the tree.

### Phase 7: Subsystem
PCI core sysfs is an important subsystem. Impact is limited to
architectures where port I/O is MMIO-backed with strict alignment
(arm64, and likely others using `PCI_IOBASE`) and that have I/O BARs.

### Phase 8: Impact and risk
- **Who is affected:** arm64 and similar platforms with PCI I/O BARs.
- **Trigger:** a root user, or a root-run tool or fuzzer, reads or
  writes a `resourceN` file with an unaligned offset. The read side
  bypasses lockdown.
- **Severity:** a kernel oops (alignment fault), which is HIGH.
- **Risk:** 3 lines of input validation, so very low.
- **Benefit vs risk:** moderate benefit for very low risk, a clearly
  favourable trade.

### Phase 9: Synthesis
- **For backporting:** syzbot-reproduced oops, tested on arm64, acked
  and applied by the PCI maintainers, 3 lines, applies cleanly, and the
  bug has existed since 2010.
- **Against:** the trigger needs root, and the affected architectures
  are a subset.
- **Stable rules:**
  1. Obviously correct and tested: PASS
  2. Fixes a real bug: PASS (syzbot)
  3. Important issue: PASS (oops)
  4. Small and contained: PASS (3 lines)
  5. No new features or APIs: PASS
  6. Applies to this tree: PASS (clean)

## Verification
- [Phase 1] Ran `git show c6479aac4f877`. The tags match the candidate:
  syzbot Reported-by and Closes, Tested-by, Acked-by, Bjorn's SoB.
- [Phase 2] The diff is +3 lines in `pci_resource_io()` only.
- [Phase 3] `git blame -L 1204,1213`: the bounds checks come from
  8633328be2426 (2010) and dca40b186b757 (2017), and 04fbecc947ec3 is
  present locally.
- [Phase 3] `git describe --contains`: the upstream commit is in
  v7.4-rc1 (pci-v7.4-changes).
- [Phase 4] `b4 dig -c` plus a saved mbox of 12 messages. I read
  Sashiko's comment, Rihyeon's test report, Laight's v2 suggestion,
  Maciej's support for v1, and Bjorn's "Applied to pci/sysfs for v7.4".
- [Phase 5] `_inw()` in `include/asm-generic/io.h:596` uses
  `__raw_readw(PCI_IOBASE + addr)`, and arm64 defines `PCI_IOBASE`.
- [Phase 5] The `resourceN` attributes are mode 0600, so the trigger
  needs root.
- [Phase 6] `git describe HEAD` gives v7.3.6. The local blob
  `1f21856aac8a7` equals the upstream pre-image, and `git apply --check`
  passes.
- UNVERIFIED: the lei search of lore for stable-list discussion and the
  v2 posting timed out.
- UNVERIFIED: I did not fetch the syzkaller report page itself. The
  crash details come from the commit message and the tester's arm64 QEMU
  reproduction.

This is a small, obviously correct fix for a syzbot-found kernel oops
whose bug is present in v7.3.6, and the patch applies cleanly.

**YES**

 drivers/pci/pci-sysfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
index 1965c02532db3..d337b9649f874 100644
--- a/drivers/pci/pci-sysfs.c
+++ b/drivers/pci/pci-sysfs.c
@@ -1212,6 +1212,9 @@ static ssize_t pci_resource_io(struct file *filp, struct kobject *kobj,
 	if (port + count - 1 > pci_resource_end(pdev, bar))
 		return -EINVAL;
 
+	if (!IS_ALIGNED(port, count))
+		return -EINVAL;
+
 	switch (count) {
 	case 1:
 		if (write)
-- 
2.53.0

