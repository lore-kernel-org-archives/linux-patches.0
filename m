Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874116;
	b=44usaIzNj4ZD5ilPIXloDzfd3iCQGqRmhjGnKXz/XOIfIKT8z9Wr2yYHDTrxtp78/5kj
	 pnkgglJBh3bjB4/a9wMT2KRhkvqSYmACZDUPOvIu7yzxNn7gWMbKLl9hAWWjoQvvS+Kd0
	 tCMcJDgnrnw0V5URV4rqFVKa7OEJGe7nJ5TE1G9EdkCIyvcWdWnipgb7IuG3WXssHgFds
	 UlwJnnnY6Y0e3nYICN7INc7Deiu+lOHsC5VzwdF7l+Nf9+CtCVsq4jxkXtI1/h1ZaIinN
	 dTnfGw6F49qJndMwfQLe9cmPGXah1qLXVHlHTwGkT+0jp/FFMaUzMBbGanIdb+GiEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=n61Mc4SYsR9wv+tcUauk717evrSGBVCQRP2Es/dc4ME=;
	b=d2ih2MW9zo0/hKvhMcw0IwRhhqcthSRDXYI6tjAPPayCmNgZh2mQZV0LEUfZJ6Z1k3mw
	 HUOVeJXE/E9dXX6GV1dhmioVLYEL7mJ1kBvzrBEWGw6LiXuMO9kcXoRUdt6qdtwyy221h
	 wmGbJIvtX2+rOkSrOA4zDpxkOuox00wRcr7NsN0HlEWWC+1XN7KPMlA1LJFYgkBaX6tko
	 iRZ9ZKHLC5vgTDXEHyVTHyOEBB1+RQ3VnnLzh2toM7AiouKP7b8+CG3E8MwsS83EKubhU
	 EzjOmktS5lSZxRZ0Qg/L1I9pBKc3dLnVwfnc/istw7y9Qd7SshEFPsrNiFpJX0CzjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsUb5VYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DC9606CC74;
	Mon, 21 Dec 2026 17:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsUb5VYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5025C1F000D9;
	Mon, 21 Dec 2026 17:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874116;
	bh=n61Mc4SYsR9wv+tcUauk717evrSGBVCQRP2Es/dc4ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HsUb5VYQu+KTVYxeZG/8/tvWQtIORy1xsig844NHF0M+Lnf8GOt5BzncGwnWu4liH
	 D8xXoLeMQsxp/6RXcfHiv+viQsWNKO4AUXUclTULg+A5GIsUDYeFD7ArDht4PsC+bS
	 HqQb42SGxDaWDNF25osW1mw4xC5er8ySrT4uEIohwEIgJFN5VbcTnVjjuYCk4Ua5MK
	 77Sb6I+KdsPAFuahsnCkz3W1Si7mmBz/muA+coY5Jt79WJyvx2aoBzdVOBzkoJ5fj6
	 lp3KIyn2q889CuzjJWK+oFiSQf35uyQt4gtcNwxXVgmESW3pbXsl6ljj+wRsn5uFzJ
	 bK0rvEVIge+fQ==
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
	libertas-dev@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: libertas: validate firmware block extents
Date: Mon, 21 Dec 2026 11:56:44 -0500
Message-ID: <20261221171316.1184659-489-sashal@kernel.org>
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

[ Upstream commit c7fee4aaaf9294ef9f86eb69464e89fe096ba5db ]

check_fwfile_format() reads each block header and trusts its data length
before proving that both fit in the firmware image. A truncated header or
oversized block can therefore pass malformed extents to the download path.

Require the remaining image to contain the complete header and payload
before accepting each block.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Link: https://patch.msgid.link/20260830140420.26399-1-pengpeng@iscas.ac.cn
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The firmware-format check in this tree still trusts each block header. A
truncated or oversized libertas USB firmware image can overrun a heap
buffer or spin forever while the device is probed. The fix is a small
bounds check, the surrounding code matches it, and it belongs in this
tree.

This checkout is Linux 7.3.6 (`v7.3.6`, released 2026-11-23). The fix is
commit `c7fee4aaaf9294ef9f86eb69464e89fe096ba5db` (committed 2026-09-04
in the wireless tree, now on mainline). It is not an ancestor of `HEAD`.
The buggy function is unchanged here and matches the patch context.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [wifi: libertas] [validate] [reject firmware blocks whose header
or payload does not fit in the image].

