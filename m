Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874483;
	b=dr1ccU8pT31pPHbdS3zKi9JfDdNrPaEb1KFhOZeOBvTnjn/ovWbQGmz/TXUtLXDHxd3U
	 F0lBTizPwPjMeglrf4ID8zoL4wzGUSIehBc7HvbHE1pGXCl3dP7PZVBz2Mnu3+UEtMuuq
	 CFB9uvbmoOYndtumCtXkGGXNNB2GgR++04pBlW6+vj+CR7oMEdMNy68lBIAsPylllduOy
	 1V59DnqhusZwbhGIbNBDkUteDN9H/FYxi2K1FS+EH4yBY51A30ZcLOOKmOeOzGsly+Ojj
	 P/iV5So/4J0dLQMH0sCczYwY9hT/Nej6LwtJ8hAoSI9Jckt/kXuLyGIjPq+2EMSgdBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=m+0hQ6rL/f9hQPbQNXLyFpE7Mazt/gylO/4BIuAAA7w=;
	b=xPipup7m7gH4HDCghmCjHa1K0IWW1o8wEUWNJKpqPJmS1kpnV9tr7sh7FJtYyn92qQOr
	 YHZakDcsxj+sqKkA7FegwL1UzvUK26awL0e0LbFFhUfV5xUpkSRxSB7fTNgAQALEKTwXO
	 uxonYOwVuRBumro1WAp35jsLSqThvzP5oBlBS/A0jFBnAKUWBkdKc7mAhSUe8ZyDp45Wg
	 V96lymdWtfzxqPxwHw8y2fi1hFooBW2x70HRj0I+q27qMQJ8yhgrkYBftDc/5EKPlRbox
	 P4WVcAceKO57IjdPqIqUzwY24+JA8kYWfMk9g3xFPomqhKsTz0gsO16YsAxOE279Irg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPmJS9Ah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70FD606F3B4;
	Mon, 21 Dec 2026 17:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPmJS9Ah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5311F000DE;
	Mon, 21 Dec 2026 17:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874483;
	bh=m+0hQ6rL/f9hQPbQNXLyFpE7Mazt/gylO/4BIuAAA7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CPmJS9AhyJw+48XdtBEJrafrbpjzvTuRNJVVAV76AnjpAfDaPWxT5GBzlaHLUxFrj
	 AcAdfJIrrZuhhPortXQpWVTtqRyEkF+P7ZI/425iav0CPxXbDVgRZPoer2pfkp1nOD
	 RmOIun3mBX2ylQzHUz/6rHoMIijzfIens+XRnpmfzPCHJXZ3CPheCd+MhWzx6d+92l
	 l6EcyNiD40UOzqeFy0YUTWfap42S578YYJLlHbQDHTjHvg77T7XrPzXNJiFX9SnAoH
	 lPv89TRHw86cJtK/1ZdY+V+oVcW5mvnQNkVQiW77ZwaxUM0sqIjGJXKiUotLr4I3Yi
	 Q7MwNTN9cJ6Ug==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bradford Love <brad@nextdimension.cc>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] media: em28xx: Fix PAL analog TV colours
Date: Mon, 21 Dec 2026 12:00:07 -0500
Message-ID: <20261221171316.1184659-692-sashal@kernel.org>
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

From: Bradford Love <brad@nextdimension.cc>

[ Upstream commit 53637d9250df031946e17894dea149cefc4f9b92 ]

Red/Blue chroma are swapped on PAL analog TV due to register 0x7A07
missing in the configuration block for PAL. Copying in the setting for
composite fixes the issue and everything decodes properly.

Signed-off-by: Bradford Love <brad@nextdimension.cc>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The missing PAL television register write is a real, user-visible colour
bug in this 7.3.6 tree, and the one-line mainline fix applies cleanly
here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [media: em28xx] [Fix] [PAL analog TV red/blue chroma are swapped
because decoder register 0x7A07 is never programmed on the television
input.]

