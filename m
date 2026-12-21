Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875158;
	b=ZpViksfhXlbILydKp2NXwpk99/Eu9dz3+ouaPfTGh2IQ0wODGf2GtmYDN60vFxXr8Q3m
	 lryQoAzvGO1MC5ic5D2htT41nyRiVMHFRg9TMZJXvwl9UJl9A7ryX3DRimIuYuNhar6vp
	 U5d6OEM3HRjuRSatzpbTyDDthFKquh4X2XIqolUHgwFeEDlUZWDUBMcAlI6IoV7Ndz/Gn
	 9KhUHV60kId3A7L6lUF5hPG7b4C8BP9TG17Twq3U3wgZmw8VfKXILF+pGj2a9pdVoLyrN
	 t7/KRNe9KU9Uar6oj/WrjPRXLxcR42I8/8Bq8NW/AOQUaVHD5tXvAApWpDAq81i4Eow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pUawr0QCTpaq5Cl9QStWzYNci7ZaTP2ZImIWZhruplc=;
	b=B3sgOJAsmAqVEDxytZ60N+nGfiaPgkAnhmn416sO9ldXC2wfw3mQo4DJygV7B7Ctxnhb
	 26GZfAc+MiP5okXiWqxJnxw3lN1OO93IttDdrFvOF1O4jjRpRkXECb/FlcBXxbIwZfsX8
	 DzeFr0eD0mgfdm6QbR838VX1fnvSPXXDbxdEzbTN4+SGwS0Vl9VJLaUuu74UFPCW+jPP4
	 x0GAbJHlotLfzVXpgBoAHo5L3DvGJ6IkVDGxsUHH2Td5pPeZNcX0CWmcWWOb0ZjfYEUP0
	 P6U45l2+l/Gwpnr59bAOu81iuYqjZvuj1BLYxs3j7u0mQNoV/0t9C7Epu21RdSb8gLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jsmwbvuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563536184CAC;
	Mon, 21 Dec 2026 17:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jsmwbvuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262F21F000DE;
	Mon, 21 Dec 2026 17:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875158;
	bh=pUawr0QCTpaq5Cl9QStWzYNci7ZaTP2ZImIWZhruplc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JsmwbvucGcO7ttHcdKHRzccMO/FhKXRtMng/THxts0+liMVj2NyFTZkEzvopJvM7U
	 XKLdfBtaKWRtcPCFRW0FcV5Pc2tPiBB1ypUQlyyDpikVQb0Qmr1b7GRev2e2iXatRi
	 Qchl79UyFytSpZSA7dzt5Lmxrs0+68OotdbVwkjqREnGa3IKOuonYjkISBJuBhDhGx
	 8D4NGew/JBRMCN/VgHxUAaId956s9Hu7Q4bdaCqnyuz89ep1Um/jUoTBMwpQNMUbP0
	 MIlEloqBtajws5altjDEpt2YGMCIp1ffkkMyyNoiwzEWvx7rnOZENKRMvFdX6jMXDR
	 hMyeejYnhzqfQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jammy Huang <jammy_huang@aspeedtech.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	airlied@redhat.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/ast: DisplayPort edid supports 256 bytes
Date: Mon, 21 Dec 2026 12:06:28 -0500
Message-ID: <20261221171316.1184659-1073-sashal@kernel.org>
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

From: Jammy Huang <jammy_huang@aspeedtech.com>

[ Upstream commit b35be235d92b2826e1111bff4c85e080ffd8ca28 ]

DisplayPort supports EDID up to 256 bytes (blocks 0 and 1). Update the
block check to allow these two blocks. For any block beyond that
(i.e. the monitor's EDID is larger than the 256 bytes ASPEED DP can
hold), report it as an all-zero block instead of a read failure.

Also remove the manual checksum/extension-count patch of block 0's
last four bytes. That code was already dead, so the condition can never
be true.

