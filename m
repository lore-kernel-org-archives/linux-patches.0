Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875121;
	b=vKkwYiVxL1L1hDDZur6O7iINdehbr9kmJx1IHZqDKPsX61tzSrDeiZMXTiPYvkDhEAcp
	 16KtnKFV3QyWJnu/3AlqJ4WM5WTVbGI8KDoWxL9k/LUInQ7djvtTV513KC157H0+mgMGP
	 Ei7bms6XkHLWid1KmiUSE1snnWHqOFtRfO218Um8q9KppjuxpbsyAKuh3ftuQIiAPQkDo
	 R+QZNrOwAqNk64BkJvAYRz2oYWvtDMDuMmiBDsjx5pGgh9xbtLKt92SGKUnjwOEP5IpY4
	 W5NascVHcK8w8/wyojZVAMoYD7yXwm8x7JGG13sVFHWEvrG/zqvMfSjkV4O9JnoWifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=F4j6Kg/zlIV0Rv/ZoFJwTSqE8M3h99cvZT/k8gLohlE=;
	b=oVN2+xkub66zrkNz0RhR9l9FTBRx7zOOvF4j45sSxcYx0T44fE+/PuC/Gp4l6rVN26iz
	 ZZuWQJUTdrbHQjgjUk7HkTbpChJHFPHjy7ZQXB79i1q1bvEZRJ3Gw6btUbTLncnp0peG2
	 hxgWUo31ffcdbmBwJss1HyAaTR0kr8lwOT7xM8UDyv539NW9zLnzjCVIzBCJFX6mUqbfm
	 mvvbK/viJtVky7Vg9LZY6F876icRuDl6yvCb9gTh6u1lXOn/QPk0mPsRBipo9ug834gxa
	 DJZ4tEbCbTW8vqJjZwJH3t8sV3U1FRckp0Mj74s0X4wev6z3eM7e5NImSQJ5FfyNcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpFjLETY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325B660CCAB5;
	Mon, 21 Dec 2026 17:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpFjLETY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C255C1F000DC;
	Mon, 21 Dec 2026 17:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875120;
	bh=F4j6Kg/zlIV0Rv/ZoFJwTSqE8M3h99cvZT/k8gLohlE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KpFjLETYAzHNskTfFqNHJls9FWbmbTuRPcfGiwqEOAIsn/Qsa4A+BAHIQSaEGEENN
	 o32R356katHJ2/sImbyo41puhXFO4y/gQYYLcHhtUkEor8iUD/XaTvX7nDABazJtxJ
	 JKQBzFJwTaqDGjsiDUZeM1zB5Lm9/DhlX8iEHamO8Lt6HA13IPrD/i3IwWxtfO0Xei
	 YV8Ycv2IB4iaEc3FJYgaeSOdhC6o/O4lz9fSlEtwkIrFI34Fxzq9Pb3p1j8eMlr+m8
	 53Pld2xEFA6sZxYBg/WxRqQaGLQNRZsXgm8Lehd+2jAClaZeVStuzo2yV1LdbIfQcy
	 +rofxZpEOZzsQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shirong Zhao <shxzhaosr@163.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] s390/fs3270: Return -ENOTTY for unknown ioctls in fs3270_ioctl()
Date: Mon, 21 Dec 2026 12:06:08 -0500
Message-ID: <20261221171316.1184659-1053-sashal@kernel.org>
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

From: Shirong Zhao <shxzhaosr@163.com>

[ Upstream commit 74a31be974dde1d12ed9db131b413c519f8fc429 ]

fs3270_ioctl() initializes rc to 0 and its cmd switch has no default
branch, so an unrecognized ioctl command returns success without doing
anything. Follow the ioctl convention and reject unknown commands with
-ENOTTY.

