Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874311;
	b=t5MPw8y7NOmQ+ysFlq0DcKM/RRGUlYm6ULS44+qcGGB4sZMQDkn2giycV90lVb2mZFUl
	 D5ZBSOHDnQmuzjpNQUtTwqG3fHRV/8YQaBbGzUnwjLzJcicyqT4zaeT34BidSkWAjUI01
	 jM1R37LBk5IZIFrm7gzOPmgimEq1UYY0JkjIiXoVk/CPTjMM62mrcnm3W+sPnKrVkTgsF
	 0NtEK7gUndV+66l1NE3g8mZ6XT4DE/8zIjyKQMeR6mTPtu1Tnq6OSXGIVAQsf1cHrzovq
	 KemXw/oeNX14J126VTADQubz0B7RAZAAtPBAHEpcyHpu6Q6MjjBg+UxyauIXSDI7Tzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QqSGleE90nO1/2fq2ul0ET4gy0VdxBD1ukGzGKD50oA=;
	b=UUQUL23+k3Ikdq5DgTP8dGer0+4alORW5JYbRnWvodbVMd6196RJAxIxw9j9FEdoaNjQ
	 cHLnim6CgTBeiuYwjDd48R4jjJODqygWqQwlRU/H1p94qXr3fLmVh1C2v/BEAhgNBGeVf
	 EuMw+H8TQ9kbI1CyncEus1ZJh8NWZ0sjCsi5YtXp0iY6zAsZ1ZJ3EjgjtBAwYjNoGxnl0
	 SIeD7oMxeCroGslSwcWdZmhodUXvquDPo2OkzoogmTYaGDBT96XY8/tHA+orkgnVJOoIR
	 jJX9U5hAWboierI5cmfFjDG4arw+KkiUGCJaQdTv0osXvBTTDaMOXOUJ+TDx9HzzTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3zDAYjx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30934609B0B7;
	Mon, 21 Dec 2026 17:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3zDAYjx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2291F000D9;
	Mon, 21 Dec 2026 17:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874311;
	bh=QqSGleE90nO1/2fq2ul0ET4gy0VdxBD1ukGzGKD50oA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n3zDAYjxXj5+GVcC2y5J6llpBkiJyUmv1Xa3OiytYMwzzGq7uxYsY6yfrUxX7DBaa
	 FPCDXhyU48dbEf7n6rw3VpLXITNItC6btzhSdylpO1QvrPIN6iIGd6bKOi33YkpVAP
	 KnZxGf74tYS2phOlIZsWyPcDtY4rWdz9zEPSuiS97/HLCiFshP/sMDAzxQXvGcRZVY
	 1PGjgcbMSruPSdWTKOZgyJzFNFTFcMYMZ3+PekvwAoTVPHx7o5twEya1g29EI+xSAV
	 /k3b3T5GFZWaYt21tnB42vTTVjG9Wu9uWc1VY4r2QCKJZG3heMaxQ4qIAX3g3flX7K
	 bkG5vbiEj9q2Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yonghao Zhang <hyz3367@gmail.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Sasha Levin <sashal@kernel.org>,
	andersson@kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] remoteproc: sysfs: Fix stale coredump attribute documentation
Date: Mon, 21 Dec 2026 11:58:29 -0500
Message-ID: <20261221171316.1184659-594-sashal@kernel.org>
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

From: Yonghao Zhang <hyz3367@gmail.com>

[ Upstream commit a020648a799bf0c9ee2c3d4d4748de3d110e777b ]

The documentation of the 'coredump' sysfs entry still advertises a
"default" configuration option and describes it as the default value
of the entry.  Both date back to before the option was renamed to
"enabled" and the default configuration was changed to "disabled".

Update the comment to describe the three options the store callback
actually accepts, "disabled", "enabled" and "inline", along with the
real default value, and fix the coredump_show() comment which wrongly
claims the configuration is exposed via debugfs.

