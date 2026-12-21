Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874019;
	b=wxoImbzje3HKhKLjT+OrjVS0q6v2PMHtrVQbtlKsSgfDmZbmLPgbiPu9YTViiT23kUHh
	 1O3kH9V6zW3NzOFqXyYDlqLJexLjkHZT5X0V2ivODr5rU3nLqhe5GtjTvY2iKHFi87n/e
	 nXPbYxHqvpWfCl44ltMWqUlhFVE4Yp/6U2GljX4dk0lQoN/PW/G0b4oOVOCp2yX7YJ1hd
	 sbbJ7A4bSyoGmag3ltjYmwyEMNoNphJZvMYsCE/fXCCEjz6hK3iOCNuw/a2mfrxgg1lYV
	 HWlimtBMKwi9Ieq1Xds5cHIx8nwDUML4IhVkaDFb2H8Ib2dwpk9vj6tqeTkr5eASsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jQd357KEgM1n+aVBdHAOe0SkfP0uvmvXU1t6S48smMo=;
	b=ZXdbiopUQYcim7u75ZFgrNRUgkVf043pJynBijWniL/6IQVGjzGkHmQId1DaztF+EvFX
	 QW0ET5We1C4C+EBBiuFvpUI6n0dtgaxeZ0LhgBZeTlcc+TNrQWAL+9O7179BaaTi7ElOu
	 9P4oGV5aD4fVX7masXweDt77UiWabhpMG5nwnYH3fo/Cspny9xGakf5NS1cJf+HghYOTn
	 VAQEvUxJaAPXGqv5w+fZOSYRfdrrM6g7GXS3YCkTpGTA8LuJectQp4Da9HJtzkePOtP0H
	 8AbxOoPE6f0umlVNh/N68/dgKFWEWvXpAQcjuSCs1QU7E4Jpobv3Y23/0+Dcb/ZZOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h2dWu/qd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B746075AF0;
	Mon, 21 Dec 2026 17:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2dWu/qd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 618621F000E4;
	Mon, 21 Dec 2026 17:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874019;
	bh=jQd357KEgM1n+aVBdHAOe0SkfP0uvmvXU1t6S48smMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h2dWu/qdFxHTi8krU9zbCbMa5gIiJ0M7e+7yUgUKZjvsbANL9E3yhMrlmWGf+lxVb
	 u4mTpZC1fAROasAE4XK5C+qKhfWihfGPKpe/7ZzW7qT3Z1TBruMTZsh/i6u4Sr+ns6
	 KC3xo2yJGUScqbGao8b5dpl+Lirajb4WTEaewg9ytd+YFLT9vsIX3A0aW9koi7CqjG
	 pvvJCglAJe6MQTCv+yXKwmInvuBv2B2IkKq2FI/3kI0jxInsPaOaJq+EpUyp8h6Rgy
	 STJoO1BNrUqUybhN0DCag/zSkJyIxPcALvKSdudHKnrmLsUSWvz0PmfqWQSvY+rwza
	 gegwLc4+O8/sA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] media: synopsys: hdmirx: stop logging a missing signal at error level
Date: Mon, 21 Dec 2026 11:55:50 -0500
Message-ID: <20261221171316.1184659-435-sashal@kernel.org>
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

From: Sascha Hauer <s.hauer@pengutronix.de>

[ Upstream commit 760e3b055c501ba3b99626846851339d88558b6a ]

hdmirx_query_dv_timings() refuses with -ENOLINK while the source is not
driving the connector's +5V line and with -ENOLCK while the receiver has
not locked, and prints both at v4l2_err level. Neither is a driver error.
They are the two states a receiver sits in whenever nothing is plugged
in, and the way userspace waits for a source is to poll until they clear,
so an application doing the expected thing fills the kernel log.

