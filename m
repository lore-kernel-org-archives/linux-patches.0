Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874643;
	b=BBK5j3k25vN3fMaXcy+rnmv+b3y9h/sJARkHgtZSN8jj2QbESZrgzWq9CfOn+X4oymmj
	 LVo6g33KdoqKi7GKY8mITQMsVEreYAKt1mOYz3JMGzdVyQA+kzE8dJRjbtl939a5JEH5e
	 FWj7/8Ovjp6WdERz8T8CxyG0XsGqe6hiwatUUgMqPrrDhCd9y1t+3l/jS6E8ztjIWq1GT
	 d8+MY/y21iF2CKJASQ6F+ru4M1v+9d8dBUIgv1xji0wGOFW3lDfhp/YAADRdfRoJflFTq
	 ehCbwqle84pt8K9TXeEVE5S9Wgj6ypeptGYMKTxlQyFKrE/DmvhslcWEbJqINQ0dPhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y2GiDSSzM5pKKQLv41IWRPJtspHg9a6iCNZ+sSrgPcI=;
	b=4BQm+lueMW/KuUg+LUsagoMTeerNVQacqYzWgt/Qz5F6N9+WdTLCRW7zIVwvlS6pZMHs
	 k1ok9e+sa3KiYNiYOckyTcaeDel4OUO6Mzc0wx/PTg08YUaQdDwwzhn7DiXS5Fhy4Tnqi
	 bUo630EN1o06lqrSXGDUsdrzfI8Wrnx3ZMnNshfzn3UZpJgLflQblt6cZhfXKc0v3LaHt
	 X4kL3Pl0fm/ndTCiU3Od1jgD5nWwx54ELPhwYW5Zhi0imeXiDDS5J6NqoyWi+zy3Aqjd6
	 vOZbZZZli2G5FkOr6OXxI0ZmLr7X6bEfmBDMmg4TbQgazy5+RE0IqCEAhV341djmNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZcrMZvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4671606B86B;
	Mon, 21 Dec 2026 17:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZcrMZvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4599F1F000DE;
	Mon, 21 Dec 2026 17:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874643;
	bh=Y2GiDSSzM5pKKQLv41IWRPJtspHg9a6iCNZ+sSrgPcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kZcrMZvF/rKvcPT2Sw+BCxdd7ZD5RXygJHbErLT/v5IYGhhfunKSeROJLQPh8UKdL
	 laS2YK2xHrW1wh77fIiAiM147HaBpkFjsSAxABe7zxRCfm54B5LE7rCXDJ//YBJ3rE
	 hWdVBlq7+gbfdz25rn2LP0opLRpcbir2mySnDbfuWdyUuNiZXoKumkF96ijFW1KFjk
	 nZ3Rwf3a0NuI3TI78EHUzTXTHGH2FO5CssAPgZzX6a/NtJ+DbWRNqpqwqINhnRBN6F
	 PPVaQrF8FiTsMYoOi7NdMnHHljWZfdWkwJLL4/htM+KOVNDCKlGqmEoZbz2uRHHZLQ
	 3UlFcGmihYGjA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Lars Ljung <lars@matholka.se>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] media: usb: em28xx: check if vbi is supported before calling vb2_queue_init
Date: Mon, 21 Dec 2026 12:01:36 -0500
Message-ID: <20261221171316.1184659-781-sashal@kernel.org>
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

From: Hans Verkuil <hverkuil+cisco@kernel.org>

[ Upstream commit 65ed6e9e3fe20c25a5c293d905a5bdd08137f702 ]

If the device does not support vbi, then the vbi queue is still
initialized with vb2_queue_init(), which fails with a WARNing because
the q->lock pointer is never set.

Only call vb2_queue_init for the vbi queue if vbi is actually
supported.

Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Tested-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Reported-by: Lars Ljung <lars@matholka.se>
Closes: https://lore.kernel.org/linux-media/8ede91cc-b505-458a-94ef-fb02270f9701@matholka.se/T/#u
Reviewed-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The VBI queue warning is present in this 7.3.6 tree and the three-line
fix is not. It should be backported.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [media: usb: em28xx] [check] [skip
`vb2_queue_init()` for the VBI queue unless the device supports VBI].

**Step 1.2.** Record:
- Reported-by: Lars Ljung `<lars@matholka.se>` (one real user)
- Closes: `https://lore.kernel.org/linux-media/8ede91cc-b505-458a-94ef-
  fb02270f9701@matholka.se/T/#u`
- Tested-by: Hans Verkuil
- Reviewed-by: Sakari Ailus `<sakari.ailus@linux.intel.com>`
- Signed-off-by: Hans Verkuil (author and committer)
- No Fixes: tag and no Cc: stable (expected for this review)
- Upstream commit `65ed6e9e3fe2`, author 2026-07-31, committed
  2026-09-08. Not an ancestor of this tree.

