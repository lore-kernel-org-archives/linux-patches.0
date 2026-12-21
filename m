Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874890;
	b=5dUtmzbo9/veISfOi0LrrZNkoUTjsaAv+ARFGKZH/Is3wrMFswyh/5khsKU2W1Fg6SCY
	 xIHTpvX1G5im9kgMcTMYZwwWSbkukAbKZliJbZS/PKAtlDR9sObkW4feEH29VHlrUFvL+
	 x2DnNL5LfS5KY9hmAo2lm/MjxDYERn6jfxo8k8whUK7PeqU0mDvAi/lpI+zz7KEcAROcx
	 TIyzL+D0qG1+IrwLkC6wciyisFN9sdUYxzanqverP5S422csoPGq5k8BQ7gd+5qTrIFOB
	 UiC9pdYEL/d84pXUDR9n9ICwOd/dsMuYvST1j9c0gExFcZRwz6BX+pKmDzxyNuhU39A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Om8Kpzhy7hCtfbVZ8bxjIfrFcGU8cnIv/j37KGKxWng=;
	b=sG5iuG344XzuxOvHL39iuXGbhzXE7rK2lEp4TEZtGe1xHcNYNvK28A8so+ts+USQlafA
	 k2metaw+5wWgyKGotCkz9cLJJ4Zu53pWW0MWumMvQx91aOyLEjm6K3+BdsYR6OCwSjexv
	 3EQyH57JuCOOINfig1v/lUCOVftG3+H+l+oNkoDYLrlV5qKDCyuuUN0zBlI9jir7Vvk2M
	 3990StYIXWURcqjzypUO+qa2DkbdlPYbMaqvdPhh1IBb3pdKF9M+eXDty0kAoE1lbl1VF
	 qZGMnMw5bLUHfythYqq1rOZqMsaABIMeOwipPk3CUnRmtoMZssA8s4vrHiXShdGxNEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvLbjcNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF9E60C045A;
	Mon, 21 Dec 2026 17:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvLbjcNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8141F000DE;
	Mon, 21 Dec 2026 17:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874889;
	bh=Om8Kpzhy7hCtfbVZ8bxjIfrFcGU8cnIv/j37KGKxWng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PvLbjcNNv08RMtFMJa88R5hsKcrWbhV9DKzwo2DQi+KEbKE6xeR+zD5KL28Ha+wgQ
	 qELG2C3NQ3ArW8tREfVrZTMGY6q6Zm1sGIhD3Ao7Jl6b0A5SqCcUZgkAzzAMTBQMV2
	 lhVL4l+PbD5A/Qb6AIkrxo2D1sa1ZYwFFGca/VXoF8f0lEML0XD0aY3/INf1p3/8Z6
	 ioHfL1uU8BEzNmJWauuMNY57EujBVy+3yXb01+nryfW8y+TORnd66UABzZXggO36ao
	 zTvPsO+u4CBlR3Fc+fVMH3GUQ5Xg1igJVN6qlgSAX/rwRrrfTvONlZ1PG80TMWbeLU
	 mn8pPjYY6EQIA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: libertas_tf: validate firmware block extents
Date: Mon, 21 Dec 2026 12:03:55 -0500
Message-ID: <20261221171316.1184659-920-sashal@kernel.org>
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

[ Upstream commit f2e8260ad4093f9921b07686eb5cc027c38b1c7d ]

check_fwfile_format() reads each block header and trusts its data length
before proving that both fit in the firmware image. A truncated header or
oversized block can therefore pass malformed extents to the download path.

Require the remaining image to contain the complete header and payload
before accepting each block.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Link: https://patch.msgid.link/20260830124810.97223-1-pengpeng@iscas.ac.cn
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The firmware-block bounds check should be backported to this tree. It is
v7.3.6, the buggy parser is still the 2008 code, and the preimage blob
matches the patch, so the change applies as written.

`check_fwfile_format()` walks `lbtf_usb.bin` during USB probe and treats
each block header’s `datalength` as trustworthy. A short image reads
past the firmware buffer. A length that wraps a `u32` (`sizeof(struct
fwheader) + blksize` stored in a `u32`) spins forever in
`if_usb_probe()`. A last block whose length does not fit is still
accepted, and `if_usb_send_fw_pkt()` then `memcpy()`s that length out of
the image and into the 1574-byte `ep_out_buf`. The patch rejects a block
unless the remaining bytes hold both the 16-byte `struct fwheader` and
its payload, and returns failure before download.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [wifi: libertas_tf] [validate] [reject firmware
blocks whose header or payload extends past the image].

