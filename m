Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873278;
	b=GmEEVubbwX1ulNJ2t91bE8hr3R/4tC+HGBEVSSbqlraddxZc14YcmFU7IlM8vUcBKJlw
	 /4shaXQCBZwkUIR6yKD2HX/oozZixG6OqYpUEUw08/dRQ+P3L9tjQdRo32K60e9Gn/xCf
	 BaIFssuW0zj2DslvGprSUeEYUtlzeFZARR4ldYMOeWP9kbHcuUFADZgcvGXoDcISUdR8Y
	 e08j5j5JX9IInIrSJGnam8Lnkpi6ffGOKy8JGi+gXWRGTScG9cPC+FPk5SdzybDjNhleg
	 8jWsx/ZGYjLTOfBs6Y1u8VqNnC6o9qmv4nAVRnHuXQ1wfR0zVo5XarPvH3mMoAxGxeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sOtZTkJq/8mitkjZVX9O6qCS2rCF/oWCi3HLjnEihYk=;
	b=0/q8qkEFxpuPKQZggoLoKCyxOrjY5OBkEEixTYCx+bgJDMAvZ41uu9NEP3wPYfDjilg+
	 HM5kjMuKmv6R+IVqP6JIgUeP/QyRjosp1WQdnWVQOMiEtDP34k/xZhXOSyDTddMh7Gavb
	 6hOaVwhk7aMlI+PLuwpzeDgHuJZrH+a3PtUlI1uJm3KROqgbwVPPojGjOeG5MOoJdSko4
	 oVxAYJdqGZ3v8Li1NKY9RwHp4OViUTqyqVxrCavLlGKkBb/YT7Ob2FFhfBcN7YWtD0BGY
	 z/wmffSfb6fnAjy2xfP1RblOncfwxQBK+sJUrVn62IpVHOEe/jUluJezf960O6Fb0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXvrDA1T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074D560A3826;
	Mon, 21 Dec 2026 17:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXvrDA1T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44BB1F000DB;
	Mon, 21 Dec 2026 17:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873277;
	bh=sOtZTkJq/8mitkjZVX9O6qCS2rCF/oWCi3HLjnEihYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXvrDA1TO+ouXYPyJV1y3Ny71cy7Z7b65CZswjXPrYiqdUPsFCfoRW9IEAR/W1n4V
	 mUGRnamD5FRtMQ5gtsGutlU9ZzQuyamJJwpDUj0g1DAl0GDEvRG97E3yQryA65V0Dg
	 XfMg7JNUfcAaizGdnOWgIfGJP2/0Q8cWn6XfkfWxSVijzL99Etdez77nigN6pCZH33
	 tX0qWkxA2oZSDRcJsY74Cf9vcsB+IrmZHl2w3typ68itQdhS/L4NuRMljfO5MD5+8f
	 p/10p0+Kt4XxYwmfxSfxMmFsbTk3j6mspCrCbHfSKtAey3qTgh0J/7H5TpEv6V8SZo
	 vzBmP7VeuI0BQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mirela Rabulea <mirela.rabulea@nxp.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] media: Improve enable_streams and disable_streams documentation
Date: Mon, 21 Dec 2026 11:49:18 -0500
Message-ID: <20261221171316.1184659-43-sashal@kernel.org>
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

From: Sakari Ailus <sakari.ailus@linux.intel.com>

[ Upstream commit 96298497e15ba96f93d02db5a7eb7a8d8210b072 ]