**Step 1.2**
Record: The applied commit has `Signed-off-by: Pengpeng Hou
<pengpeng@iscas.ac.cn>`, `Link:
https://patch.msgid.link/20260830140420.26399-1-pengpeng@iscas.ac.cn`,
and `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. No
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc: stable`.
The mailing-list submission also carried `Fixes: 954ee164f4f4 ("[PATCH]
libertas: reorganize and simplify init sequence")`; that line is not in
the committed message. There is no Sasha Levin sign-off on this commit.

**Step 1.3**
Record: `check_fwfile_format()` reads each block header and uses
`datalength` before proving that the header and payload lie inside the
image. A truncated header or an oversized block is treated as valid and
handed to the download path. The user-visible failure mode is not
spelled out in the message. No version range is given. Root cause, as
stated by the author: the parser trusts the on-image length.

**Step 1.4**
Record: This is an explicit bounds fix, not a cleanup disguised as a
fix.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/net/wireless/marvell/libertas/if_usb.c`,
+9/−1. Function modified: `check_fwfile_format()`. Single-file surgical
change.

**Step 2.2**
Record: Before, every loop iteration casts `data` to `struct fwheader`
and reads `dnldcmd` and `datalength` with no remaining-length test.
`FW_HAS_LAST_BLOCK` then returns success without looking at
`datalength`. `FW_HAS_DATA_TO_RECV` advances by `sizeof(struct fwheader)
+ blksize` and only stops afterward if the running total is past
`totlen`. After, the loop breaks unless at least `sizeof(*fwh)` bytes
remain, and breaks again if `blksize` is larger than the bytes after
that header. Both commands are rejected before the pointer moves. This
is the firmware-load validation path, run once per image.

**Step 2.3**
Record: Memory safety / bounds check. `struct fwheader` is 16 bytes
(`dnldcmd`, `baseaddr`, `datalength`, `CRC`). Three failures follow from
the old code:

- A short tail is read as a header (`totlen - len < 16`).
- `FW_HAS_LAST_BLOCK` is accepted even when `datalength` runs past the
  image. `if_usb_send_fw_pkt()` then does `memcpy(fwdata->data,
  &firmware[totalbytes], datalength)` into `ep_out_buf`, which is
  `kmalloc(MRVDRV_ETH_TX_PACKET_BUFFER_SIZE)`. That size is
  `ETH_FRAME_LEN + sizeof(struct txpd) + EXTRA_LEN` = 1514 + 24 + 36 =
  1574. `datalength` is a full `__le32`. A length that does not fit in
  the image becomes an out-of-bounds read of the firmware buffer and an
  out-of-bounds write of the 1574-byte slab.
- `offset` is a `uint32_t`. `sizeof(struct fwheader) + blksize` is
  truncated into it. `blksize == 0xfffffff0` stores `offset == 0`, so
  `len` never advances and the loop never exits.

**Step 2.4**
Record: The added checks match the existing `uint32_t` lengths and run
before the header is dereferenced. After a passing check, `len +
sizeof(header) + blksize <= totlen`, so the pointer walk cannot wrap.
Valid images, whose blocks are at most `FW_MAX_DATA_BLK_SIZE` (600) and
sit inside the file, still pass. The patch does not cap a block at 600
or at 1574, so a payload that fits in the file but not in `ep_out_buf`
can still overflow in `if_usb_send_fw_pkt()`. That remaining hole is not
a regression; mainline has no later change to this file. No new API, no
lock, no data-structure change.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` attributes the parser body to `954ee164f4f4` (Dan
Williams, 2007-08-20, subject `[PATCH] libertas: reorganize and simplify
init sequence`, committed 2007-10-10). It has been in this tree since
then.

**Step 3.2**
Record: The committed message has no `Fixes:` line. The submission names
`954ee164f4f4`. `git merge-base --is-ancestor 954ee164f4f4 HEAD`
succeeds. That commit introduced this parser as part of the init-
sequence reorganization.