[hca@linux.ibm.com: shortened commit description]

Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
Reviewed-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `74a31be974dd` to the checked-out v7.3.6 tree
(`1a0388846138`).** The driver reports success for an ioctl it never
handled. `FIONREAD` gives a concrete example. The VFS forwards it to
this character driver, and the current handler returns `0` without
writing the byte count. I verified that behavior in a function-level
s390x test. With the patch, the handler returns `-ENOTTY`, and all five
supported commands pass the same checks. The three-line patch applies
cleanly. [VFS dispatch](/home/sasha/linux-cve/fs/ioctl.c:549) · [Local
driver](/home/sasha/linux-cve/drivers/s390/char/fs3270.c:322) ·
[Documented ioctl convention](/home/sasha/linux-
cve/Documentation/driver-api/ioctl.rst:68)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `s390/fs3270`. Action verb “Return”. The stated intent
is to reject unknown ioctl commands with `-ENOTTY`. |
| 1.2 | Complete trailers, in order: `Signed-off-by: Shirong Zhao
<shxzhaosr@163.com>`, `Reviewed-by: Heiko Carstens <hca@linux.ibm.com>`,
`Signed-off-by: Heiko Carstens <hca@linux.ibm.com>`. The bracketed note
credits Carstens with shortening the description. The commit has no
other trailers. |
| 1.3 | The author identifies both the cause and the symptom. `rc`
starts at zero, the switch has no `default`, and an unmatched command
returns success without performing an operation. The committed body
names no affected version and gives no crash trace or field report. |
| 1.4 | This is an explicit correctness fix. The subject describes the
return-value change and the body explains why callers need it. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/s390/char/fs3270.c`; one function,
`fs3270_ioctl()`; one hunk, **+3/−0**. |
| 2.2 | Before the patch, an unmatched command reaches `mutex_unlock()`
and returns the initial zero. The added `default` sets `rc = -ENOTTY`
and reaches the same unlock. The five named cases each have their own
`break`. |
| 2.3 | The bug is a false success at the userspace interface. For an
unsupported output query, the caller receives a success indication even
though the driver supplied no result. |
| 2.4 | The fix follows the documented ioctl convention and preserves
the common unlock path. The compatibility exposure is confined to
callers that observe the old success return for an unsupported command.
|

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces `rc = 0`, the switch, its closing brace, and
`return rc` to `1da177e4c3f41`, the **v2.6.12-rc2** initial Git import.
Inspection of that snapshot confirms the same behavior. Its precise pre-
Git origin is unknown. |
| 3.2 | There is no `Fixes:` target to follow. An ancestry check
confirms the initial import is in the local tree’s history. |
| 3.3 | Relevant file history includes `8e0b986c59c67` removing s390
compat support and `bf4afc53b77ae` changing allocation syntax. Neither
implements unknown-command handling. Local and candidate-parent file
history agree on the last change to the file. |
| 3.4 | An author-filtered search of `drivers/s390` found no commit by
Shirong Zhao at local `HEAD` and only this candidate in its upstream
history. `MAINTAINERS` lists reviewer Heiko Carstens as an s390
maintainer covering `drivers/s390/`. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:24076) |
| 3.5 | The candidate references no prerequisite commit. Its parent and
local `HEAD` contain the identical driver blob, `f8e2cc17ac53b`. The
added branch needs no other change. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by exact patch ID. It found one
revision, v1. The three-message thread contains the submission, an
automated review reporting no issue, and Carstens’s acceptance. No reply
raises an objection, requests a revision, or nominates the patch for
stable. [Original thread](https://lore.kernel.org/all/20261005055825.20-
1-shxzhaosr@163.com/) · [Maintainer reply](https://lore.kernel.org/all/2
0261005083807.10967B78-hca@linux.ibm.com/) |
| 4.2 | `b4 dig -w` lists Carstens, Vasily Gorbik, Alexander Gordeev,
Christian Borntraeger, Sven Schnelle, `linux-s390`, and `linux-kernel`,
along with the author. Carstens’s review is also recorded in the commit.
|
| 4.3 | The submission describes a source audit against Linux 7.3-rc6.
The thread and targeted archive searches yielded no separate user
report, affected-user count, or hardware test result. |
| 4.4 | `b4 dig -a` and the author/subject archive search identify a
standalone `[PATCH]`. No companion patch or later revision surfaced. |
| 4.5 | A stable-list search returned two unrelated release messages.
Inspection found no discussion of this fix, stable nomination, or
technical objection in those results. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | `fs3270_ioctl()` is the only modified function. |
| 5.2 | `fs3270_fops.unlocked_ioctl` points to it. The driver registers
those operations for the `3270/tub` multiplexer and per-device
`3270/tub%d` nodes. This is a process-context file operation.
[Registration](/home/sasha/linux-cve/drivers/s390/char/fs3270.c:506) |
| 5.3 | The handler takes `fs3270_mutex`. The two setters assign command
fields, the two command getters use `put_user()`, and `TUBGETMOD` uses
`copy_to_user()`. The unknown-command branch requires only an error
assignment. |
| 5.4 | On a successfully opened device, `ioctl()` checks the file
security hook and invokes `do_vfs_ioctl()`. For a character device, its
`FIONREAD` case calls `vfs_ioctl()`, which invokes `.unlocked_ioctl`.
The driver’s success or `-ENOTTY` propagates to the syscall.
[Syscall](/home/sasha/linux-cve/fs/ioctl.c:583) · [Callback
dispatch](/home/sasha/linux-cve/fs/ioctl.c:44) |
| 5.5 | Nearby s390 drivers confirm the convention. `sclp_ctl_ioctl()`
returns `-ENOTTY` in its default case, while `kbd_ioctl()` returns
`-ENOIOCTLCMD`, which `vfs_ioctl()` translates to `-ENOTTY`.
[SCLP](/home/sasha/linux-cve/drivers/s390/char/sclp_ctl.c:99) ·
[Keyboard](/home/sasha/linux-cve/drivers/s390/char/keyboard.c:572) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reports **v7.3.6**. The local handler
initializes `rc` to zero at line 333 and reaches the end of the switch
at line 358 without a default case. [Affected code](/home/sasha/linux-
cve/drivers/s390/char/fs3270.c:333) |
| 6.2 | `git apply --check --index` passed against the local index and
working tree. No context adjustment is needed. |
| 6.3 | Local file history and direct inspection found no equivalent
correction. The before-patch test independently confirmed the false
success. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in reach. This is the s390 fullscreen character
driver for IBM 3270 terminals. `CONFIG_TN3270_FS` depends on
`CONFIG_TN3270` and controls compilation of `fs3270.o`.
[Kconfig](/home/sasha/linux-cve/drivers/s390/char/Kconfig:12) ·
[Makefile](/home/sasha/linux-cve/drivers/s390/char/Makefile:28) |
| 7.2 | The latest 20 local `drivers/s390/char` commits show active
maintenance, including vmcp and console changes. The fs3270 ioctl fall-
through itself dates to at least the initial Git import. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected callers are processes using the fullscreen 3270 device
on s390 with the driver enabled. |
| 8.2 | The failure is deterministic whenever an unsupported command
reaches the handler with valid private data. An unprivileged process
with a permitted open descriptor can reach it, subject to the ioctl
security hook. Deployment permissions and trigger frequency are
unverified. |
| 8.3 | **MEDIUM functional severity.** In the s390x handler test,
`FIONREAD` returned `0` and left the output integer at its sentinel
value of `123`. The patched handler returned `-ENOTTY`. This
demonstrates a misleading syscall result without relying on a crash or
security claim. |
| 8.4 | The benefit is reliable error detection for affected callers.
Regression risk is very low. Tests of all five supported commands, the
`-EFAULT` paths, and the missing-private-data `-ENODEV` path passed
before and after the change. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For inclusion:** a demonstrated user-visible error, maintainer
review, identical local preimage, clean application, and passing
before/after tests. **Against inclusion:** narrow hardware scope and a
change to a longstanding observable return value. **Unresolved:** field
prevalence, whether an application relies on the false success, and
behavior on physical 3270 hardware. |
| 9.2 | The six requested criteria are assessed below. |
| 9.3 | No exception category applies. This qualifies as a driver
correctness fix under the ordinary stable rules. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.4 | The demonstrated error and clean, three-line correction justify
inclusion in v7.3.6. |

| Stable criterion | Result and evidence |
|---|---|
| Obviously correct and tested | **PASS** — documented errno, maintainer
review, and s390x function-level tests. |
| Fixes a real bug affecting users | **PASS** — an unsupported output
query reports success without producing output. |
| Important issue | **PASS** — a caller cannot trust success to mean its
query completed. The demonstrated impact is functional and scoped to
this device. |
| Small and contained | **PASS** — three added lines in one switch. |
| No new feature or API | **PASS** — existing ioctl error semantics,
with the same five supported commands. |
| Applies to the local tree | **PASS** — identical preimage and
successful index/worktree apply check. |

### Verification

- **Phase 1.** Located the subject in path-limited upstream history.
  `git show` verified the hash, author, committer, body, and all
  trailers. The initial local `master` search had no match. The upstream
  search and ancestry check succeeded.
- **Phase 2.** `git show --numstat` and the full-context diff verified
  the single hunk, line count, command cases, and shared unlock. Read
  the local ioctl documentation for the expected errno.
- **Phase 3.** Ran line-limited blame, inspected the initial-import
  function and version, checked ancestry, and searched path-limited
  file, function, and author histories. Compared the local and upstream-
  parent blob IDs and checked the s390 maintainer entry.
- **Phase 4.** Ran `b4 dig -c`, then `-a`, `-w`, and `-m` individually
  after the combined options were rejected. Read all three messages from
  the matched mbox. Direct web access to lore failed, but the archive
  queries through `liblore` succeeded. Inspected the two stable-list
  hits for relevance.
- **Phase 5.** No semcode tool was available. Source searches and direct
  reads verified device registration, open, the file-operations
  callback, VFS dispatch, all five UAPI commands, and sibling handlers.
- **Phase 6.** Verified the version with `git describe` and the
  Makefile, checked the exact file against `HEAD`, searched local
  history for an equivalent fix, and ran the patch application check.
  The driver file remained unmodified.
- **Phase 7.** Read the driver Kconfig and Makefile and inspected the 20
  most recent path-limited subsystem commits.
- **Phase 8.** Cross-compiled the exact before/after function bodies and
  ran both under `qemu-s390x`, using the s390 UAPI command definitions
  and test substitutes for locking and user copies. Both runs passed.
  This was a handler test; physical-device and full-kernel runtime
  results are **unverified**.
- **Phase 9.** Compared the reproduced behavior, diff, review, and local
  applicability with `Documentation/process/stable-kernel-rules.rst`.
  The decision relies on the verified return-value defect.

**YES**

 drivers/s390/char/fs3270.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/s390/char/fs3270.c b/drivers/s390/char/fs3270.c
index f8e2cc17ac53b..25f0a85d92fa7 100644
--- a/drivers/s390/char/fs3270.c
+++ b/drivers/s390/char/fs3270.c
@@ -355,6 +355,9 @@ static long fs3270_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (copy_to_user(argp, &iocb, sizeof(struct raw3270_iocb)))
 			rc = -EFAULT;
 		break;
+	default:
+		rc = -ENOTTY;
+		break;
 	}
 	mutex_unlock(&fs3270_mutex);
 	return rc;
-- 
2.53.0