Document that enable_streams may start additional streams and
disable_streams may not disable requested streams if other related streams
are still enabled.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Reviewed-by: Mirela Rabulea <mirela.rabulea@nxp.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `96298497e15b` to the checked-out **v7.3.6**
tree. Its Cadence CSI-2 driver starts all controller outputs on the
first stream request and stops them on the last. The current V4L2
callback documentation describes the requested mask but omits that
hardware behavior. The patch closes that gap in eight comment lines,
applies cleanly, and passes kernel-doc validation. [Local callback
documentation](/home/sasha/linux-cve/include/media/v4l2-subdev.h:807) ·
[Cadence controller implementation](/home/sasha/linux-
cve/drivers/media/platform/cadence/cdns-csi2rx.c:394)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `media`. Action verb `Improve`. The stated intent is
to document how hardware constraints affect stream enable and disable
requests. |
| 1.2 | `Signed-off-by`: Sakari Ailus `<sakari.ailus@linux.intel.com>`.
`Reviewed-by`: Jacopo Mondi `<jacopo.mondi@ideasonboard.com>`, Mirela
Rabulea `<mirela.rabulea@nxp.com>`, Laurent Pinchart
`<laurent.pinchart@ideasonboard.com>`. These are the complete trailers.
|
| 1.3 | The author says enabling one stream can start others, and
disabling one can leave it running while another remains enabled. The
message identifies hardware coupling as the cause. It cites no failure
report, reproducer, or affected release. |
| 1.4 | The documentation correction is explicit. Neither the message
nor the diff contains a hidden runtime fix. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `include/media/v4l2-subdev.h` is the only changed file, with **8
additions and 0 deletions**. Both hunks are inside the kernel-doc for
`struct v4l2_subdev_pad_ops`. No function body or declaration changes. |
| 2.2 | The enable hunk adds five lines explaining that the driver can
start additional streams and defining a *stream group*. The disable hunk
adds three lines explaining that physical streaming can continue until
the last group member is disabled. Previously, both entries described
only the requested mask. |
| 2.3 | The defect is an incomplete driver-facing contract. The mask
identifies the caller’s requested streams. It does not guarantee
independent hardware control of each stream. |
| 2.4 | Both paragraphs match a local implementation and render under
the intended callbacks. The disable paragraph has a minor grammatical
error, “the requested stream are,” but its meaning is clear from the
commit body and review. Runtime regression risk is negligible. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the original callback descriptions to
`d0749adb3070`. Ancestry checks place them first in v6.3. Commit
`646aed96d510` later added the single-stream mask guidance. |
| 3.2 | There is no `Fixes:` target to follow. The original callback
commit and the later documentation update are both ancestors of local
`HEAD`. |
| 3.3 | The related header changes include `646aed96d510` on single-
stream drivers and `fd0e579bc62c` on the mask passed to the public
helpers. Neither covers grouped hardware. |
| 3.4 | Sakari Ailus is listed as a V4L2 camera sensor and Media
Controller Framework maintainer. His local path-limited history includes
the earlier callback documentation and subdevice routing work. |
| 3.5 | The candidate uses only callbacks and documentation context
already present. Its neighboring sensor and client-capability patches
are unnecessary for this backport. |

### Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 | The metadata-preparation series ran from its initial posting
through v8. In v4, Laurent Pinchart identified a contradiction about
when a group stops. In v5, he explained that the wording could make
callers think *they* had to request extra streams. Ailus adopted his
wording in v6, and Pinchart reviewed it. The latest submission found,
v8, has the same Git patch ID as the candidate. [v4
discussion](https://lore.kernel.org/linux-
media/20260416154914.GA1823068@killaraus.ideasonboard.com/) · [v5
discussion](https://lore.kernel.org/linux-
media/20260608092916.GC772117@killaraus.ideasonboard.com/) · [v6
review](https://lore.kernel.org/linux-
media/20260720063404.GC2208631@killaraus.ideasonboard.com/) |
| 4.2 | The v8 email went to `linux-media` and copied all three credited
reviewers, along with Hans Verkuil and other media developers. The
review trailers establish who reviewed it independently of the recipient
list. [v8 submission](https://lore.kernel.org/linux-
media/20260914114145.574791-7-sakari.ailus@linux.intel.com/) |
| 4.3 | The commit has no `Reported-by:` or bug-report link. The review
documents an actual ambiguity encountered by a reader. A field failure
and affected-user count remain unverified. |
| 4.4 | This was patch 6 of 13 in v8 of *Metadata series preparation*.
Jacopo Mondi had already suggested that the documentation could proceed
independently. [v8 series](https://patchwork.linuxtv.org/project/linux-
media/list/?series=30358) · [Mondi’s
review](https://lore.kernel.org/linux-
media/6cptynkjq6zujvzmgbl5lwphodd2opgnvrac4ql27ayw6y5x7r@6ddxkpcsahks/)
|
| 4.5 | Stable-archive searches for the subject and for `stream group`
with `disable_streams` returned no matches on the accessible mirror. I
found no stable-specific nomination, objection, or exclusion in the
material reviewed. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No functions are modified. The documented callback members are
`enable_streams` and `disable_streams`. |
| 5.2 | `v4l2_subdev_enable_streams()` and
`v4l2_subdev_disable_streams()` dispatch the respective pad operations.
The TI J721E capture driver calls these helpers during queue start and
stop. [V4L2 dispatch](/home/sasha/linux-
cve/drivers/media/v4l2-core/v4l2-subdev.c:2372) · [TI capture
callbacks](/home/sasha/linux-
cve/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c:962) |
| 5.3 | For stream-aware devices, the core validates the requested mask,
passes it to the driver, and updates the corresponding logical stream
flags after success. Cadence separately tracks active requests and
issues start and stop commands to its controller outputs. [Core mask
accounting](/home/sasha/linux-
cve/drivers/media/v4l2-core/v4l2-subdev.c:2285) · [Cadence enable and
disable callbacks](/home/sasha/linux-
cve/drivers/media/platform/cadence/cdns-csi2rx.c:492) |
| 5.4 | A concrete userspace path is `VIDIOC_STREAMON` or
`VIDIOC_STREAMOFF` through videobuf2, the TI queue callback, and the
subdevice helper to the pad operation. The TI wrapper also forwards the
translated mask to its upstream subdevice. [TI ioctl
registration](/home/sasha/linux-
cve/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c:420) ·
[Upstream forwarding](/home/sasha/linux-
cve/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c:1192) |
| 5.5 | Cadence explicitly documents the inability to control its
outputs independently. Its start and stop routines loop over
`max_streams`, and the disable callback invokes the stop routine when
the request count reaches zero. This directly corroborates both
paragraphs. [Start loop](/home/sasha/linux-
cve/drivers/media/platform/cadence/cdns-csi2rx.c:394) · [Stop
loop](/home/sasha/linux-cve/drivers/media/platform/cadence/cdns-
csi2rx.c:421) · [Last-request check](/home/sasha/linux-
cve/drivers/media/platform/cadence/cdns-csi2rx.c:559) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. The
header contains the callback text originating in v6.3 and omits both
group paragraphs. The Cadence pad callbacks are present in this
checkout. |
| 6.2 | The local header blob is `d256b7ec8f848`, exactly the
candidate’s preimage. `git apply --check --verbose` succeeded. No
adjustment is needed. |
| 6.3 | The related local documentation explains single-stream masks and
ordinary transmitter stopping. The header and driver-documentation
searches found no equivalent group qualification. [Transmitter
documentation](/home/sasha/linux-cve/Documentation/driver-api/media/tx-
rx.rst:59) |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** — the V4L2 media subdevice interface serves
capture and bridge drivers. The specific documentation issue concerns
devices with coupled streams. |
| 7.2 | The local V4L2 core is active. Its 20 most recent path-limited
commits include format, validation, and control fixes through November
10, 2026. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The direct beneficiaries are media driver authors and
maintainers using this stable tree. The hardware behavior is device-
specific, with `CONFIG_VIDEO_CADENCE_CSI2RX` providing a verified
example. |
| 8.2 | The distinction matters when starting part of a group or
disabling one member while another remains requested. Capture
applications with access to the device can exercise the streaming path.
Trigger frequency and unprivileged device access were not measured. |
| 8.3 | **LOW** severity. The verified failure is ambiguity about who
starts additional streams and when physical stopping occurs. The
evidence establishes no crash, corruption, or security incident. |
| 8.4 | The benefit is accurate guidance for hardware already supported
by v7.3.6. The cost is eight comment lines with negligible runtime risk.
That trade-off favors inclusion under the requested documentation-fix
exception. |

### Phase 9 — Stable criteria and decision