**Step 1.2**
Record: Tags on `53637d9250df` ("media: em28xx: Fix PAL analog TV
colours"):
- Signed-off-by: Bradford Love <brad@nextdimension.cc> (author)
- Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org> (V4L
  maintainer, committer)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, Link:,
  or Cc: stable. That absence is expected for this review and is not a
  negative signal.

**Step 1.3**
Record: On PAL analog TV, red and blue chroma are swapped because
register `0x7A07` is absent from the PAL television configuration block.
The author copied the composite PAL value (`0x2f`) and reported that
decoding then works. The cover letter (`[PATCH 0/1] em28xx: Fix em2828x
PAL TV colours`) says the same thing: a register was missed in analog-TV
PAL setup. No stack trace, no version range, no CVE. AuthorDate
2026-08-25, CommitDate 2026-09-08. The fix went out in the media pull
for v7.4, which is based on 7.3-rc1, so it missed the 7.3 release
(2026-10-18).

**Step 1.4**
Record: This is an explicit bug fix, not a disguised cleanup. The
subject verb is "Fix", and the body names the wrong colours and the
missing register.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/media/usb/em28xx/em28xx-video.c`, +1/−0.
Function modified: `em2828X_decoder_set_std()`. Scope: single-file, one
register write.

**Step 2.2**
Record: In the `V4L2_STD_625_50` (PAL) branch, the `EM2828X_TELEVISION`
arm wrote `0x7A00`, `0x7A03`, `0x7A30`, `0x7A80`, `0x7A20`, `0x7A2e`,
`0x7A53`, `0x7A5d`, `0x7A5e`, `0x7A60`, and `0x7A67`, and never wrote
`0x7A07`. After the change it also writes `em28xx_write_reg(dev, 0x7A07,
0x2f)` immediately after `0x7A03`. That path runs when userspace selects
a 625-line standard and the current input's `vmux` is television.
Composite PAL and S-Video PAL are unchanged. The NTSC
(`V4L2_STD_525_60`) block already programs `0x7A07` once for every input
(`0x60`) and is unchanged.

**Step 2.3**
Record: Hardware configuration bug. PAL composite already uses `0x7A07 =
0x2f`. PAL S-Video uses `0x20`. NTSC sets `0x60` before the input split.
Only PAL television left the register untouched, so it kept the chip
default or a stale value from a previous standard or input. The original
em2828X commit states analog TV is CVBS, the same signalling family as
composite, which is why the composite value is the matching setting. The
write corrects chroma channel order.

**Step 2.4**
Record: The change is one line, matches an existing value in the same
function for the same standard, and does not touch locking, allocation,
or userspace ABI. Regression surface is the PAL television path, which
is the path that currently decodes with swapped chroma. `git apply
--check` of `53637d9250df` against this tree succeeds.

## Phase 3: Git history

**Step 3.1**
Record: `git blame -L 407,454` shows the whole PAL block, including the
television arm that omits `0x7A07`, comes from `8e53399c63c31` ("media:
em28xx: Add support for Empia em2828X bridge", Bradford Love, committed
2026-03-25). That commit is an ancestor of HEAD. `git merge-base --is-
ancestor 8e53399c63c31 v7.3` succeeds, so the bug shipped in 7.3 and is
present in 7.3.6.

**Step 3.2**
Record: No Fixes: tag. The introducing commit is `8e53399c63c31`,
identified by blame rather than a tag. No intermediate commit in this
tree touches `em2828X_decoder_set_std()`; `git log -L
360,461:drivers/media/usb/em28xx/em28xx-video.c` lists only that one
commit.

**Step 3.3**
Record: Recent history of `em28xx-video.c` is unrelated (vb2 lock, VBI
capability check, unregister helpers). `git log --grep=PAL --
drivers/media/usb/em28xx/` finds only the StarTech board addition. The
colour fix is a standalone 1/1 patch, not part of a series that must be
applied with it.

**Step 3.4**
Record: Bradford Love added the em2828X bridge (`8e53399c63c31`), the
Hauppauge 935/955/975 boards (`1de7981b2cd49`), USB Live2, and other
em28xx board-id work. He is the driver author for this hardware, not the
subsystem maintainer. Hans Verkuil committed the fix.

**Step 3.5**
Record: The patch uses `em28xx_write_reg()`, `EM2828X_TELEVISION`, and
`INPUT()`, all present in this tree. No prerequisite commit. `git merge-
base --is-ancestor 53637d9250df HEAD` fails (exit 1), so the fix itself
is not in this checkout. The object is in the local database, and
mainline `em28xx-video.c` contains the extra `0x7A07 = 0x2f` line in the
television arm with the surrounding registers unchanged.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig -c 53637d9250df` matches patch-id
`22be61e9a26b2a264ce4e0fb88a41753f72ec4f4` to
https://patch.msgid.link/20260825191639.755480-2-brad@nextdimension.cc
(lore: https://lore.kernel.org/linux-
media/20260825191639.755480-1-brad@nextdimension.cc/). `b4 dig -a` shows
a single revision, v1, dated 2026-08-25. The public thread is the cover
letter plus the patch. No replies, no NAK, no requested changes. The
committed text matches the submitted text. Hans Verkuil applied that
version on 2026-09-08.

**Step 4.2**
Record: `b4 dig -w` recipients: Bradford Love, linux-
media@vger.kernel.org, hverkuil+cisco@kernel.org. The V4L maintainer was
on the To: line and is the committer.

**Step 4.3**
Record: No separate bugzilla or syzbot report. The author is the
reporter. Severity from the author: swapped red/blue on PAL analog TV,
corrected after programming `0x7A07`. Affected devices are the boards
that expose `vmux == EM2828X_TELEVISION` (value 2): Hauppauge WinTV-
HVR-935, HVR-955, and HVR-975 (`em28xx-cards.c`). HVR-935 is DVB-C/T/T2
(PAL regions); HVR-975 has both ATSC and DVB-T; HVR-955 is ATSC, so its
analog TV use is usually NTSC and does not hit this branch.

**Step 4.4**
Record: Cover letter is `[PATCH 0/1]`. The fix does not depend on
another patch in a series.

**Step 4.5**
Record: A lore stable search for "em28xx PAL analog TV" does not show
this patch being discussed or rejected. An older, different driver fix
("media: cx25840: Fix NTSC-J, PAL-N, and SECAM standards") shows up as
AUTOSEL material. That is a different commit and is not evidence about
this patch.

## Phase 5: Code paths

**Step 5.1**
Record: Only `em2828X_decoder_set_std()` is modified. It is static in
`em28xx-video.c`.

**Step 5.2**
Record: Callers in this tree:
- `video_mux()` (`em28xx-video.c:1461`), only when `dev->board.decoder
  == EM28XX_BUILTIN`. `video_mux()` is called from `vidioc_s_input()`
  (`VIDIOC_S_INPUT`, line 1869) and once at init (`video_mux(dev, 0)`,
  line 2900). Init selects input 0. On the 935/955/975 boards input 0 is
  composite (`vmux` 0), so init does not take the television arm.
- `vidioc_s_std()` (line 1756), `VIDIOC_S_STD`, under the same
  `EM28XX_BUILTIN` check.

Both ioctls are the normal V4L2 capture path. Unprivileged users who can
open `/dev/video*` can reach them. This is not a privilege boundary.

**Step 5.3**
Record: The function calls `em28xx_write_reg()` for the decoder register
block, plus `dev_dbg` / `dev_err`. No locks, no allocation.

**Step 5.4**
Record: Userspace `VIDIOC_S_STD` with a 625-line norm (PAL), then
`VIDIOC_S_INPUT` for the television input (index 2, `vmux` 2), or the
reverse order, calls `em2828X_decoder_set_std()` with `norm &
V4L2_STD_625_50` and `vmux == EM2828X_TELEVISION`. That is the ordinary
analog-TV capture setup on the HVR-935 and HVR-975. At probe,
`v4l2->norm` is set to `-1` (line 2882), which takes the NTSC branch
because `V4L2_STD_525_60` is tested first. PAL programming happens when
userspace sets the standard.

**Step 5.5**
Record: `0x7A07` is written in three places in this tree: NTSC common
path `0x60`, PAL composite `0x2f`, PAL S-Video `0x20`. The PAL
television arm is the only standard/input combination that skips it. No
sibling driver in this diff.

## Phase 6: This tree

**Step 6.1**
Record: This checkout is Linux 7.3.6 (`git describe HEAD` = `v7.3.6`,
Makefile `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6, HEAD `1a0388846138`
"Linux 7.3.6"). The buggy PAL television block is at `em28xx-
video.c:431-442` and does not write `0x7A07`. The bug has been in the
tree since the em2828X support landed in v7.3.

**Step 6.2**
Record: The local function matches the patch context line for line. `git
apply --check` exits 0. Clean apply, no rework.

**Step 6.3**
Record: No other commit in this tree's history of the file adds `0x7A07`
on the PAL television path. `53637d9250df` is not an ancestor of HEAD.

## Phase 7: Subsystem

**Step 7.1**
Record: `drivers/media/usb/em28xx/` — USB analog/digital TV capture.
Criticality: IMPORTANT for owners of these tuners, peripheral relative
to the core kernel. The broken path is three Hauppauge em2828X boards,
and only their PAL television input.

**Step 7.2**
Record: The file is still actively changed (vb2 and V4L core adaptations
through November 2026). The decoder table itself has not been touched
since it was added in March 2026, so the omission has been the behaviour
for the whole life of the feature in this series.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and input-specific. Hauppauge WinTV-HVR-935 and
HVR-975 users capturing PAL analog TV. Composite, S-Video, NTSC
television, and every non-em2828X em28xx board stay on the existing
register lists.

**Step 8.2**
Record: Trigger is deterministic, not a race: select the television
input and a PAL/625 standard, then capture. That is the normal use of
analog TV in PAL countries. Any process that can open the video device
can do it. It does not require a special error path or memory pressure.

**Step 8.3**
Record: Failure mode is swapped red and blue chroma on the captured
picture. The device still streams; the picture is the wrong colours on
every frame, including recordings. Severity is functional and persistent
for that mode. It is not an oops, hang, or security bug. Stable rules
list hardware quirks and other "oh, that's not good" issues alongside
crashes, and this is that class: a missed decoder register that makes
the advertised analog-TV input decode incorrectly.

**Step 8.4**
Record: Benefit is correct PAL colour for the people who use this input.
Risk is one extra register write of a value already used for PAL
composite on the same chip, on the path that is already wrong. The ratio
favours backporting.

## Phase 9: Synthesis

**Step 9.1**
For backporting:
- Real, deterministic, user-visible bug on hardware this tree already
  supports.
- One line, already in mainline, applied by the V4L maintainer, tested
  by the driver author on the hardware.
- Applies cleanly to 7.3.6. The introducing commit is in this tree. No
  dependencies.
- Fits the stable rule for a hardware quirk / "oh, that's not good" bug
  that bothers users. Under 100 lines. No new API or feature.

Against:
- Narrow population (PAL television on two or three Hauppauge models).
- No third-party Tested-by and no public review replies.
- Not a crash, hang, corruption of stored data, or security issue.
- The register's meaning is not documented in-tree; correctness rests on
  the author's hardware test and on the matching composite value.

Unresolved: no datasheet in-tree for `0x7A07`, so the chroma-swap
mechanism is the author's measurement, not an independent register
decode. That does not outweigh the tested one-line fix.

**Step 9.2**
1. Obviously correct and tested? PASS. One register write copied from
   the working PAL composite block; author states decoding is correct;
   maintainer committed it; context matches this tree.
2. Fixes a real bug that affects users? PASS. PAL analog TV on the
   HVR-935/975 shows swapped red/blue until this write.
3. Important issue? PASS as a hardware-configuration bug of the "oh,
   that's not good" / hardware-quirk kind in
   `Documentation/process/stable-kernel-rules.rst`. Severity is wrong
   video, not a crash.
4. Small and contained? PASS. +1 line in one function.
5. No new features or APIs? PASS. Same ioctl behaviour, corrected
   register programming.
6. Can apply to the local tree? PASS. `git apply --check` succeeded.
   Buggy code is present; the fix commit is not.

**Step 9.3**
Record: Hardware workaround for an existing driver and existing boards.
Not a new device ID, not a new driver, not a DT or build or
documentation change.

**Step 9.4**
This 7.3.6 tree contains the em2828X PAL television setup and is missing
`0x7A07 = 0x2f`. Every PAL analog-TV capture on the affected Hauppauge
boards decodes with red and blue swapped. The mainline fix is a single
tested register write, it applies without edits, and it does not change
any other input or standard.

**YES**

Verification:
- [Phase 1] `git show 53637d9250df`: subject, body, and both Signed-off-
  by lines match the review commit; no Fixes/Reported-by/Cc: stable
  tags.
- [Phase 2] Diff is one added `em28xx_write_reg(dev, 0x7A07, 0x2f)` in
  the PAL `EM2828X_TELEVISION` arm. Local file lines 419-454 confirm
  composite has `0x2f`, television does not, S-Video has `0x20`, NTSC
  sets `0x60` for all inputs.
- [Phase 2] `git apply --check` of `53637d9250df` exited 0.
- [Phase 3] `git blame -L 407,454 -- drivers/media/usb/em28xx/em28xx-
  video.c`: block introduced by `8e53399c63c31`. `git merge-base --is-
  ancestor 8e53399c63c31 HEAD` and `v7.3` both succeed.
- [Phase 3] `git merge-base --is-ancestor 53637d9250df HEAD` exits 1.
  `git log -L 360,461:...` shows no later edit of the function in this
  tree.
- [Phase 3] Author history: `git log --author='Bradford Love' --
  drivers/media/usb/em28xx/` includes the bridge and the 935/955/975
  board commits.
- [Phase 4] `b4 dig -c 53637d9250df` → https://patch.msgid.link/20260825
  191639.755480-2-brad@nextdimension.cc. `b4 dig -a`: v1 only. `b4 dig
  -w`: linux-media and hverkuil+cisco@kernel.org.
- [Phase 4] Fetched the lore thread: cover letter plus patch, no review
  replies. GitHub commit message matches. Mainline file snapshot shows
  `0x7A07, 0x2f` present in the television arm (lines matching the
  patch).
- [Phase 4] Stable lore search returned no discussion of this patch.
- [Phase 5] Call sites: `video_mux` at 1461 (from `vidioc_s_input` and
  init) and `vidioc_s_std` at 1756, both gated on `EM28XX_BUILTIN`.
  Board tables at `em28xx-cards.c` 2724-2820 set television `vmux` to 2,
  which is `EM2828X_TELEVISION`. `em28xx_analogtv_supported()` lists the
  three Hauppauge models.
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile 7.3.6; HEAD commit
  "Linux 7.3.6" dated 2026-11-23. v7.3 tag is 2026-10-18. Fix CommitDate
  is 2026-09-08 and was pulled for v7.4, so 7.3.y does not contain it.
- [Phase 7] Path is `drivers/media/usb/em28xx/`. Stable rules read from
  `Documentation/process/stable-kernel-rules.rst` (hardware quirk and
  "oh, that's not good" are listed).
- [Phase 8] Trigger is `VIDIOC_S_STD` (PAL) plus television input.
  Failure is swapped chroma, every frame.
- UNVERIFIED: No in-tree datasheet for register `0x7A07`; the chroma
  effect is the author's hardware report. No third-party Tested-by on
  the thread.

 drivers/media/usb/em28xx/em28xx-video.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/em28xx/em28xx-video.c b/drivers/media/usb/em28xx/em28xx-video.c
index e708d483137e2..4231eba5be98a 100644
--- a/drivers/media/usb/em28xx/em28xx-video.c
+++ b/drivers/media/usb/em28xx/em28xx-video.c
@@ -431,6 +431,7 @@ static void em2828X_decoder_set_std(struct em28xx *dev, v4l2_std_id norm)
 		} else if (INPUT(dev->ctl_input)->vmux == EM2828X_TELEVISION) {
 			em28xx_write_reg(dev, 0x7A00, 0x32);
 			em28xx_write_reg(dev, 0x7A03, 0x09);
+			em28xx_write_reg(dev, 0x7A07, 0x2f);
 			em28xx_write_reg(dev, 0x7A30, 0x2a);
 			em28xx_write_reg(dev, 0x7A80, 0x03);
 			em28xx_write_reg(dev, 0x7A20, 0x35);
-- 
2.53.0