**Step 1.3.** Record: Devices without VBI still run `vb2_queue_init()`
on `vb_vbiq`. That queue’s `lock` is never set, so init hits a `WARN_ON`
and returns an error. The fix only initializes the VBI queue when
`em28xx_vbi_supported()` is true. The report is a Pinnacle PCTV USB2
(2304:0208, EM2710/2820) on Ubuntu 7.0.0-28. The log shows `WARNING:
.../videobuf2-core.c:2645 at vb2_core_queue_init`, then “V4L2 extension
successfully initialized”. The reporter’s capture failure was a separate
problem; this change only stops the warning.

**Step 1.4.** Record: Not a hidden fix. The subject and body describe
the warning directly.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/media/usb/em28xx/em28xx-video.c`, +3/0.
Function: `em28xx_vb2_setup()`. Single-file surgical change.

**Step 2.2.** Record: After the video queue is initialized, the old code
always filled and initialized `v4l2->vb_vbiq`. The new code returns 0
when `!em28xx_vbi_supported(dev)` and leaves the VBI path unchanged when
VBI is supported. This is the device-init path, not an error-recovery
path.

**Step 2.3.** Record: Logic / correctness. `q->lock` is assigned only
inside `if (em28xx_vbi_supported(dev) == 1)` (line 3002), before
`em28xx_vb2_setup()`. `vb2_core_queue_init()` does `if
(WARN_ON(!q->lock)) return -EINVAL;` at lines 2644–2646.
`em28xx_vbi_supported()` returns 0 for `disable_vbi`, webcams, and every
chip other than EM2860, EM2883, or a built-in decoder. EM2710/2820 is in
that set. The helper returns only 0 or 1, so `!em28xx_vbi_supported()`
matches the existing `== 1` checks.

**Step 2.4.** Record: Obviously correct and minimal. VBI-capable devices
keep the old path. Unsupported devices never register `vbi_dev`, and
fini only calls `vb2_video_unregister_device()` if that node is
registered, so an uninitialized `vb_vbiq` is not released. The caller
ignores `em28xx_vb2_setup()`’s return, so today’s `-EINVAL` does not
fail probe; after the fix the same call returns 0. No new API, no lock-
order change.

## Phase 3: Git history

**Step 3.1.** Record: The unconditional VBI `vb2_queue_init()` comes
from `d3829fadc461` (Devin Heitmueller, 2013-01-04). The missing lock is
from `d4352f3639d7` (Hans Verkuil, 2015-03-09): the lock is set only
when the VBI node is registered. The warning itself comes from
`b70886ff5833` (2025-12-18, “media: vb2: drop wait_prepare/finish
callbacks”), which made `q->lock` mandatory. That commit is an ancestor
of HEAD. The same check was introduced more loosely by `c780d01cf1a6`
(2024-10-12), also in this tree.

**Step 3.2.** Record: No Fixes: tag. The bug becomes user-visible once
`vb2_core_queue_init()` rejects a NULL lock, which this tree does.

**Step 3.3.** Record: Recent em28xx-video history (`748b6ef3cb97`,
`d4855cfbaf1c`, `7c8bf63b7937`, and others) does not touch this check.
`d4855cfbaf1c` fixes a different VBI capability-bit bug. Standalone
patch, not “patch X/Y”.

**Step 3.4.** Record: Hans Verkuil maintains videobuf2 and has a long
em28xx history in this file. Sakari Ailus reviewed the patch. No related
series from the same change.

**Step 3.5.** Record: Depends only on `em28xx_vbi_supported()` and the
existing `vb2_queue_init()` lock check, both present. Applies on its
own. A later October 2026 syzbot RFC moves queue init earlier and also
adds this guard; that is a different bug (release of a never-initialized
queue on a failed probe). This commit does not need it.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c 65ed6e9e3fe2` did not match a series by
patch-id (lore search error, then no patch-id hit). Direct fetch of the
submission did: `https://lore.kernel.org/linux-
media/3e01154b-ab4d-4cb3-90d7-a5dce4e5b2c4@kernel.org/` — a single
`[PATCH]`, same diff, no revisions. Sakari replied Reviewed-by on
2026-09-08 with no changes requested: `https://lore.kernel.org/linux-
media/ap_7uv05fa4fTk92@valkosipuli.retiisi.eu/`. No NAK. No reviewer Cc:
stable.

**Step 4.2.** Record: Sent to linux-media, Cc Lars Ljung. Reviewed by
Sakari Ailus. Committed by Hans Verkuil.