Signed-off-by: Jammy Huang <jammy_huang@aspeedtech.com>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
Link: https://patch.msgid.link/20260819-upstream_ast_dp_edid-v3-1-15d36c28afe2@aspeedtech.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The ASPEED DisplayPort EDID reader in this 7.3.6 tree rejects every
extension block, and the DRM EDID helper then throws away the whole
EDID. This commit fixes that.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/ast] [supports / update] Allow the ASPEED DisplayPort EDID
reader to return the 256 bytes the hardware actually stores (blocks 0
and 1), and stop failing reads past that.

**Step 1.2**
Record: Tags present:
- Signed-off-by: Jammy Huang <jammy_huang@aspeedtech.com> (author,
  ASPEED)
- Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de> (ast reviewer in
  MAINTAINERS)
- Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
- Link: https://patch.msgid.link/20260819-upstream_ast_dp_edid-v3-1-
  15d36c28afe2@aspeedtech.com

No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. That
absence is expected for this review and is not a negative signal. The
message-id is a single-patch v3 (`v3-1`), not patch 1 of a multi-patch
series.

**Step 1.3**
Record: The message says DisplayPort EDIDs are up to 256 bytes, so the
driver should accept blocks 0 and 1. Anything larger than the ASPEED
buffer should come back as an all-zero block rather than a read error.
It also says the manual rewrite of block 0 bytes 126–127 is dead and can
be deleted. No stack trace, no version range, no user report in the
message itself. The failure mode is implied: extension reads currently
fail.

**Step 1.4**
Record: This is a real bug fix written as a capability update. "Supports
256 bytes" is the hardware limit the driver was not honoring. Removing
the checksum rewrite is dead-code removal, not a behavior change,
because the condition can never fire.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/gpu/drm/ast/ast_dp.c`. One function,
`ast_astdp_read_edid_block()`. About +8 / −16 lines. Single-file
surgical change.

**Step 2.2**
Record:
- Hunk 1, probe path used by `get_modes`: `block > 0` returned `-EIO`
  before any I/O. After the change, blocks 0 and 1 fall through into the
  existing register read. `block > 1` does `memset(buf, 0, len)` and
  returns 0, without taking `modeset_lock`.
- Hunk 2, same read loop: deletes the `if (i == 31)` rewrite that added
  byte 126 into the checksum and forced the extension count to 0.

**Step 2.3**
Record: Logic / correctness fix, plus dead-code removal.
- The hardware EDID window is 64 dwords (256 bytes). The loop already
  computes `offset = (i + block * EDID_LENGTH) / 4` and rejects `offset
  >= 64`. Block 1 uses offsets 32–63, which that check already allows.
  The `block > 0` test was an extra software refusal.
- `for (i = 0; i < rdlen; i += 4)` never takes `i == 31`, so the
  extension-count rewrite never ran. Deleting it does not change runtime
  behavior.
- Returning 0 with a zeroed buffer is deliberate. `_drm_do_get_edid()`
  treats any non-zero return from the block callback as
  `EDID_BLOCK_READ_FAIL`, and that status `goto fail`s the entire EDID,
  including block 0.

**Step 2.4**
Record: The block-0/1 change is obviously correct and matches the
existing offset guard. Dead-code removal is obviously correct. The zero-
block path is a small, contained workaround so a monitor whose EDID is
larger than 256 bytes does not lose blocks 0 and 1. Regression risk is
low: monitors with no extensions never request block 1; monitors with
one extension start returning the block the hardware already captured.
No new API, no lock-order change, no change to the I/O sequence for
blocks the driver already read.

One nuance, verified in this tree: an all-zero extension has a checksum
of 0, and `edid_block_check()` only returns `EDID_BLOCK_ZERO` when the
checksum does not match. A zero extension therefore comes back as
`EDID_BLOCK_OK` and is kept, not filtered by
`edid_filter_invalid_blocks()`. The detailed-timing walker ignores tag 0
(`default: break`), so this does not oops. For EDIDs larger than 256
bytes the tail blocks are blank but the real blocks remain usable. That
is still better than discarding the EDID.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` on `ast_astdp_read_edid_block()`:
- `if (block > 0) return -EIO` and `for (i = 0; i < rdlen; i += 4)` come
  from `0e35457eb4b75` (Thomas Zimmermann, 2024-08-22), "drm/ast: astdp:
  Use struct drm_edid and helpers". That commit is an ancestor of HEAD.
