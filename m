Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873431;
	b=ldBphsG/XN/Vdosys04s9JCMhHf2aplhlsdvMSpnQNJ//DKDjIkvD0HrcmWTgKjTtFqC
	 LLPG+buAwq6+f3VeOg7vpqFbsQlhX37mOaRV2WhWh89pRUKvcK8xWZhVVEdJKLq+XkyWg
	 hGvX6dLe3O0pWs7V9ODiIsjiQN5k1dwQS8H5t3iQAVc/HRgowTd9f4IP9seFJGMkGLMZ4
	 FdT0+2MCG3vYFk5iQ0LIhiiHaOszczziSSfrFhg3eKvNLAtMdCfTadcOHBB6OZ9IQeUGp
	 qU/wLtTPxP5EeB5z6PAf6TlvJA/sEQFa738RPI+EtRcO2ngURI4pqNt7KkyhWo1XdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KeoOs5EDg1MvzAUNfJiXp3MNJIwIgj441ShPoMpgEjs=;
	b=iKDjjYVuytjbIqZ+QGymkJaKZVDTwPKcSfe1DQPx20MyqfTfqSduyXRq2zzvoP8ImH/k
	 fFyZObO3rYrjxh/PolD7r63Y9uk1MuEl8B5TKSk4okX7GZSW/yqQlIw5NPdjniky1RIb8
	 dWEWtf5D5CHv6dUG7MSHEXnuRXwg5Ih6n7m7JYIVmQYx61q7j5Rz+zKNdo/T/ey6hvGL+
	 s0E3MBCKJnKzK1bmb1LOlOs6MXIAGdPz1wJHOegAQUjTKlZjptaKUe+3JAAAY1pI7YP9V
	 u6Rlo3Nn/6ZMkv14dVpLhUPC5QeRo89gbWo7+iPj+MIpsaEP/NfCr8xLw10lz4Ud3fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgQZzvLA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15462606F3AB;
	Mon, 21 Dec 2026 17:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgQZzvLA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002531F000DD;
	Mon, 21 Dec 2026 17:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873430;
	bh=KeoOs5EDg1MvzAUNfJiXp3MNJIwIgj441ShPoMpgEjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fgQZzvLAYQESAJZ3Ws5/OK2WEGPV0E8YHCfFWXv6LU4eOCO1//qqP1PWCks+cSanj
	 1o8nQUdNvfpIjPj97N4zW1657YxUZOM07zW4WhI+w4LzfjQj0echdPKJouox++zEfG
	 XOIU2z6stI+k+t5rbEj+Za4fMfZF5KO4SCr6vtQ0jGTOKS1PdxlCM6gV+FB4n8EYo5
	 ahOd3EuluVbeKs1akcsQqQ/1P38QRLLVUTwESO+bPo0TeFx+psKsqDh/tbsJvJyJM4
	 4i33xV2BoRrMpV/6WUW8z6A/6Al1R82mZWBdw8haoKDX7fbRr/h7sFTLe2Al6HTY0d
	 XYZOQCW3DPyBw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sean Young <sean@mess.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] media: rc: Validate carrier range in LIRC_SET_REC_CARRIER ioctl
Date: Mon, 21 Dec 2026 11:50:39 -0500
Message-ID: <20261221171316.1184659-124-sashal@kernel.org>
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

From: Sean Young <sean@mess.org>

[ Upstream commit e252955466d7605921c7c99f97e5b4d234938a11 ]

Ensure that the low value of the carrier range is smaller than the
high value. This fixes an underflow in ite_set_rx_carrier_range().