Assisted-by: Claude-Code:glm-5.3
Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
Link: https://lore.kernel.org/r/20260911030944.1645477-1-hyz3367@gmail.com
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a020648a799b` to the checked-out v7.3.6 tree.** Its source
tells readers to write `default` to the remoteproc `coredump` attribute.
On a writable device outside the crashed state, that value returns
`-EINVAL`. The accepted value for buffered dumps is `enabled`, and the
initial setting is `disabled`. The patch corrects those instructions and
the interface name, applies cleanly, and changes only comments. It
qualifies under the requested documentation-fix exception. [Local sysfs
implementation](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_sysfs.c:79)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `remoteproc: sysfs`. Action `Fix`. The stated
intent is to correct stale documentation for the `coredump` attribute. |
| 1.2 Tags | `Assisted-by: Claude-Code:glm-5.3` · `Signed-off-by:
Yonghao Zhang <hyz3367@gmail.com>` · `Link:` [original submission](https
://lore.kernel.org/r/20260911030944.1645477-1-hyz3367@gmail.com) ·
`Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>`. The
committed message has no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-
by`, `Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies three errors: the advertised write
value, the stated default, and the reference to debugfs above the sysfs
read callback. The message attributes the stale wording to the
historical rename and default change. It gives no affected release,
crash trace, or user incident. |
| 1.4 Hidden fix | The subject describes the defect accurately. Every
edit is inside a C comment. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/remoteproc/remoteproc_sysfs.c`,
with 4 insertions and 3 deletions. The edits sit above `coredump_show()`
and `coredump_store()`. |
| 2.2 Hunks | The first hunk changes `debugfs` to `sysfs` above the read
callback. The second changes the stated initial value from `default` to
`disabled` and the command for a buffered dump from `default` to
`enabled`. |
| 2.3 Mechanism | `coredump_store()` accepts `disabled`, `enabled`, and
`inline`. An unmatched string reaches `-EINVAL` after the crashed-state
guard. `rproc_alloc()` zero-allocates the object, and
`RPROC_COREDUMP_DISABLED` is enum value zero. [Write
callback](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_sysfs.c:104) ·
[Allocation](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_core.c:2509) ·
[Enum](/home/sasha/linux-cve/include/linux/remoteproc.h:169) |
| 2.4 Quality | Each replacement matches the implementation. A GCC
comparison that stripped comments and suppressed line markers produced
identical output for the two files. Runtime regression risk is
negligible. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `f75c6043a38b8` introduced all three incorrect lines when
it added the sysfs attribute. The parser already accepted `enabled` in
that commit. Ancestry checks place the introduction in v5.10-rc1, after
v5.9, and confirm it is in local `HEAD`. |
| 3.2 Origin | The committed candidate has no `Fixes` trailer. The
original submission names `bf41a0910cb2`, which renamed the mode and
made disabled the default. That commit is in `HEAD`. The subsequent
sysfs addition introduced the stale text. |
| 3.3 File history | Later changes include `145e1da374bcb`, which
switched the read callback to `sysfs_emit()`, and `26c9da5194991`, which
added read-only attribute support. Both incorrect `default` references
and the `debugfs` comment survive in v7.3.6. |
| 3.4 Author | Yonghao Zhang also authored a remoteproc trace-buffer
diagnostics change. Local `MAINTAINERS` lists Bjorn Andersson and
Mathieu Poirier for remoteproc. Poirier signed this commit. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:23081) |
| 3.5 Prerequisites | The correction introduces no symbol or data
dependency. The checked-out file exactly matches the candidate’s parent
blob. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by exact patch
ID. It found one revision, v1. The retrieved thread contains the
submission and Poirier’s reply confirming application. Neither message
raises an objection, requests a revision, or nominates it for stable. [S
ubmission](https://lore.kernel.org/r/20260911030944.1645477-1-
hyz3367@gmail.com) · [Maintainer
reply](https://lore.kernel.org/r/aqlhPFma-h9TjRc6@p14s) |
| 4.2 Recipients | `b4 dig -w` identified both remoteproc maintainers,
Rishabh Bhatnagar, `linux-remoteproc`, and `linux-kernel` among the
recipients. The thread records Poirier’s response. |
| 4.3 Bug report | The commit links to the patch submission. The thread
contains no separate incident report, test result, or affected-user
count. |
| 4.4 Series | Poirier mentioned two patches. The author/date archive
search identified the other as the separately submitted trace-buffer
naming change, `e23eab619b0d2`. It touches `remoteproc_core.c`. The
comment correction applies independently. |
| 4.5 Stable discussion | Stable-archive searches by subject and by
issue keywords returned no matches. No separate stable rationale or
objection was found in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `coredump_show()` and `coredump_store()` are the two
documented callbacks. Their bodies are identical before and after the
patch. |
| 5.2 Callers | `DEVICE_ATTR_RW(coredump)` binds the two callbacks.
`rproc_attrs` includes the attribute in the remoteproc device class.
[Declaration](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_sysfs.c:128) · [Class
registration](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_sysfs.c:237) |
| 5.3 Callees | The read callback uses `sysfs_emit()` and the mode-to-
string table. The write callback checks for `RPROC_CRASHED`, compares
strings with `sysfs_streq()`, and assigns `dump_conf` on a match. |
| 5.4 Reachability | A userspace attribute read or permitted write
reaches the corresponding callback through sysfs and `dev_attr_show()`
or `dev_attr_store()`. The ordinary attribute mode is `0644`. Remoteproc
can restrict it to `0444`. [Sysfs dispatch](/home/sasha/linux-
cve/fs/sysfs/file.c:136) · [Device dispatch](/home/sasha/linux-
cve/drivers/base/core.c:2483) · [Visibility rule](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_sysfs.c:221) |
| 5.5 Sibling interfaces | The separate debugfs implementation already
documents `disabled` as the default. The published sysfs ABI already
lists all three valid values. This limits the benefit to readers
consulting the driver source. [Debugfs comment](/home/sasha/linux-
cve/drivers/remoteproc/remoteproc_debugfs.c:55) · [Sysfs
ABI](/home/sasha/linux-cve/Documentation/ABI/testing/sysfs-class-
remoteproc:62) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. The incorrect text is present at lines 79, 90, and 97
of the checked-out source. |
| 6.2 Application | The local file and upstream parent both hash to
`925b0cdbe57788cfedaef668868624293e42135b`. `git apply --check
--verbose` succeeded without adjustment. |
| 6.3 Equivalent fix | File history and direct inspection confirm that
the local tree still contains all three errors. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in the supplied classification. This
is the shared sysfs interface for remoteproc devices. Its build is gated
by `CONFIG_REMOTEPROC`. [Build rules](/home/sasha/linux-
cve/drivers/remoteproc/Makefile:6) |
| 7.2 Activity | The latest 20 local remoteproc commits include core and
platform-driver work through November 2026. Blame independently
establishes the much older origin of these comments. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Developers and operators who consult the stable
driver source for remoteproc coredump configuration benefit directly. |
| 8.2 Trigger | Following the comment and writing `default` to a
writable attribute reaches the invalid-value branch outside the crashed
state. Other users can normally read the attribute. The frequency of
mistaken writes is unverified. |
| 8.3 Severity | **LOW.** The incorrect instruction describes a write
the parser rejects before assigning a new mode. The evidence establishes
a documentation error and a deterministic rejection. The thread reports
no crash, corruption, or lost dump. |
| 8.4 Trade-off | The benefit is modest and concrete: a source reader
can identify the working command and the initial state. The exact
preimage match, successful application check, and identical non-comment
source make the backport risk negligible. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** three verifiable inaccuracies, a maintainer-
handled upstream correction, and an exact local fit. **Against:** the
public ABI guide is already accurate, and the defect has low severity.
**Unverified:** incidence in deployments and independent hardware
testing. |
| 9.2 Stable criteria | **1. Correct and tested — PASS** for the
documentation change: implementation cross-check and GCC comparison.
**2. Real bug — PASS:** the source advertises a rejected command. **3.
Important runtime issue — FAIL:** severity is low. **4. Small and
contained — PASS:** one file, +4/−3. **5. No new feature or API — PASS.
6. Applies locally — PASS:** dry-run succeeded. |
| 9.3 Exception | **Documentation/comment correction.** The local stable
rules exclude trivial edits without user benefit. Giving the actual
command for enabling buffered dumps supplies a specific benefit under
the documentation exception in the request. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) |
| 9.4 Decision | Include the correction in v7.3.6 under that exception.
No prerequisite or backport adjustment is needed. |