Both states are now reported through VIDIOC_ENUMINPUT as
V4L2_IN_ST_NO_POWER and V4L2_IN_ST_NO_SIGNAL, from the same two helpers,
so the prints no longer carry anything userspace cannot ask for. Drop
them to v4l2_dbg level 1, where the other non-error outcome of this
function, timings out of range, already is.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Sascha Hauer <s.hauer@pengutronix.de>
Reviewed-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `760e3b055c50` to the checked-out **Linux v7.3.6** tree. An
application waiting for HDMI input can generate one kernel error per
timing query while the cable is absent or the receiver is acquiring
lock. The two-line change suppresses those routine messages by default,
retains them at debug level 1, and preserves both documented ioctl
results. It applies cleanly without the adjacent input-status patch.
[Local timing-query handler](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:496) · [V4L2
ioctl contract](/home/sasha/linux-cve/Documentation/userspace-
api/media/v4l/vidioc-query-dv-timings.rst:57)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `media: synopsys: hdmirx`. Action `stop
logging`. The intent is to lower the severity of two expected receiver
states. |
| 1.2 Tags | `Assisted-by: Claude:claude-opus-5` · `Signed-off-by:
Sascha Hauer <s.hauer@pengutronix.de>` · `Reviewed-by: Dmitry Osipenko
<dmitry.osipenko@collabora.com>` · `Signed-off-by: Hans Verkuil
<hverkuil+cisco@kernel.org>`. These are all four trailers. |
| 1.3 Body | The author describes repeated timing queries filling the
kernel log while userspace waits for a source. The driver correctly
returns `-ENOLINK` for absent source power and `-ENOLCK` for lack of
lock. The unconditional error print on each return causes the problem.
The message gives no affected version or crash trace. |
| 1.4 Hidden fix | The operational effect is explicit. Repeated queries
produce repeated error records during normal use. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c`, with two
insertions and two deletions in `hdmirx_query_dv_timings()`. |
| 2.2 Behavior | In the single hunk, the no-link branch changes its
print to `v4l2_dbg(1, debug, …)` and returns `-ENOLINK`. The no-lock
branch makes the same change and returns `-ENOLCK`. |
| 2.3 Mechanism | `v4l2_err` emits `KERN_ERR` on every call.
`v4l2_dbg(1, …)` emits `KERN_DEBUG` when `debug >= 1`. The driver's
`debug` parameter defaults to zero. [Logging macros](/home/sasha/linux-
cve/include/media/v4l2-common.h:57) · [Driver
parameter](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:53) |
| 2.4 Quality | The edit is confined to the two logging calls. The
diagnostic trade-off is that operators must enable driver debugging to
see these messages in the log. Applications still receive the precise
reason on every query. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both prints came from `7b59b132ad439`, which introduced
the HDMI input driver. Ancestry checks place it outside v6.14, in
v6.15-rc1 and v6.15, and in local `HEAD`. Its first mainline release was
v6.15. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. Inspection
of the introducing commit independently confirmed both original print-
and-return pairs. |
| 3.3 File history | Recent local changes include `d054be8f78605` for
pixel-clock calculation and `ecb28e53fe854` for the 5 V detection IRQ.
Both error prints survive those changes. Upstream, `d029dfa8170b5`
immediately precedes the candidate and adds `VIDIOC_ENUMINPUT` status
reporting. |
| 3.4 Author | The path-limited author search found this candidate by
Sascha Hauer in upstream Synopsys driver history. Hauer also signed off
the companion status patch. `MAINTAINERS` lists reviewer Dmitry Osipenko
as the HDMI RX driver maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:26545) |
| 3.5 Dependencies | `d029dfa8170b5` supplies the status flags mentioned
in the commit message. Its changes are confined to
`hdmirx_enum_input()`. The candidate uses the existing debug parameter
and macros, and its two return codes already convey both states on
v7.3.6. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to v1,
patch 3/3, posted September 21, 2026. The revision search found only v1.
Osipenko replied with `Reviewed-by` on September 22. The retrieved
thread contains no objection or requested revision to patch 3.
[Submission](https://lore.kernel.org/linux-media/20260921-hdmirx-
fixes-v1-3-495be0beaf93@pengutronix.de/) ·
[Review](https://lore.kernel.org/linux-
media/b636eebe-552c-404d-8cea-3ae2d29ce4b8@collabora.com/) |
| 4.2 Recipients | The submission went to Dmitry Osipenko, Mauro
Carvalho Chehab, Shreeya Patel, Hans Verkuil, and Dingxian Wen. Copies
went to `linux-media`, `kernel@collabora.com`, `linux-kernel`, and
Sascha Hauer. |
| 4.3 Report | The cover letter says the problems were found during
RK3588 board bring-up and specifically describes polling filling the
log. The thread gives no affected-user count or independent hardware
test result for patch 3. [Cover letter](https://lore.kernel.org/linux-
media/20260921-hdmirx-fixes-v1-0-495be0beaf93@pengutronix.de/) |
| 4.4 Series | Patch 1 fixes pixel-clock calculation. Patch 2 exposes
cable and lock status through `VIDIOC_ENUMINPUT`. The author grouped
patches 2 and 3 together. The standalone application and callback tests
below establish that patch 3 delivers its logging fix on this tree
independently. |
| 4.5 Stable discussion | The retrieved thread explicitly nominates
patch 1 for stable. It contains no such request or objection for patch
3. A separate stable-list discussion remains unverified because the
archive searches returned HTTP errors. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed function | `hdmirx_query_dv_timings()` is the sole
modified function. |
| 5.2 Caller | The driver registers it as `.vidioc_query_dv_timings`.
The V4L2 ioctl table dispatches `VIDIOC_QUERY_DV_TIMINGS` to that
callback in the calling process. [Driver
registration](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:1695) · [Core
dispatch](/home/sasha/linux-
cve/drivers/media/v4l2-core/v4l2-ioctl.c:2996) |
| 5.3 Callees | `port_no_link()` checks the source’s 5 V GPIO through
`tx_5v_power_present()`. If power is present, `signal_not_lock()` reads
the hardware lock indicators. Either early return precedes
`hdmirx_get_detected_timings()` and timing validation. [Power and lock
checks](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:226) |
| 5.4 Reachability | A process with access to the registered video node
can issue the ioctl through `video_ioctl2()`, `video_usercopy()`, the
core dispatcher, and the driver callback. This query has no driver-
specific capability check or streaming prerequisite. Polling here means
issuing the timing query repeatedly. [File
operations](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:1719) · [Core
ioctl entry](/home/sasha/linux-
cve/drivers/media/v4l2-core/v4l2-ioctl.c:3531) |
| 5.5 Similar handling | The same handler already uses debug level 1 for
out-of-range timings. The ADV7604 and ADV7842 receiver drivers also use
level 1 for missing-signal diagnostics. [ADV7604](/home/sasha/linux-
cve/drivers/media/i2c/adv7604.c:1577) · [ADV7842](/home/sasha/linux-
cve/drivers/media/i2c/adv7842.c:1543) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The affected calls are at local lines 505 and 510.
[Affected branches](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:504) |
| 6.2 Application | `git apply --check --verbose` succeeded with a nine-
line offset. Applying the unmodified diff to a temporary copy of the
`HEAD` file also succeeded. The patched driver source compiled to an
x86-64 kernel object with the local build setup. |
| 6.3 Related fixes | The local pixel-clock fix addresses a different
path. The local `hdmirx_enum_input()` omits both status flags. The
timing-query errno values and both unconditional error prints are
present, establishing that the logging issue persists here. [Local input
enumeration](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:1199) |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** This is the Synopsys DesignWare HDMI
capture driver. Its local device-tree match is `rockchip,rk3588-hdmirx-
ctrler`. [Device match](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c:2809) |
| 7.2 Activity | The path history shows ongoing maintenance, including
hot-plug timing, GPIO handling, IRQ handling, and pixel-clock fixes.
Blame traces these particular prints back to the original driver. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of systems with `CONFIG_VIDEO_SYNOPSYS_HDMIRX`
and the receiver exposed as a video device. [Driver
Kconfig](/home/sasha/linux-
cve/drivers/media/platform/synopsys/hdmirx/Kconfig:3) |
| 8.2 Trigger | Each timing query that reaches either branch generates
one error record. A disconnected port alone does not issue queries. A
process permitted to open the device can encounter this during ordinary
use. |
| 8.3 Severity | **LOW per query.** Repetition creates the operational
problem observed during board bring-up. In an isolated test, 100 queries
in either state produced 100 error records before the patch. At default
debug level, the patched callback produced zero and returned the
expected errno on all 100 calls. |
| 8.4 Benefit and risk | **Moderate benefit for affected users, very low
regression risk.** The fix removes a sustained source of misleading
errors. With debug level 1, the same test retained one debug record per
query for troubleshooting. |

### Phase 9 — Stable decision

**9.1 Record:** The case for inclusion is the board bring-up report, the
verified userspace path, the maintainer’s review, and the measured
change in logging with both errno values preserved. The considerations
against inclusion are the narrow hardware scope, low per-event severity,
and reduced default log visibility. Physical-board validation of the
backport, deployment frequency, and separate stable-list discussion
remain unverified.

**9.2 Record:** I applied the checked-out tree’s stable rules, including
its criterion for a concrete problem that bothers users. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Driver-maintainer review, local
object compilation, and before/after tests of both affected branches at
debug levels 0 and 1. |
| Real user-visible bug | PASS | The board bring-up report and the local
callback test independently establish the repeated logging behavior. |
| Important enough for stable | PASS | An application waiting for input
can continuously fill the kernel log with false errors. The operational
impact comes from repetition. |
| Small and contained | PASS | Two logging calls in one function,
`+2/−2`. |
| No new feature or API | PASS | Existing debug control and ioctl
results suffice. |
| Applies to this tree | PASS | The upstream hunk applied directly to
v7.3.6. |

**9.3 Record:** No exception category applies. This qualifies as a user-
visible bug fix.

**9.4 Record:** Backport the two logging changes to v7.3.6. The existing
timing-query interface gives userspace both reasons even without the
companion `VIDIOC_ENUMINPUT` change.

### Verification

- **Phase 1.** A path-limited subject search located
  `760e3b055c501ba3b99626846851339d88558b6a`. `git show` verified its
  subject, body, four trailers, author, and committer.
- **Phase 2.** `git show --numstat`, the full hunk, `git diff --check`,
  and the local macro definitions verified the scope, log levels, debug
  threshold, and return values.
- **Phase 3.** Range-limited blame on `HEAD` and the candidate’s parent
  identified `7b59b132ad439`. `git show` and `git merge-base --is-
  ancestor` verified its contents and release ancestry. Path-limited
  file, author, and subject histories, inspection of `d029dfa8170b5`,
  and `MAINTAINERS` established the series relationship and reviewer
  role.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` matched the submission,
  identified v1 and the recipients, and retrieved the seven-message
  thread. I read the cover letter, three patches, and three reviews.
  Direct web retrieval failed, but the b4 mailbox supplied the original
  discussion. Separate stable-archive requests returned HTTP 403/404,
  leaving that search inconclusive.