**Step 3.3**
Record: Recent history of this file in this tree is `4a142520d166`
(firmware-load wait on disconnect), `3994b4afd521` (integer underflow in
`process_cmdrequest()`), and USB anchor / endpoint work. None of those
change `check_fwfile_format()`. On mainline, `c7fee4aaaf92` is the
newest commit touching `if_usb.c`; the previous one, `4a142520d166`, is
already in this tree. Standalone, not a numbered series. A sibling,
`f2e8260ad409` (`wifi: libertas_tf: validate firmware block extents`),
is the parent of this commit and edits a different file. This patch does
not depend on it. `libertas_tf` in this tree still has the old parser.

**Step 3.4**
Record: Pengpeng Hou is a current wireless contributor, not the
maintainer. In this tree, the same author already has `wifi: mwifiex:
validate scan response extents` (explicit `Cc: stable`) and `wifi:
libertas: reject short monitor TX frames`. Johannes Berg applied this
one.

**Step 3.5**
Record: No prerequisite. The pre-change blob at the parent is
`5cc0c5cac257`, the same blob as
`HEAD:drivers/net/wireless/marvell/libertas/if_usb.c`. It applies on its
own.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig -c c7fee4aaaf9294ef9f86eb69464e89fe096ba5db` found a
single revision, v1, 2026-08-30,
https://patch.msgid.link/20260830140420.26399-1-pengpeng@iscas.ac.cn.
The saved thread is 97 lines and contains only the submission. No
replies, no NAK, no review request for a v2. The applied diff matches
v1. `b4 dig -a` shows no later revision.

**Step 4.2**
Record: `b4 dig -w` recipients are Pengpeng Hou, `linux-
wireless@vger.kernel.org`, `libertas-dev@lists.infradead.org`, and
`linux-kernel@vger.kernel.org`. Johannes Berg’s sign-off is the
maintainer acceptance; it is not an in-thread review.

**Step 4.3**
Record: This patch has no `Reported-by` and no bug-tracker link. A
related report on the other copy of the driver, `[PATCH] wifi:
libertas_tf: Fix slab-out-of-bounds write in if_usb_send_fw_pkt()` (Yang
Zi, 2026-08-25, lkml.iu.edu `2608.3/02804.html`), describes the same
pattern: `datalength` copied into the 1574-byte `ep_out_buf` with no
check, KASAN reporting a roughly 3.5 GiB slab-out-of-bounds write, and
`check_fwfile_format()` never bounding one block. Johan Hovold replied
that the patch was corrupt and could not be applied
(`2608.3/03496.html`). That patch is not in this tree. The libertas
`if_usb_send_fw_pkt()` at lines 351–367 has the same unchecked `memcpy`.

**Step 4.4**
Record: The libertas_tf validator was posted the same day as a separate
one-patch submission (`2608.3/11871.html`), not as patch 1/2 of this
one. Each stands alone.

**Step 4.5**
Record: The matched thread has no stable discussion and no `Cc: stable`.
Direct lore HTML search is blocked by the lore bot check, so a separate
stable-list search was not readable. Nothing in the retrieved thread
says the patch was rejected for stable.

## Phase 5: Code semantics

**Step 5.1**
Record: `check_fwfile_format()` is the only function the diff changes.
The consumer is `if_usb_send_fw_pkt()`.

**Step 5.2**
Record: `check_fwfile_format()` is static and has one caller,
`if_usb_prog_firmware()` (line 845). That is the callback installed from
`if_usb_probe()` via `lbs_get_firmware_async()`. `lbs_fw_loaded()`
invokes it from `main_firmware_cb()` / `helper_firmware_cb()`, which
`request_firmware_nowait()` runs in process context.
`if_usb_send_fw_pkt()` runs only after the check returns 0: once at the
start of programming (line 907) and again from `if_usb_receive_fwload()`
(line 601).

**Step 5.3**
Record: The checker reads little-endian header fields and walks the
image. On success the download path copies `sizeof(struct fwheader)` and
then `datalength` bytes into `ep_out_buf` and submits that buffer. No
locks are taken in the checker.

**Step 5.4**
Record: Reachable when a libertas USB device (0x1286:0x2001 or
0x05a3:0x8388) is probed and `request_firmware_nowait()` returns
`libertas/usb8388*.bin` or `usb8388.bin`. An unprivileged syscall does
not pass the image in. The image is the host firmware file. A truncated
or corrupted file is enough. A caller who can replace that file controls
the length fields.

**Step 5.5**
Record: `drivers/net/wireless/marvell/libertas_tf/if_usb.c`
`check_fwfile_format()` is the same unchecked loop. This commit does not
touch it. `FW_MAX_DATA_BLK_SIZE` (600) is still unused in both download
paths.

## Phase 6: This tree

**Step 6.1**
Record: The bug is present. `check_fwfile_format()` at lines 791–829 of
`drivers/net/wireless/marvell/libertas/if_usb.c` is the pre-patch code.
Introduced in 2007 by `954ee164f4f4`, which is an ancestor of `HEAD`.

**Step 6.2**
Record: Clean apply. `HEAD`’s blob for this file is
`5cc0c5cac25745b29aae05543fe115a06b06b8c0`, the same object the patch
was built against. `git diff` of the fix’s parent against `HEAD` for
this file is empty. No local conflict.

**Step 6.3**
Record: `git log --grep='validate firmware' --
drivers/net/wireless/marvell/libertas/` is empty. No earlier fix of this
parser is in the tree. `git merge-base --is-ancestor
c7fee4aaaf9294ef9f86eb69464e89fe096ba5db HEAD` fails.

## Phase 7: Subsystem

**Step 7.1**
Record: `drivers/net/wireless/marvell/libertas/`, Marvell Libertas USB
wifi. Peripheral (old 8388/8682 USB devices, including OLPC images), but
the failure is a heap overflow in the USB probe/firmware path.

**Step 7.2**
Record: The driver is still maintained. 2026 fixes in this file include
an integer-underflow memcpy fix and firmware-load lifetime fixes. The
parser itself has not changed since 2007.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Users of libertas USB devices (IDs above) while
loading `usb8388` / `usb8682` firmware. Config-dependent on
`CONFIG_LIBERTAS_USB` being built.

**Step 8.2**
Record: Triggered at firmware programming time, not on the data path. A
normal image is unaffected. A truncated image that ends on a last-block
header, a wrapped `datalength` (`0xfffffff0`), or a short tail causes
the bug every time that file is loaded. Replacing the firmware file is
generally privileged; loading it is automatic once the device is
present.

**Step 8.3**
Record: Out-of-bounds read of a short header; unbounded `memcpy` into a
1574-byte heap buffer when an accepted `datalength` does not fit in the
image; infinite loop in the firmware callback when the block size
truncates to a zero advance. Severity: HIGH (memory corruption and
hang). The multi-gigabyte KASAN write was reported against the
libertas_tf copy; the libertas copy performs the same `memcpy`.

**Step 8.4**
Record: Benefit is high for anyone who plugs in this hardware with a bad
or truncated firmware file: it prevents a heap smash and a firmware-
thread hang. Risk is low: nine lines, no behavior change for images
whose blocks already fit, no API change. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real out-of-bounds read, heap overflow, and hang; bug present since
2007 and still present in 7.3.6; fix is obviously correct and matches
this file byte for byte; wireless maintainer applied it; mainline has no
follow-up that this tree would also need; same class of bug as the
integer-underflow fix already in this driver.

Against: no in-thread reviewer other than the maintainer sign-off;
firmware content is normally root-owned, so this is not a casual
unprivileged syscall; the patch does not also reject in-file blocks
larger than `ep_out_buf` / 600 bytes; `libertas_tf` is left unfixed by
this commit.

Unresolved: none that bear on this tree. Lore’s HTML search wall blocked
a separate stable-list query; the patch thread itself has no stable
discussion.

**Step 9.2**
1. Obviously correct and tested? PASS. The inequalities are the standard
   remaining-length checks, and the maintainer applied the only
   submitted revision. There is no separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Truncated or corrupt
   libertas firmware is accepted and then copied with an unchecked
   length.
3. Important issue? PASS. Heap out-of-bounds write and a non-terminating
   firmware-load loop. Severity HIGH.
4. Small and contained? PASS. +9/−1 in one static function.
5. No new features or APIs? PASS. Invalid images now fail the existing
   format check with `-EINVAL`.
6. Can apply to this tree? PASS. Identical preimage blob.

**Step 9.3**
Record: Not a device-ID, quirk, devicetree, build, or documentation
exception. It qualifies as a memory-safety bugfix.

**Step 9.4**
Backport it to this 7.3.6 tree. The parser bug is here, the patch
applies cleanly, and it stops a firmware image from walking off its
buffer into `if_usb_send_fw_pkt()`’s heap copy or from hanging the
loader.

Verification:
- [Phase 1] Parsed the applied message from `git show -s
  c7fee4aaaf9294ef9f86eb69464e89fe096ba5db`: Hou and Berg sign-offs,
  msgid link, no `Fixes:` / `Cc: stable` / `Reported-by`.
- [Phase 1] Read `/tmp/libertas-thread.mbox`: the submission adds
  `Fixes: 954ee164f4f4`; the committed message dropped that line.
- [Phase 2] Read `check_fwfile_format()` at `if_usb.c:791-829` and
  `if_usb_send_fw_pkt()` at `if_usb.c:332-384`. Confirmed the header
  read, the last-block early success, and `memcpy(..., datalength)` into
  `ep_out_buf`.
- [Phase 2] `struct fwheader` is four `__le32`s (`if_usb.h:85-90`).
  `ep_out_buf` is allocated with `MRVDRV_ETH_TX_PACKET_BUFFER_SIZE`
  (`if_usb.c:255`); `defs.h:262-263` plus `struct txpd` in
  `host.h:292-325` (24 bytes, `__packed`) gives 1514+24+36 = 1574,
  matching the related report.
- [Phase 2] `offset` and `blksize` are `uint32_t`. `blksize ==
  0xfffffff0` truncates `sizeof + blksize` to 0, so the old loop does
  not terminate.
- [Phase 3] `git blame -L 791,829` → `954ee164f4f4` (2007). `git merge-
  base --is-ancestor 954ee164f4f4 HEAD` succeeded.
- [Phase 3] `git log --oneline -20 --
  drivers/net/wireless/marvell/libertas/if_usb.c` shows no parser fix.
  Mainline file history from the GitHub API starts at `c7fee4aaaf92` and
  then `4a142520d166`, which is already the newest local commit on this
  file.
- [Phase 3] `git merge-base --is-ancestor
  c7fee4aaaf9294ef9f86eb69464e89fe096ba5db HEAD` failed. Parent
  `f2e8260ad409` is the libertas_tf validator and is also not an
  ancestor.
- [Phase 3] `git rev-parse` of the file at `HEAD` is
  `5cc0c5cac25745...`, the patch’s source blob. `git diff f2e8260ad409
  HEAD --stat --` that file was empty.
- [Phase 4] `b4 dig -c c7fee4aaaf92 -w -a` and `-m /tmp/libertas-
  thread.mbox`: one revision, no replies. Recipients: linux-wireless,
  libertas-dev, linux-kernel.
- [Phase 4] lkml.iu.edu `2608.3/11929.html` matches that submission.
  `2608.3/03496.html` is Johan Hovold’s rejection of the earlier corrupt
  libertas_tf download-path patch, which describes the KASAN slab-out-
  of-bounds write.
- [Phase 5] Call chain verified: `if_usb_probe` →
  `lbs_get_firmware_async` → `request_firmware_nowait` → `lbs_fw_loaded`
  → `if_usb_prog_firmware` → `check_fwfile_format` →
  `if_usb_send_fw_pkt`. USB IDs and firmware names read from
  `if_usb.c:47-62`.
- [Phase 5] `libertas_tf/if_usb.c:762-799` still has the unchecked loop.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile is `VERSION = 7`,
  `PATCHLEVEL = 3`, `SUBLEVEL = 6`. `v7.3` is 2026-10-18. Merge base of
  `HEAD` and the fix is `adf50c47a47f` (2026-09-03, `net-7.3-rc2`).
- [Phase 8] Failure mode taken from the local memcpy and the loop, not
  assumed from the libertas_tf KASAN mail. That mail is corroboration
  for the sister driver only.
- UNVERIFIED: A separate search of the stable mailing list HTML was
  blocked by the lore bot wall. The patch thread itself contains no
  stable nomination and no objection.

**YES**

 drivers/net/wireless/marvell/libertas/if_usb.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/marvell/libertas/if_usb.c b/drivers/net/wireless/marvell/libertas/if_usb.c
index 5cc0c5cac2574..74870c9bd091c 100644
--- a/drivers/net/wireless/marvell/libertas/if_usb.c
+++ b/drivers/net/wireless/marvell/libertas/if_usb.c
@@ -798,10 +798,18 @@ static int check_fwfile_format(const uint8_t *data, uint32_t totlen)
 	exit = len = 0;
 
 	do {
-		struct fwheader *fwh = (void *)data;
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