### Verification

- **Phase 1.** Located the upstream commit by path-limited subject
  search and read its full message and trailers with `git show`. The
  initial `master` lookup missed it. The named upstream release ref
  resolved it to `a020648a799b`.
- **Phase 2.** Inspected the upstream diff, local parser, string table,
  allocator, and enum. GCC produced identical 4,983-byte output from
  both source versions with comments and line markers removed and
  includes unexpanded.
- **Phase 3.** Ran line-limited blame, inspected both origin commits,
  checked release and `HEAD` ancestry, and searched the file and author
  histories. Compared the sign-off with local `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both
  messages. A combined `-a -w` invocation was rejected, so the options
  were run separately. The web reader could not open the archive pages,
  and a direct raw fetch returned HTTP 403. The b4 mbox supplied the
  full thread. Public-inbox searches returned the two separate author
  submissions and no matching stable discussion.
- **Phase 5.** Semcode was unavailable. Traced the callbacks through the
  attribute macros, class registration, sysfs operations, and device
  dispatch in source. Compared debugfs and the ABI guide.
- **Phase 6.** Verified the checkout by `git describe`, `HEAD`, and the
  Makefile version. Compared blob IDs, dry-ran the exact patch, and
  searched local history for an equivalent correction. Initial sandbox
  startup failed because `/tmp` had exhausted its inodes. The read-only
  checks succeeded on retry.
- **Phase 7.** Checked the remoteproc Kbuild entries, maintainer entry,
  and latest 20 path-limited subsystem commits.
- **Phase 8.** Checked permissions, the crashed-state guard, and the
  invalid-value return path. The failure mode was verified from source.
  No live hardware test was performed.
- **Phase 9.** Compared the findings with the checked-out stable rules
  and the requested documentation exception. The decision rests on the
  verified mismatch, clean applicability, and limited scope.

**YES**

 drivers/remoteproc/remoteproc_sysfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_sysfs.c b/drivers/remoteproc/remoteproc_sysfs.c
index 925b0cdbe5778..c37736ff4acc6 100644
--- a/drivers/remoteproc/remoteproc_sysfs.c
+++ b/drivers/remoteproc/remoteproc_sysfs.c
@@ -76,7 +76,7 @@ static const char * const rproc_coredump_str[] = {
 	[RPROC_COREDUMP_INLINE]		= "inline",
 };
 
-/* Expose the current coredump configuration via debugfs */
+/* Expose the current coredump configuration via sysfs */
 static ssize_t coredump_show(struct device *dev,
 			     struct device_attribute *attr, char *buf)
 {
@@ -87,14 +87,15 @@ static ssize_t coredump_show(struct device *dev,
 
 /*
  * By writing to the 'coredump' sysfs entry, we control the behavior of the
- * coredump mechanism dynamically. The default value of this entry is "default".
+ * coredump mechanism dynamically. The default value of this entry is
+ * "disabled".
  *
  * The 'coredump' sysfs entry supports these commands:
  *
  * disabled:	This is the default coredump mechanism. Recovery will proceed
  *		without collecting any dump.
  *
- * default:	When the remoteproc crashes the entire coredump will be
+ * enabled:	When the remoteproc crashes the entire coredump will be
  *		copied to a separate buffer and exposed to userspace.
  *
  * inline:	The coredump will not be copied to a separate buffer and the
-- 
2.53.0