- `if (i == 31)` was introduced with the DP driver in `594e9c04b5864`
  (KuoHsiang Chou, 2022-05-03). Before `0e35457eb4b75` the loop was `for
  (i = 0; i < 32; i++)`, so `i == 31` really did clear byte 126 and fix
  the checksum, and the driver handed DRM a single 128-byte EDID. The
  2024 conversion stepped `i` by 4 and added the `block > 0` failure,
  which made the clear dead and made any advertised extension fatal.

**Step 3.2**
Record: No Fixes: tag. The introducing commit is `0e35457eb4b75`, and it
is in this tree. Its message even says the device "does not seem to
support EDID extensions" because the driver cleared that field, and "a
later update might fix that." The clear was already dead in that same
commit.

**Step 3.3**
Record: Recent history of `ast_dp.c` is modeset and locking work.
Nothing else changes this EDID block check. `git log --grep=EDID --
drivers/gpu/drm/ast/` shows no later fix for this failure. Standalone
patch, not part of a multi-commit series.

**Step 3.4**
Record: Jammy Huang is an ASPEED engineer with earlier ast fixes in this
tree (black screen after resume, DP modeset failure, soft lockup).
Thomas Zimmermann is the listed ast reviewer and the author of the 2024
conversion that introduced the bug.

**Step 3.5**
Record: No prerequisite commit. The patch only edits
`ast_astdp_read_edid_block()`, which exists here and is passed to
`drm_edid_read_custom()` from `ast_astdp_connector_helper_get_modes()`.
It applies on its own.

## Phase 4: Mailing list

`b4 dig` was not usable: the commit is not in this checkout, so there is
no local hash to match. lore.kernel.org returned an Anubis challenge.
The thread was read from the dri-devel archive on lists.freedesktop.org.

**Step 4.1**
Record: v1 (2026-03-13), v2 (2026-03-17), v3 (2026-08-19). The committed
text is v3, the latest revision.
- v1 only changed `block > 0` to `block > 1` and still returned `-EIO`.
- Thomas pointed at the extension-count rewrite and asked for the count
  to be clamped so DRM would accept a shortened EDID.
- Jammy reported that rewrite is dead because `i += 4`.
- Jani Nikula (Intel, EDID) said the kernel should stop modifying EDIDs.
  Ville Syrjälä said mangling belongs in `drm_edid.c`, and that a
  successful read of a zeroed block should surface as `EDID_BLOCK_ZERO`
  and be filtered. That checksum assumption is not true for extension
  blocks in this tree (see Phase 2).
- Jammy's follow-up, quoted in the August thread, is the actual bug:
  `_drm_do_get_edid()` treats `EDID_BLOCK_READ_FAIL` as fatal for every
  block, so `-EIO` on block 1 drops the entire EDID whenever the monitor
  reports more than one block.
- v3 zeros the buffer for `block > 1` and returns 0, and deletes the
  dead rewrite.
- Thomas's v3 reply: "I know it's controversial, but there appears to be
  no better solution now." Then Reviewed-by. No NAK of v3. No Cc: stable
  suggestion.

**Step 4.2**
Record: Reviewers on the thread were Thomas Zimmermann (ast), Jani
Nikula, and Ville Syrjälä. The maintainer path that merged it is
Thomas's Reviewed-by and Signed-off-by. dri-devel is the list in
MAINTAINERS for this driver.

**Step 4.3**
Record: No separate bugzilla or syzbot report. The author described real
monitors: most of the ones he sees have exactly two EDID blocks, which
is the case this patch makes work. Severity is loss of EDID, not a crash
report.