**Step 4.3.** Record: Bug report 2026-07-30, `Message-ID
<8ede91cc-b505-458a-94ef-fb02270f9701@matholka.se>`. One user, Pinnacle
PCTV USB2, chip “em2710/2820”, saa7115 decoder (not the built-in
decoder, so VBI is unsupported). Full WARNING at
`videobuf2-core.c:2645`, which is the same line in this tree. Probe then
prints success. The reporter’s own `em28xx_vbi_supported()` check
silenced the warning. Capture still failed for another reason.

**Step 4.4.** Record: Not a multi-patch series. The later syzbot RFC
includes this guard plus a larger init reorder; it is not a
prerequisite.

**Step 4.5.** Record: A stable-list search for “em28xx vbi
vb2_queue_init” did not find this patch nominated or rejected. The only
em28xx hit was an unrelated AUTOSEL mail.

## Phase 5: Call chain

**Step 5.1.** Record: `em28xx_vb2_setup()` only.

**Step 5.2.** Record: One caller, `em28xx_v4l2_init()` line 3073, return
value ignored. That function is `v4l2_ops.init`. It runs from
`em28xx_init_extension()` during USB probe (`request_module_async()` in
`em28xx-cards.c`) and again if the v4l module registers later
(`em28xx_register_extension()`).

**Step 5.3.** Record: Sets vb2 queue fields and calls `vb2_queue_init()`
→ `vb2_queue_init_name()` → `vb2_core_queue_init()`. No extra
allocations on the VBI path before the lock check; the WARN returns
before list and mutex init.

**Step 5.4.** Record: Reachable on every probe of an em28xx device with
video. Not a raw unprivileged syscall, but every owner of a non-VBI
em28xx device hits it at plug-in or boot. `v4l2` is `kzalloc_obj()`’d,
so `vb_vbiq.lock` starts NULL.

**Step 5.5.** Record: The same `em28xx_vbi_supported()` gate is already
used for the VBI video node, media entity, and VINCTRL setup. Only queue
init was missing the gate. No sibling driver in this change.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `em28xx_vb2_setup()` still always calls
`vb2_queue_init()` on the VBI queue (lines 1413–1425). The NULL-lock
`WARN_ON` is at `videobuf2-core.c:2645`. The bug is in this tree.
`65ed6e9e3fe2` exists as an object but `git merge-base --is-ancestor`
says it is not in HEAD. It was committed 2026-09-08, after Linux 7.3-rc1
(2026-08-30), and went out in the v7.4 media pull.

**Step 6.2.** Record: The pre-change context matches this file. Clean
apply, no rework.

**Step 6.3.** Record: No other commit in this file adds the early
return. `git log --grep` for the subject on this path is empty.

## Phase 7: Subsystem

**Step 7.1.** Record: USB media driver (`CONFIG_VIDEO_EM28XX_V4L2`), not
staging. Criticality: IMPORTANT for owners of Empia capture devices,
peripheral for everyone else.

**Step 7.2.** Record: The driver is still maintained (several 2026 fixes
in this file). The warning is from the December 2025 vb2 lock
requirement meeting old init code, not from a brand-new driver.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. Every em28xx video device that is
not EM2860, EM2883, or a built-in decoder, including webcams and the
reported PCTV USB2.

**Step 8.2.** Record: Every probe. Common for that hardware. Needs the
device (or the module binding to it), not a generic unprivileged
syscall.

**Step 8.3.** Record: `WARN_ON(!q->lock)` prints a stack trace and, with
`CONFIG_BUG`, taints the kernel (`BUGFLAG_TAINT(TAINT_WARN)` in
`include/asm-generic/bug.h`). Probe still succeeds because the return
value is ignored. `panic_on_warn` would turn it into a panic; that is
config-dependent and was not what the reporter hit. Severity: HIGH as a
tainting warning on a routine probe path, not a functional capture
failure.

**Step 8.4.** Record: Benefit is high for em28xx users (warning and
taint on every plug-in of the common non-VBI chips). Risk is very low
(three lines, same predicate the driver already uses, no behavior change
for VBI devices). Favorable ratio.

## Phase 9: Synthesis

**Step 9.1.** For: real user report with a stack trace that matches this
tree line-for-line; fires on every probe of the majority of em28xx
chips; taints the kernel; three-line fix; tested by the vb2 maintainer;
reviewed by Sakari Ailus; code and prerequisite are in 7.3.6; the fix is
not; clean apply.

Against: probe still succeeds, so this is not a crash, hang, or data
corruption in the default config; it does not fix the reporter’s
separate capture failure; no explicit stable nomination.