- **Phase 5.** Source searches and reads traced video-node registration,
  open, ioctl dispatch, the driver callback, GPIO and register checks,
  and sibling receiver behavior. The initial ADV76xx filename lookup
  missed; the implementation was verified in `adv7604.c`. The local V4L2
  documentation confirmed both errno meanings.
- **Phase 6.** The Makefile and `git describe HEAD` agreed on v7.3.6. I
  inspected both local handlers, checked ancestry and path history, dry-
  ran the patch, applied it to a temporary copy, and compiled the
  patched source. The reviewed driver directory remained clean.
- **Phase 7.** The driver’s Kconfig, device-match table, maintainer
  entry, and path-limited history verified its hardware scope and
  maintenance activity.
- **Phase 8.** A compiled harness exercised the actual before/after
  callback bodies and local V4L2 logging macros with simulated hardware
  states and a captured `printk`. All eight combinations of revision,
  receiver state, and debug level passed, with 100 calls per
  combination. This was a callback test, not an RK3588 hardware run.
- **Phase 9.** I checked the six criteria against the local stable
  rules. The recommendation rests on the verified logging behavior,
  direct applicability, and board bring-up report.

**YES**

 drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c b/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c
index 3b9d78e69aac3..628b5d8eee0b0 100644
--- a/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c
+++ b/drivers/media/platform/synopsys/hdmirx/snps_hdmirx.c
@@ -502,12 +502,12 @@ static int hdmirx_query_dv_timings(struct file *file, void *priv,
 	int ret;
 
 	if (port_no_link(hdmirx_dev)) {
-		v4l2_err(v4l2_dev, "%s: port has no link\n", __func__);
+		v4l2_dbg(1, debug, v4l2_dev, "%s: port has no link\n", __func__);
 		return -ENOLINK;
 	}
 
 	if (signal_not_lock(hdmirx_dev)) {
-		v4l2_err(v4l2_dev, "%s: signal is not locked\n", __func__);
+		v4l2_dbg(1, debug, v4l2_dev, "%s: signal is not locked\n", __func__);
 		return -ENOLCK;
 	}
 
-- 
2.53.0