**Step 4.4**
Record: One patch, three revisions. No sibling patches are required.

**Step 4.5**
Record: No stable-list discussion found. lore stable search was blocked
by the same Anubis wall; the dri-devel thread itself does not mention
stable.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: Only `ast_astdp_read_edid_block()` is modified.

**Step 5.2**
Record: The only caller is `ast_astdp_connector_helper_get_modes()`, via
`drm_edid_read_custom()`. That helper is `.get_modes` on the AST DP
connector. DRM calls it from probe and from userspace mode enumeration
when the connector's physical status is connected. Not an interrupt
handler. It is the normal path for a plugged-in DP monitor.

**Step 5.3**
Record: On blocks 0 and 1 it takes `ast->modeset_lock`, programs CRTC
index registers `0xe4`/`0xe5`, and reads `0xd6`–`0xdb`. On `block > 1`
it only memsets and returns. Callees of the failure path are
`edid_block_read()` → `_drm_do_get_edid()`.

**Step 5.4**
Record: Connected AST DP monitor → `get_modes` →
`drm_edid_read_custom()` → read block 0. If byte 126
(`edid->extensions`) is non-zero, the core reads block 1. Today that
returns `-EIO`, `edid_block_read()` returns `EDID_BLOCK_READ_FAIL`, and
`_drm_do_get_edid()` frees the EDID and returns NULL.
`_drm_edid_connector_add_modes()` then returns 0 because `drm_edid` is
NULL. The connected branch of `ast_astdp_connector_helper_get_modes()`
has no `drm_add_modes_noedid()` fallback; that fallback exists only when
the monitor is disconnected. Reachable from normal display setup.
Unprivileged users who can open the DRM device can trigger it; the
practical trigger is a connected monitor.