**Step 1.2.** The prepared commit message has `Signed-off-by: Pengpeng
Hou <pengpeng@iscas.ac.cn>`, `Link:
https://patch.msgid.link/20260830124810.97223-1-pengpeng@iscas.ac.cn`,
and `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. No
`Reported-by:`, `Tested-by:`, `Reviewed-by:`, or `Cc: stable`. The
mailing-list copy also has `Fixes: c305a19a0d0a ("libertas_tf: usb
specific functions")`.

**Step 1.3.** Record: [The checker reads a block header and trusts
`datalength` before proving the header and payload lie inside the image.
A truncated header or an oversized block is then handed to the download
path.] [Failure mode is malformed extents reaching
`if_usb_send_fw_pkt()`.] [No version range in the message.] [Root cause
is missing remaining-length checks in `check_fwfile_format()`.]

**Step 1.4.** Record: [This is an explicit bounds fix, not a cleanup
disguised as one.]

## Phase 2: Diff analysis

**Step 2.1.** Record:
[`drivers/net/wireless/marvell/libertas_tf/if_usb.c`, +9/−1, function
`check_fwfile_format()` only. Single-file surgical fix.]

**Step 2.2.** Record:
- Before the header load, `totlen - len < sizeof(*fwh)` breaks out and
  leaves `ret == 1` (failure). Previously the code cast `data` to
  `struct fwheader` and read `dnldcmd` and `datalength` with no
  remaining-length test.
- After those fields are read, `blksize > totlen - len - sizeof(*fwh)`
  likewise fails the image. Previously `FW_HAS_LAST_BLOCK` set `ret = 0`
  for any `datalength`, and `FW_HAS_DATA_TO_RECV` did `offset =
  sizeof(struct fwheader) + blksize` and advanced `data` and `len` with
  no cap.
- The `switch` and the caller in `if_usb_prog_firmware()` are unchanged.
  Nonzero still goes to `release_fw` and skips `if_usb_send_fw_pkt()`.

**Step 2.3.** Record: [Memory safety / logic. Out-of-bounds header read
on a short tail; `u32` truncation of `sizeof(header) + blksize` to 0
when `blksize == 0xfffffff0`, so `len` never reaches `totlen` and the
`do/while` never exits; last-block success with a payload that does not
fit, so the later `memcpy()` uses a bad length. The fix rejects those
extents before the download path.]

**Step 2.4.** Record: [Obviously correct for valid images: a real
block’s payload is copied from the file, so it already has to fit. Exact
fit still passes (`>` rather than `>=`). Failure still prints the
existing error and skips download. No API or locking change. Residual:
`if_usb_send_fw_pkt()` still copies `datalength` into `ep_out_buf` with
no `FW_MAX_DATA_BLK_SIZE` (600) cap. A block that fits in the file but
is larger than 1554 bytes (`1574 - 20`) can still overrun that buffer.
Mainline’s copy of this commit has the same scope.]

## Phase 3: Git history

**Step 3.1.** Record: [`git blame` attributes the checker body to
`c305a19a0d0a47` (`libertas_tf: usb specific functions`, 2008-08-22).
That commit is an ancestor of HEAD. The bug has been in this driver
since it was added.]

**Step 3.2.** Record: [The mailed patch’s `Fixes:` target is
`c305a19a0d0a47`, present here. `git show -s` matches the title. No
later commit in this file repairs the same checker.]

**Step 3.3.** Record: [Recent history of `if_usb.c` is endpoint lookup,
timer renames, and unrelated leak fixes. Nothing in that list is a
prerequisite. The subject is not `N/M`. Standalone.]

**Step 3.4.** Record: [`git log --author='Pengpeng Hou' --
drivers/net/wireless/marvell/libertas_tf/` is empty in this tree.
`MAINTAINERS` lists libertas_tf as Orphan, lists `linux-wireless` and
`libertas-dev`, and lists Johannes Berg as maintainer of 802.11. The
commit’s second SOB is his.]

**Step 3.5.** Record: [No prerequisite commit. `struct fwheader`,
`FW_HAS_DATA_TO_RECV`, and `FW_HAS_LAST_BLOCK` are already in
`if_usb.h`. The same missing checks exist in
`drivers/net/wireless/marvell/libertas/if_usb.c`; a separate libertas
patch was posted and is not required for this one.]

## Phase 4: Mailing list and external research

**Step 4.1.** Record: [Message-id
`20260830124810.97223-1-pengpeng@iscas.ac.cn` (30 Aug 2026), archived at
https://lists.openwall.net/linux-kernel/2026/08/30/383 and
https://patchew.org/linux/20260830124810.97223-1-pengpeng@iscas.ac.cn/.
Single revision, base `08dbfad3f5040f5bdb6c529da20d6d4e81fefd72`
(present in this tree). lore.kernel.org returned 403, so replies that
exist only there were not read. Openwall and patchew show the patch with
no replies. No NAK found. Syzbot CI
https://ci.syzbot.org/series/e6fc1ebc-accc-4dfc-9239-b44dd75bd7ee built
and booted the patched tree; the KASAN fuzz session was skipped.]

**Step 4.2.** Record: [To `linux-wireless@vger.kernel.org`. Cc
`libertas-dev@lists.infradead.org` and `linux-kernel@vger.kernel.org`.
Those are the lists in `MAINTAINERS`.]

**Step 4.3.** Record: [No `Reported-by` and no syzbot bug URL on this
patch. An earlier 25 Aug 2026 mail from Yang Zi,
https://lists.openwall.net/linux-kernel/2026/08/25/706, describes
`if_usb_send_fw_pkt()` copying `hdr.datalength` into the 1574-byte
`ep_out_buf` and calls that a slab-out-of-bounds write. That mail
contains no pasted KASAN splat and no syzbot id. Its patch was a
different, larger change and is not this commit.]

**Step 4.4.** Record: [This submission is one patch. A sibling, `wifi:
libertas: validate firmware block extents` (`20260830140420.26399-1`),
touches the other driver. Current mainline `if_usb.c` contains these two
checks and does not add an `FW_MAX_DATA_BLK_SIZE` cap in the sender.]

**Step 4.5.** Record: [No stable-list discussion was retrieved.
lore.kernel.org stable search was not available (403). Absence of a
stable tag was not treated as a reason to reject.]

## Phase 5: Code semantic analysis

No semantic-code index is available in this session. Call sites were
taken from `git grep` and the file.

**Step 5.1.** Record: [`check_fwfile_format()` only.]

**Step 5.2.** Record: [One caller, `if_usb_prog_firmware()`, after
`request_firmware()`. That function is `if_usb_ops.hw_prog_firmware`.
`lbtf_add_card()` calls it directly from `if_usb_probe()`. Probe matches
USB `1286:2001` and `05a3:8388`. This is process context on the USB
probe path, not a packet hot path.]

**Step 5.3.** Record: [The checker only reads the image and may
`pr_err`. On success, `if_usb_prog_firmware()` reaches
`if_usb_send_fw_pkt()`, which `memcpy()`s `sizeof(struct fwheader)` and
then `le32_to_cpu(fwdata->hdr.datalength)` bytes from the image into
`ep_out_buf` (`MRVDRV_ETH_TX_PACKET_BUFFER_SIZE` = `ETH_FRAME_LEN +
sizeof(struct txpd) + EXTRA_LEN` = 1574). `usb_tx_block()` then submits
that buffer; the copy happens first. `if_usb_send_fw_pkt()` is also
called again from `if_usb_receive_fwload()`.]

**Step 5.4.** Record: [Plug-in or boot with a matching USB device loads
`lbtf_fw_name` (default `lbtf_usb.bin`, module param mode `0644`) and
runs the checker before any firmware command is sent. A bad image is
enough; no scan or data-path packet is required. Whether an unprivileged
user can replace that file on a given distro was not verified. The
default path is root-owned firmware plus a root-writable parameter.]

**Step 5.5.** Record: [`drivers/net/wireless/marvell/libertas/if_usb.c`
still has the unchecked loop. `FW_MAX_DATA_BLK_SIZE` is defined in
`libertas_tf/if_usb.h` and is not used by the checker or the sender in
this tree.]

## Phase 6: This tree

**Step 6.1.** Record: [`git describe HEAD` is `v7.3.6`
(`VERSION`/`PATCHLEVEL`/`SUBLEVEL` = 7.3.6, tagged 2026-11-23).
`check_fwfile_format()` at
`drivers/net/wireless/marvell/libertas_tf/if_usb.c:762` is the pre-patch
loop. The bug dates to v2.6.28-era commit `c305a19a0d0a47`.]

**Step 6.2.** Record: [Clean apply. `git rev-parse
HEAD:drivers/net/wireless/marvell/libertas_tf/if_usb.c` is
`b85c6d783bf7b282ca27f8ff5061dfa6f437dd70`, the same prefix as the patch
index `b85c6d783bf7b`. The surrounding lines match the hunk context.]

**Step 6.3.** Record: [`git log --grep='firmware block' --
drivers/net/wireless/marvell/` found nothing. No other fix for this
checker is in this tree. Raw mainline `if_usb.c` already contains both
new checks.]

## Phase 7: Subsystem

**Step 7.1.** Record: [Wi-Fi USB driver,
`drivers/net/wireless/marvell/libertas_tf/`. Criticality: PERIPHERAL.
In-tree defconfigs that set `LIBERTAS_THINFIRM_USB`:
`arch/arm/configs/sama5_defconfig` only. Kconfig is `Marvell Libertas
8388 USB` with thin firmware, depending on `MAC80211` and `USB`.]

**Step 7.2.** Record: [The file is quiet. The checker itself is
unchanged since 2008; later commits are tree-wide timer/allocator sweeps
and small driver fixes. The bug is old, not a regression from a recent
refactor.]

## Phase 8: Impact and risk

**Step 8.1.** Record: [Driver-specific and config-specific. Users of
`LIBERTAS_THINFIRM_USB` with a matching USB device.]

**Step 8.2.** Record: [Trigger is firmware programming at probe, once
per device attach. A image shorter than 16 bytes, a tail shorter than
one header, a `datalength` of `0xfffffff0` on `FW_HAS_DATA_TO_RECV`, or
a last block whose `datalength` exceeds the remaining bytes all hit it.
A normal `lbtf_usb.bin` whose blocks already fit is unaffected.
Unprivileged reachability was not verified.]

**Step 8.3.** Record: [Short image: out-of-bounds read of the firmware
allocation in probe. Wrapping `datalength`: tight loop in
`if_usb_probe()` with no sleep, so the probe thread stalls (soft
lockup). Last block accepted with a length past EOF: `memcpy()` reads
past the firmware buffer and can write past `ep_out_buf`. Severity: HIGH
(oops / hang / out-of-bounds write). The in-file length that is still
larger than `ep_out_buf` is a leftover hole in the sender, not a
behavior this patch adds.]

**Step 8.4.** Record: [Benefit: high for anyone who hits a truncated or
corrupt image, because probe oopses or hangs instead of the existing
“firmware file format check FAIL” path. Risk: very low. Nine lines,
failure path only, valid in-file blocks still pass. Benefit outweighs
risk.]

## Phase 9: Synthesis

Evidence for backporting:
- Out-of-bounds read, probe hang, and a bad length passed into
  `memcpy()` are present in this tree and reachable from USB probe.
- The introducing commit is in this tree. The patch blob matches.
  Mainline already has the same two checks.
- The change is small, local, and fails closed.
- Syzbot CI built and booted it. The wireless maintainer’s SOB is on the
  commit.

Evidence against:
- Orphan driver, one in-tree defconfig, and the image is normally root-
  installed firmware.
- No user `Reported-by` and no pasted KASAN splat on this patch.
- `if_usb_send_fw_pkt()` can still overrun `ep_out_buf` when
  `datalength` fits in the file and is greater than 1554. That needs a
  later cap; it is not a reason to keep the unfixed parser.

Unresolved: public review replies on lore (403). Whether a non-root user
can supply the firmware file on a given distribution.

Stable-rules checklist:
1. Obviously correct and tested? PASS. The inequalities match the bytes
   the sender copies. Syzbot CI build and boot passed. Fuzz was skipped.
2. Fixes a real bug that affects users? PASS. Corrupt or truncated
   firmware on this hardware takes the probe path.
3. Important issue? PASS. Out-of-bounds access and a probe hang.
   Severity HIGH.
4. Small and contained? PASS. One function, about 10 lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Identical preimage.

Exception category: none. This is a bugfix, not a device-id, quirk, DT,
build, or documentation change.

## Verification

- [Phase 1] Parsed the supplied message: Pengpeng Hou SOB, msgid link,
  Johannes Berg SOB. No reporter, tester, or stable tag.
- [Phase 1] Openwall copy of `20260830124810.97223-1` includes `Fixes:
  c305a19a0d0a`.
- [Phase 2] Read `check_fwfile_format()` at `if_usb.c:762-800` and the
  hunk: two remaining-length checks, failure leaves `ret == 1`.
- [Phase 2] Read `if_usb_send_fw_pkt()` at `if_usb.c:288-304`: unbounded
  `memcpy` of `hdr.datalength` into `ep_out_buf`.
- [Phase 2] `struct fwheader` is four `__le32`s (16 bytes).
  `MRVDRV_ETH_TX_PACKET_BUFFER_SIZE` is `ETH_FRAME_LEN + sizeof(struct
  txpd) + EXTRA_LEN` = 1574. `struct txpd` is 24 bytes packed. Safe
  payload in that buffer is 1554. `FW_MAX_DATA_BLK_SIZE` is 600 and
  unused.
- [Phase 2] `u32` store of `16 + 0xfffffff0` truncates to 0, so the old
  loop does not advance `len`.
- [Phase 3] `git blame -L 762,800` → `c305a19a0d0a47`. `git merge-base
  --is-ancestor c305a19a0d0a47 HEAD` succeeded. `git show -s` title is
  `libertas_tf: usb specific functions`.
- [Phase 3] `git log -20 -- if_usb.c` shows no prerequisite and no prior
  checker fix. Author log for Pengpeng Hou in this directory is empty.
- [Phase 3] `git merge-base --is-ancestor
  08dbfad3f5040f5bdb6c529da20d6d4e81fefd72 HEAD` succeeded (2026-08-29
  scsi merge).
- [Phase 4] Openwall and patchew show a single v1. Syzbot CI: KASAN
  build and boot passed, fuzz skipped. Yang Zi’s 25 Aug mail describes
  the sender overflow; no splat attached.
- [Phase 4] lore.kernel.org fetch returned 403. UNVERIFIED: review
  replies that were not mirrored to Openwall or patchew.
- [Phase 5] `git grep` callers: `if_usb_probe` → `lbtf_add_card` →
  `hw_prog_firmware` → `check_fwfile_format` → `if_usb_send_fw_pkt`.
  Second sender call from `if_usb_receive_fwload()`.
- [Phase 5] Firmware name `lbtf_usb.bin`, `module_param_named(...,
  0644)`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Blob `b85c6d783bf7b…`
  matches the patch index. Checker in this tree is still the old loop.
- [Phase 6] Raw mainline `if_usb.c` contains both `totlen - len` checks
  and no `FW_MAX` cap in the sender.
- [Phase 7] `MAINTAINERS`: libertas_tf Orphan; 802.11 maintainer
  Johannes Berg. Only `sama5_defconfig` enables `LIBERTAS_THINFIRM_USB`.
- [Phase 8] Failure modes confirmed from the probe call and the `memcpy`
  lengths above.
- UNVERIFIED: unprivileged firmware injection. Not used as the basis of
  the decision; a corrupt root-installed image is enough to oops or hang
  probe.

**YES**

 drivers/net/wireless/marvell/libertas_tf/if_usb.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/marvell/libertas_tf/if_usb.c b/drivers/net/wireless/marvell/libertas_tf/if_usb.c
index b85c6d783bf7b..b9d1a33bddfce 100644
--- a/drivers/net/wireless/marvell/libertas_tf/if_usb.c
+++ b/drivers/net/wireless/marvell/libertas_tf/if_usb.c
@@ -769,10 +769,18 @@ static int check_fwfile_format(const u8 *data, u32 totlen)
 	exit = len = 0;
 
 	do {
-		struct fwheader *fwh = (void *) data;
+		struct fwheader *fwh;
+
+		if (totlen - len < sizeof(*fwh))
+			break;
+
+		fwh = (void *)data;
 
 		bincmd = le32_to_cpu(fwh->dnldcmd);
 		blksize = le32_to_cpu(fwh->datalength);
+		if (blksize > totlen - len - sizeof(*fwh))
+			break;
+
 		switch (bincmd) {
 		case FW_HAS_DATA_TO_RECV:
 			offset = sizeof(struct fwheader) + blksize;
-- 
2.53.0