Unresolved: none that affect the decision. The October 2026 syzbot init-
order bug is a different patch.

**Step 9.2.**
1. Obviously correct and tested? PASS. Same helper as the rest of the
   driver; author tested; maintainer reviewed.
2. Fixes a real bug that affects users? PASS. Reproduced on PCTV USB2;
   same code in 7.3.6.
3. Important? PASS. Routine-probe `WARN_ON` that taints the kernel. Not
   a default-config oops.
4. Small and contained? PASS. +3 lines, one function.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Context matches `em28xx_vb2_setup()`.

**Step 9.3.** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4.** Backport it to this 7.3.6 tree. The VBI queue is
initialized without the lock that videobuf2 now requires, on hardware
that never uses that queue, and the resulting warning is what the user
hit.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message and from
  `git show 65ed6e9e3fe2` (author 2026-07-31, committer 2026-09-08,
  Reported-by Lars Ljung, Tested-by Hans Verkuil, Reviewed-by Sakari
  Ailus, Closes lore URL). No Fixes: and no Cc: stable.
- [Phase 2] Diff is +3 in `em28xx_vb2_setup()`: return 0 when VBI is
  unsupported, before the second `vb2_queue_init()`.
- [Phase 2] `em28xx_vbi_supported()` (lines 152–170) returns 0 for
  webcams, `disable_vbi`, and chips other than EM2860, EM2883, or
  `EM28XX_BUILTIN`. EM2820 is chip id 18, not in that set.
- [Phase 2] Lock is set only at line 3002, inside `if
  (em28xx_vbi_supported(dev) == 1)`. `vb2_core_queue_init()` lines
  2644–2646: `WARN_ON(!q->lock)` then `-EINVAL`.
- [Phase 2] `em28xx_v4l2_init()` line 3073 ignores the return. Fini
  releases the VBI queue only if `video_is_registered(&v4l2->vbi_dev)`.
- [Phase 3] `git blame` on `em28xx_vb2_setup()`: unconditional VBI init
  from `d3829fadc461` (2013). Lock assignment from `d4352f3639d7`
  (2015).
- [Phase 3] `b70886ff5833` (2025-12-18) made `q->lock` mandatory; `git
  merge-base --is-ancestor` confirms it is in HEAD. `c780d01cf1a6` is
  also in HEAD.
- [Phase 3] `git log --oneline -20 -- drivers/media/usb/em28xx/em28xx-
  video.c`: no existing copy of this fix. `git log --grep` for the
  subject on that path is empty.
- [Phase 4] Bug report fetched: PCTV USB2, EM2710/2820, WARNING at
  `videobuf2-core.c:2645`, then “successfully initialized”. Reporter
  said a local `em28xx_vbi_supported()` check silenced it and that
  capture still failed for another reason.
- [Phase 4] Patch submission `3e01154b-ab4d-4cb3-90d7-a5dce4e5b2c4` is a
  single v1 with the same three lines. Sakari Ailus replied Reviewed-by
  only. `b4 dig -c 65ed6e9e3fe2` did not match by patch-id.
- [Phase 4] Stable-list search found no discussion of this patch
  (unrelated AUTOSEL em28xx mail only).
- [Phase 5] Callers: `em28xx_v4l2_init` → `v4l2_ops.init` →
  `em28xx_init_extension()` from `em28xx-cards.c`
  `request_module_async()` and from `em28xx_register_extension()`.
  `v4l2` comes from `kzalloc_obj()`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Fix commit is in the object
  store but is not an ancestor of HEAD. Local `em28xx_vb2_setup()` still
  matches the pre-patch context.
- [Phase 8] `WARN_ON` in `include/asm-generic/bug.h` uses
  `BUGFLAG_TAINT(TAINT_WARN)` when `CONFIG_BUG` is enabled.
- UNVERIFIED: Whether the reporter’s separate capture failure has its
  own fix. It does not change this warning fix.

**YES**

 drivers/media/usb/em28xx/em28xx-video.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/usb/em28xx/em28xx-video.c b/drivers/media/usb/em28xx/em28xx-video.c
index 4231eba5be98a..330f39080ddea 100644
--- a/drivers/media/usb/em28xx/em28xx-video.c
+++ b/drivers/media/usb/em28xx/em28xx-video.c
@@ -1411,6 +1411,9 @@ static int em28xx_vb2_setup(struct em28xx *dev)
 	if (rc < 0)
 		return rc;
 
+	if (!em28xx_vbi_supported(dev))
+		return 0;
+
 	/* Setup Videobuf2 for VBI capture */
 	q = &v4l2->vb_vbiq;
 	q->type = V4L2_BUF_TYPE_VBI_CAPTURE;
-- 
2.53.0