**Step 5.5**
Record: `git grep` found `extension headers not supported` only in
`ast_dp.c`. VGA, SIL164, and DP501 do not share this check.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`. The buggy code is present at
`drivers/gpu/drm/ast/ast_dp.c` lines 91–92 and 157–169. The bug arrived
with `0e35457eb4b75` (August 2024), which is an ancestor of this tree.
The fix is not in the tree (`block > 1` does not appear).

**Step 6.2**
Record: The pre-patch text matches this file. Expected backport
difficulty: clean apply, at most a line-offset fuzz. No conflicting
local edit of this function.

**Step 6.3**
Record: No other fix for this EDID failure is in `drivers/gpu/drm/ast/`.

## Phase 7: Subsystem

**Step 7.1**
Record: DRM, AST server graphics (`drivers/gpu/drm/ast/`). MAINTAINERS:
Dave Airlie maintainer, Thomas Zimmermann and Jocelyn Falempe reviewers,
status Supported. Criticality: IMPORTANT for machines with an ASPEED BMC
GPU and the AST DP output (AST2600 sets `AST_TX_ASTDP` and calls
`ast_dp_launch()`). Not core MM/VFS, but this is the display path on a
very common server BMC.

**Step 7.2**
Record: The ast driver is still actively changed in this tree (format
handling, register cleanups, DP modeset). The EDID bug has been present
since the 2024 helper conversion, not from last month's code.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Users of the ASPEED proprietary DisplayPort
output. VGA and other AST transmitters are unaffected.

**Step 8.2**
Record: Trigger is a connected DP monitor whose base block advertises at
least one extension. That is the normal EDID for DisplayPort monitors;
the author said most monitors he sees have two blocks. It happens on
every mode probe while the monitor is connected, not only on an error
path. A local user with the DRM node can trigger it; the usual trigger
is just plugging the monitor in.

**Step 8.3**
Record: Failure mode is total loss of EDID modes on a connected output
(`get_modes` returns 0). No oops, deadlock, or memory corruption.
Severity: HIGH. The display cannot be programmed from the monitor's
timings. Before `0e35457eb4b75`, the same monitors at least got the
base-block modes, because the extension count was cleared and only 128
bytes were parsed. This is a regression, not a theoretical missing
feature.

**Step 8.4**
Record: Benefit is high for that hardware: EDID and modes work again,
including the second 128-byte block the firmware already stored. Risk is
low: one function, no API change, the I/O path for block 0 is untouched,
and the new block-1 path uses the offset window the driver already
considered valid. The zero-fill for blocks beyond 256 bytes is the
reviewed compromise; it can leave blank-but-checksum-valid tail blocks
in an oversized EDID, which mode parsing ignores.

## Phase 9: Synthesis

**Step 9.1**
For backporting:
- Real regression since August 2024, present in this tree.
- Connected monitors with a standard extension EDID get no modes at all.
- Fix is small, matches hardware, and was reviewed by the ast reviewer
  after v1 was rejected.
- Applies to the code that is actually in 7.3.6.
- Dead rewrite removal cannot change behavior.

Against:
- Not a crash, leak, or security bug.
- Jani objected to intentionally synthesizing zero blocks as a long-term
  EDID design. Thomas accepted v3 anyway because any error return fails
  the whole EDID.
- In this tree those zero extensions are kept as valid blocks, not
  filtered. That only affects EDIDs larger than 256 bytes, and it does
  not bring back the current total failure.
- No Tested-by tag. The author did describe behavior on monitors he has.

Unresolved: lore.kernel.org itself could not be fetched (Anubis). The
dri-devel archive copies of v1–v3 and the review replies were read
instead. No stable@ thread was found.

**Step 9.2**
1. Obviously correct and tested? PASS. Block 1 fits the existing
   256-byte window; the deleted condition is unreachable; v3 was
   reviewed by the ast reviewer. No separate Tested-by.
2. Fixes a real bug that affects users? PASS. Extension reads fail the
   entire EDID, so `get_modes` returns 0 while a monitor is connected.
3. Important issue? PASS. HIGH: display modes disappear. Not a panic,
   but a regression that makes the connected output unusable for mode
   setting.
4. Small and contained? PASS. One function, net deletion.
5. No new features or APIs? PASS. It returns EDID bytes the hardware
   already holds and avoids a hard failure past that. No new uapi.
6. Can apply to the local tree? PASS. The pre-patch code is in v7.3.6
   and the introducing commit is an ancestor.

**Step 9.3**
Record: Not a device-id, quirk, DT, build, or documentation exception.
It qualifies as a normal bug fix.

**Step 9.4**
This should be backported to this tree. A connected ASPEED DP monitor
that advertises an EDID extension currently loses every mode, because
the 2024 conversion both refuses extension blocks and no longer clears
the extension count. The patch reads the two blocks the hardware stores
and keeps an oversized EDID from failing closed. It is small, reviewed,
and already matches the code in 7.3.6.

Verification:
- [Phase 1] Parsed the provided subject and tags: Jammy Huang author,
  Thomas Zimmermann Reviewed-by and Signed-off-by, msgid
  `20260819-upstream_ast_dp_edid-v3-1-...`. No Fixes/Reported-by/Cc:
  stable.
- [Phase 2] Read `ast_astdp_read_edid_block()` in this tree: `block > 0`
  returns `-EIO`; `i` steps by 4; `if (i == 31)` is present and
  unreachable.
- [Phase 2] Read `_drm_do_get_edid()`: `EDID_BLOCK_READ_FAIL` on any
  extension does `goto fail` and returns NULL.
  `drm_edid_connector_add_modes()` returns 0 when there is no EDID.
- [Phase 2] Read `edid_block_compute_checksum()` / `edid_block_check()`:
  an all-zero extension checksum matches, so status is `EDID_BLOCK_OK`,
  not `EDID_BLOCK_ZERO`. Tag 0 hits `default: break` in
  `drm_for_each_detailed_block()`.
- [Phase 3] `git blame` attributes the refusal and the `i += 4` loop to
  `0e35457eb4b75`. `git show` of that commit shows the old loop was `for
  (i = 0; i < 32; i++)` and that it added `block > 0`.
- [Phase 3] `git merge-base --is-ancestor 0e35457eb4b75f HEAD`
  succeeded. `git log --oneline` on `ast_dp.c` and `git log --grep=EDID
  -- drivers/gpu/drm/ast/` show no later fix.
- [Phase 4] lore fetch blocked by Anubis. Read v1/v2/v3 and replies from
  lists.freedesktop.org dri-devel (March messages 555459, 555838,
  555860, 555866, 555992, 556020, 556025, 556026, 556042, 556046,
  556050; August 589882, 589889, 590069, 590073, 590396). Thomas's v3
  reply is Reviewed-by, noting the approach is controversial.
- [Phase 4] Patchwork API confirmed v3 id 747259, v2 id 712363, v1 id
  711606, same diff as the commit. Comment HTML on patchwork was also
  Anubis-blocked.
- [Phase 5] Only caller is `ast_astdp_connector_helper_get_modes()` at
  line 425, registered as `.get_modes`. Connected path has no no-EDID
  fallback; the disconnected path does.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7/3/6. Pre-patch strings still in
  `ast_dp.c`. `block > 1` is absent.
- [Phase 7] MAINTAINERS "DRM DRIVER FOR AST SERVER GRAPHICS CHIPS":
  Thomas Zimmermann is a reviewer. `ast_2600.c` calls `ast_dp_launch()`
  for `AST_TX_ASTDP`.
- [Phase 8] Failure mode verified as zero modes on a connected DP
  connector, not a panic.
- UNVERIFIED: Could not open the lore.kernel.org thread directly. The
  freedesktop archive copies were used instead. No separate user bug
  report beyond the author's description of monitors with two EDID
  blocks.

**YES**

 drivers/gpu/drm/ast/ast_dp.c | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/ast/ast_dp.c b/drivers/gpu/drm/ast/ast_dp.c
index 5f266a05419ba..f22c0c215a216 100644
--- a/drivers/gpu/drm/ast/ast_dp.c
+++ b/drivers/gpu/drm/ast/ast_dp.c
@@ -88,8 +88,14 @@ static int ast_astdp_read_edid_block(void *data, u8 *buf, unsigned int block, si
 	int ret = 0;
 	unsigned int i;
 
-	if (block > 0)
-		return -EIO; /* extension headers not supported */
+	if (block > 1) {
+		/* ASPEED DP's EDID buffer holds blocks 0 and 1 only (256
+		 * bytes). Report anything beyond that as an all-zero block
+		 * rather than a read failure.
+		 */
+		memset(buf, 0, len);
+		return 0;
+	}
 
 	/*
 	 * Protect access to I/O registers from concurrent modesetting
@@ -154,20 +160,6 @@ static int ast_astdp_read_edid_block(void *data, u8 *buf, unsigned int block, si
 		ediddata[2] = ast_get_index_reg(ast, AST_IO_VGACRI, 0xda);
 		ediddata[3] = ast_get_index_reg(ast, AST_IO_VGACRI, 0xdb);
 
-		if (i == 31) {
-			/*
-			 * For 128-bytes EDID_1.3,
-			 * 1. Add the value of Bytes-126 to Bytes-127.
-			 *		The Bytes-127 is Checksum. Sum of all 128bytes should
-			 *		equal 0	(mod 256).
-			 * 2. Modify Bytes-126 to be 0.
-			 *		The Bytes-126 indicates the Number of extensions to
-			 *		follow. 0 represents noextensions.
-			 */
-			ediddata[3] = ediddata[3] + ediddata[2];
-			ediddata[2] = 0;
-		}
-
 		memcpy(buf, ediddata, min((len - i), 4));
 		buf += 4;
 	}
-- 
2.53.0