**9.1 Record:** Evidence for backporting includes the local Cadence
implementation, a reviewer’s demonstrated misreading, three independent
reviews, an exact preimage match, and successful documentation
generation. The limitation is low severity and no verified field
incident. Actual hardware testing and the number of affected users
remain unverified.

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local code corroborates both
behaviors. Kernel-doc rendered both paragraphs with warnings treated as
errors. |
| Fixes a real bug affecting users | PASS | The existing driver-facing
documentation omits behavior present in this tree. Review shows why the
distinction matters to readers. |
| Fixes an important runtime issue | FAIL | The established impact is
documentation accuracy. |
| Small and contained | PASS | Eight insertions in one comment block. |
| No new feature or API | PASS | Both callback declarations and all
executable code are unchanged. |
| Applies to the local tree | PASS | Exact input blob and successful
apply check. |

**9.3 Record:** The applicable exception is a documentation fix. It
corrects the meaning of an existing driver interface for hardware
present in the target tree.

**9.4 Record:** The concrete local example establishes a stable-tree
benefit sufficient to justify this low-risk correction.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by subject with a header-scoped Git search.
Read the complete message and trailers with `git show`. The matching
project directory had no `memory/` index. |
| 2 | Inspected the full patch, blob IDs, and `--numstat`. Confirmed two
comment hunks, eight insertions, and zero deletions. |
| 3 | Ran line-limited blame, release-boundary ancestry checks, path-
limited header and author histories, and related-subject searches. Read
the two earlier documentation diffs and checked `MAINTAINERS`. |
| 4 | `b4 dig` and its separate revision and recipient queries received
server errors. Direct lore access returned HTTP 403. Recovered the
submissions, headers, and reviews from Linux Media Patchwork and a lore
mirror. Some archive endpoints timed out or returned HTTP 503. The v8
raw email and Patchwork diff independently produced the candidate’s
patch ID, `f368b365e7476a487d1d2825005d76d4ee2d72df`. Both stable-mirror
searches returned no results. [Archived v8 email](https://lore-
kernel.gnuweeb.org/linux-
media/20260914114145.574791-7-sakari.ailus@linux.intel.com/) |
| 5 | With semcode unavailable, searched call sites and read the V4L2
ioctl dispatch, videobuf2 queue paths, TI forwarding, and Cadence
callback bodies and register loops. |
| 6 | Verified the tag, Makefile version, local header blob, related
history, and clean apply. Ran `scripts/kernel-doc -Werror` on the
original and candidate headers. Both exited successfully, and only the
candidate output included both new paragraphs. |
| 7 | Checked subsystem ownership with `MAINTAINERS` and
`get_maintainer.pl`. Inspected the latest 20 local V4L2-core commits. |
| 8 | Checked the Cadence and TI Kconfig entries and first-start/last-
stop conditions. Hardware testing, field incidence, and device-node
permissions were unverified and did not drive the decision. |
| 9 | Compared the results with the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) and the requested documentation exception. The checkout
remained unmodified. |

**YES**

 include/media/v4l2-subdev.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
index d256b7ec8f848..d9dca6905b333 100644
--- a/include/media/v4l2-subdev.h
+++ b/include/media/v4l2-subdev.h
@@ -814,6 +814,11 @@ struct v4l2_subdev_state {
  *	V4L2_SUBDEV_CAP_STREAMS sub-device capability flag can ignore the mask
  *	argument.
  *
+ *	Due to device constraints, starting the requested streams may result in
+ *	additional streams also being started by the driver. Streams that are
+ *	started and stopped together due to the nature of the hardware are
+ *	called a stream group.
+ *
  * @disable_streams: Disable the streams defined in streams_mask on the given
  *	source pad. Subdevs that implement this operation must use the active
  *	state management provided by the subdev core (enabled through a call to
@@ -823,6 +828,9 @@ struct v4l2_subdev_state {
  *	Drivers that support only a single stream without setting the
  *	V4L2_SUBDEV_CAP_STREAMS sub-device capability flag can ignore the mask
  *	argument.
+ *
+ *	When the requested stream are part of a stream group, they will be
+ *	stopped once all streams in the group are stopped.
  */
 struct v4l2_subdev_pad_ops {
 	int (*enum_mbus_code)(struct v4l2_subdev *sd,
-- 
2.53.0