Signed-off-by: Sean Young <sean@mess.org>
Acked-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e252955466d7` to the checked-out v7.3.6 tree.** Its LIRC
ioctl accepts a reversed receive-carrier range, and the ITE driver
returns success after using that range in an unsigned subtraction. The
patch rejects the request before it changes receiver state. Both hunks
apply cleanly, both patched files compile, and focused tests passed. The
verified impact is incorrect receiver configuration. [Local ioctl
handler](/home/sasha/linux-cve/drivers/media/rc/lirc_dev.c:490) · [ITE
calculation](/home/sasha/linux-cve/drivers/media/rc/ite-cir.c:197)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `media: rc`. Action verb `Validate`. The
  patch checks the ordering of the receive-carrier bounds in
  `LIRC_SET_REC_CARRIER`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Sean Young
  <sean@mess.org>` and `Acked-by: Hans Verkuil
  <hverkuil+cisco@kernel.org>`. The commit carries no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Link`, or stable `Cc`
  trailer.
- **1.3 Record:** The author identifies an underflow on the
  `ite_set_rx_carrier_range()` path. The subtraction itself is in its
  callee, `ite_set_carrier_params()`. The message gives no affected
  version, crash trace, or field report. Its wording says the low value
  must be smaller, but the actual patch allows equal bounds.
- **1.4 Record:** This is an explicit arithmetic correctness fix. The
  loopback hunk also changes one observable case involving an unset
  lower bound. [Submitted
  patch]​(https://lkml.iu.edu/hypermail/linux/kernel/2609.1/18243.html)

### Phase 2 — Diff analysis

| Step | Record |
|---|---|
| 2.1 | **Record:** `drivers/media/rc/lirc_dev.c` adds two lines in
`lirc_ioctl()`. `drivers/media/rc/rc-loopback.c` removes five in
`loop_set_rx_carrier_range()`. Two hunks, both within RC. |
| 2.2 | **Record:** The ioctl previously forwarded any positive upper
bound to the callback. It now returns `-EINVAL` when the saved lower
bound exceeds it. Loopback previously rejected both reversed ranges and
a zero minimum. With the patch, the core rejects reversed ranges, while
loopback accepts an unset minimum and stores zero. |
| 2.3 | **Record:** The ITE callback stores both bounds and calls
`ite_set_carrier_params()`. In receive mode with a nonzero lower bound,
that helper computes `high_freq - low_freq` using unsigned operands.
Reversed bounds wrap before the allowance is calculated and clamped. The
driver then passes that allowance to its hardware programming callback
and returns success. |
| 2.4 | **Record:** The ordering check is correctly placed before the
driver call. Equal positive bounds still work. An omitted lower bound
still reaches ITE’s explicit zero-minimum branch, which disables
demodulation. The loopback zero-minimum change is the concrete
compatibility consideration. |

The relevant local implementations are the [LIRC range
cases](/home/sasha/linux-cve/drivers/media/rc/lirc_dev.c:490), [loopback
setter and filter](/home/sasha/linux-cve/drivers/media/rc/rc-
loopback.c:73), [ITE setter](/home/sasha/linux-cve/drivers/media/rc/ite-
cir.c:285), and [ITE register writer](/home/sasha/linux-
cve/drivers/media/rc/ite-cir.c:517).

### Phase 3 — Git history

- **3.1 Record:** Blame traces the ITE subtraction to `620a32bba4a2`,
  the original driver, first released in v2.6.39. That release’s LIRC
  handler already forwarded the bounds without comparing them. In v4.16,
  `42e0442f8a23` moved the handler and `4957133fe32f` reworked its
  locking. The loopback rejection traces to `801c73c04ad5`, first
  released in v2.6.38.
- **3.2 Record:** There is no `Fixes` target to follow. Inspection of
  the original driver, historical ioctl, and release ancestry
  independently establishes when the faulty path existed.
- **3.3 Record:** Recent local changes to the touched files include
  `b0ce89f6f6ed` for a LIRC-disabled build failure and `dccc0c3ddf8f`
  for unregister synchronization. Neither supplies a carrier-order
  check. The candidate was submitted in a series, but its two hunks
  stand alone.
- **3.4 Record:** Sean Young is the listed RC-CORE / LIRC maintainer.
  His local subsystem history includes a related input-validation fix,
  `926abc5ff330`, for the `ir_toy` transmit carrier. Hans Verkuil is
  listed as a media subsystem maintainer. [RC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:22836) · [Media
  maintainer roles](/home/sasha/linux-cve/Documentation/driver-
  api/media/maintainer-entry-profile.rst:384)
- **3.5 Record:** The candidate uses an existing per-open field,
  callback, and error code. Comparison with its upstream parent found
  differences in LIRC unregister and ITE probe, outside the changed
  path. Applying and compiling the candidate alone confirmed that it
  needs no companion patch here.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig`, `-a`, and `-w` returned archive errors. The
  archive mirror yielded three submissions of this patch, v3 17/17, v4
  17/19, and v5 18/20. All three have the same Git patch ID as the
  commit. The v5 patch had zero direct replies. On September 22, Hans
  Verkuil explicitly acknowledged the series. [v3
  submission](https://lists.openwall.net/linux-kernel/2026/09/04/1685) ·
  [v4 submission](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/0174
  4.html) · [v5 submission](https://lkml.iu.edu/hypermail/linux/kernel/2
  609.1/18243.html) · [Hans’s acknowledgement](https://lore-
  kernel.gnuweeb.org/linux-
  media/1885a637-54c9-4478-8ff1-6d01caaf603a@kernel.org/)
- **4.2 Record:** The v5 message was addressed to `linux-media`, Sean
  Young, and Mauro Carvalho Chehab, with Rik van Riel and `linux-kernel`
  copied. The headers establish receipt, and Hans’s separate reply
  establishes his acknowledgement. [Original v5 message](https://lore-
  kernel.gnuweeb.org/linux-media/fbda0dc5a43e7430bdf5e7c1ce8648902876f97
  6.1789460680.git.sean@mess.org/)
- **4.3 Record:** There was no linked bug report. Searching the media
  archive for the underflow and the ITE callback returned the three
  patch revisions. No independent incident, affected-user count, or
  hardware test was verified.
- **4.4 Record:** The cover letter says patches 7–17 were new in v3,
  which accounts for this patch first appearing as 17/17. It became
  18/20 in v5 with the same diff. The other patches covered locking,
  teardown, and separate driver fixes. [Series discussion](https://lore-
  kernel.gnuweeb.org/linux-media/cover.1789460680.git.sean@mess.org/T/)
- **4.5 Record:** The stable archive mirror returned no subject match.
  Searching for the ITE callback returned older, unrelated timeout
  discussions. I found no patch-specific stable nomination, objection,
  or reason to exclude it in the records examined.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The only modified functions are `lirc_ioctl()` and
  `loop_set_rx_carrier_range()`.
- **5.2 Record:** LIRC registers `lirc_ioctl()` as `.unlocked_ioctl`,
  and its compat handler forwards to the same operation. The only
  invocation of `s_rx_carrier_range` found in the local tree is in this
  ioctl. ITE installs its implementation during probe, and loopback
  installs its implementation during initialization. [LIRC file
  operations](/home/sasha/linux-cve/drivers/media/rc/lirc_dev.c:700) ·
  [ITE registration](/home/sasha/linux-cve/drivers/media/rc/ite-
  cir.c:1383) · [Loopback registration](/home/sasha/linux-
  cve/drivers/media/rc/rc-loopback.c:236)
- **5.3 Record:** `lirc_ioctl()` reads a `u32` from userspace, takes the
  device mutex, checks registration, and dispatches. The ITE callback
  takes its existing spinlock and calls the carrier-programming helper.
  The loopback callback logs and stores the bounds used by
  `loop_tx_ir()` to filter carriers. [Ioctl entry](/home/sasha/linux-
  cve/drivers/media/rc/lirc_dev.c:362) · [Loopback
  filter](/home/sasha/linux-cve/drivers/media/rc/rc-loopback.c:95)
- **5.4 Record:** A process with access to the registered `/dev/lircN`
  node can reach this path through `ioctl()` in process context. The
  handle starts zero-initialized. The documented range operation saves
  the lower bound on that handle and uses the carrier ioctl for the
  upper bound. These cases contain no capability check. [VFS
  dispatch](/home/sasha/linux-cve/fs/ioctl.c:583) · [LIRC
  open](/home/sasha/linux-cve/drivers/media/rc/lirc_dev.c:127) · [Range
  API](/home/sasha/linux-cve/Documentation/userspace-api/media/rc/lirc-
  set-rec-carrier-range.rst:40)
- **5.5 Record:** ITE and loopback are the two local implementations of
  the receive-range callback. Loopback already detected reversed bounds.
  A nearby precedent for checking a hardware parameter in the core is
  the send-duty-cycle ioctl. [Duty-cycle validation](/home/sasha/linux-
  cve/drivers/media/rc/lirc_dev.c:480)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile independently reports 7.3.6. Both the
  unchecked dispatch and the original ITE subtraction are present.
  [Kernel version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks. I
  then applied the exact diff to temporary copies of the files from
  `HEAD` and compiled both patched translation units against the
  checkout. No adjustment was needed.
- **6.3 Record:** Local path-limited history and direct source
  inspection found no equivalent common check. Loopback’s existing
  driver-specific rejection leaves ITE exposed to the arithmetic error.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for the verified hardware impact. The
  shared code is the media remote-control subsystem’s LIRC interface.
  ITE consumer infrared receivers are the affected hardware, and `rc-
  loopback` is the software implementation affected by the second hunk.
  [RC configuration](/home/sasha/linux-cve/drivers/media/rc/Kconfig:252)
- **7.2 Record:** RC is active in this checkout. The latest 20 path-
  limited commits include November fixes for carrier validation,
  locking, teardown, and error handling. Blame nevertheless dates this
  particular subtraction to the original ITE driver.

### Phase 8 — Impact and risk

- **8.1 Record:** The hardware impact concerns kernels built with RC
  core, LIRC, and `CONFIG_IR_ITE_CIR`, on a system with the
  corresponding receiver. `CONFIG_RC_LOOPBACK` exposes the software-
  driver behavior. The checkout’s existing `.config` disables RC core,
  so I enabled the relevant definitions for the isolated object builds.
  [RC build wiring](/home/sasha/linux-cve/drivers/media/rc/Makefile:6)
- **8.2 Record:** The trigger is a reversed range on the same open
  handle. It is deterministic and requires device access. An
  unprivileged process can reach the handler if local permissions allow
  that access. Deployment permissions and trigger frequency are
  unverified.
- **8.3 Record:** **MEDIUM severity.** The ioctl reports success for an
  impossible interval, and the ITE receive path calculates a hardware
  tolerance from a wrapped difference. The subsequent clamp limits the
  programmed allowance. I found no evidence establishing a panic, memory
  corruption, or privilege escalation.
- **8.4 Record:** **Moderate benefit, low risk.** The guard prevents
  incorrect receiver programming before any state change. The main
  compatibility cost is specific and tested: setting only an upper bound
  on a fresh loopback handle now succeeds and stores a zero minimum,
  where it previously returned `-EINVAL`.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the verified ioctl-to-
  hardware path, the age of the bug, clean applicability, successful
  compilation and boundary tests, and the maintainer acknowledgement.
  The counterweights are the limited hardware population and the change
  to loopback’s fresh-handle behavior. Physical receiver behavior and
  field incidence remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both patched objects compiled.
Tests of the extracted patched branches and loopback setter passed,
including rejection without changing stored bounds. |
| Fixes a real user-facing bug | PASS | The local ioctl accepts reversed
bounds and the ITE callback returns success after consuming them. |
| Important issue | PASS | Silently programming receiver tolerance from
wrapped arithmetic is a concrete device malfunction of moderate
severity. |
| Small and contained | PASS | Two inserted lines and five deleted lines
across two RC files. |
| No new feature or API | PASS | The patch validates existing ioctls and
uses their existing error convention. |
| Applies to the local tree | PASS | Both hunks applied verbatim to
v7.3.6. |

- **9.3 Record:** No exception category is needed. This is a direct
  correctness fix.
- **9.4 Record:** Take the upstream patch as written for this checkout.
  The verified receiver-programming error justifies the small, tested
  change.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, Makefile, and exact-subject
path-limited history. Located `e252955466d7` on `origin/master` and read
its full message and trailers. The project-specific memory directory had
no memory index. |
| 2 | Compared the supplied blob IDs, `git show --stat --patch`, and
both local functions. Read the signedness, subtraction, clamp, hardware
register write, loopback filter, and zero-minimum ITE branch. |
| 3 | Ran line-limited blame on all three relevant files, inspected the
introducing commits and historical sources, and checked adjacent release
tags with `git merge-base --is-ancestor`. Examined recent file history,
author history, function-name history, maintainer entries, and the diff
against the upstream parent. |
| 4 | Ran `b4 dig -c`, retried the lookup, and ran `-a` and `-w`. Direct
lore access returned archive errors, including HTTP 403. Retrieved the
original mail from a mirror, read the v5 thread and acknowledgement, and
computed patch ID `182de87de6f90df1948d3f6a9abf7a66e59caa09` for each of
v3, v4, and v5. Searched the media and stable archives by subject and
callback. |
| 5 | Semcode was unavailable. Used source searches to trace native and
compat dispatch, file-handle initialization, device registration, both
callback assignments, callback invocation, and the two consumers.
Checked the UAPI documentation and nearby validation. |
| 6 | Confirmed the relevant working files matched `HEAD`, ran the
clean-apply check, and applied the patch to temporary copies. Built
`lirc_dev.o` and `rc-loopback.o` and verified that the objects contain
the affected function symbols. |
| 7 | Read RC Kconfig, Makefile, maintainer records, and the 20 most
recent local RC commits to establish scope and activity. |
| 8 | Compiled and ran isolated assertions against the patched ioctl
cases and actual loopback setter. Ordered, equal, reversed, unset-
minimum, zero-bound, and missing-callback cases all passed. Checked
stored state after rejection. No live ITE receiver or end-to-end
hardware test was verified. |
| 9 | Checked mainline ancestry, the local stable rules, diff size, API
scope, build results, and behavioral results against all six criteria.
The decision relies on the verified configuration error and fix. |

**YES**

 drivers/media/rc/lirc_dev.c    | 2 ++
 drivers/media/rc/rc-loopback.c | 5 -----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/media/rc/lirc_dev.c b/drivers/media/rc/lirc_dev.c
index 9a97383dd9b57..f7b8f1f66d9bc 100644
--- a/drivers/media/rc/lirc_dev.c
+++ b/drivers/media/rc/lirc_dev.c
@@ -492,6 +492,8 @@ static long lirc_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 			ret = -ENOTTY;
 		else if (val <= 0)
 			ret = -EINVAL;
+		else if (fh->carrier_low && fh->carrier_low > val)
+			ret = -EINVAL;
 		else
 			ret = dev->s_rx_carrier_range(dev, fh->carrier_low,
 						      val);
diff --git a/drivers/media/rc/rc-loopback.c b/drivers/media/rc/rc-loopback.c
index 53d0540717b36..9d56e77c9351f 100644
--- a/drivers/media/rc/rc-loopback.c
+++ b/drivers/media/rc/rc-loopback.c
@@ -74,11 +74,6 @@ static int loop_set_rx_carrier_range(struct rc_dev *dev, u32 min, u32 max)
 {
 	struct loopback_dev *lodev = dev->priv;
 
-	if (min < 1 || min > max) {
-		dev_dbg(&dev->dev, "invalid rx carrier range %u to %u\n", min, max);
-		return -EINVAL;
-	}
-
 	dev_dbg(&dev->dev, "setting rx carrier range %u to %u\n", min, max);
 	lodev->rxcarriermin = min;
 	lodev->rxcarriermax = max;
-- 
2.53.0

