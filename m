Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873693;
	b=aV09X69yRm7CBEYsBDVTYsEf4BSo0ixNAiJ0bNfMOYeoboVIx1N5TrFOgC9xIP65jzJg
	 tz7wIMI/45I1DVY37yNQHd5s20pbQ04nQpsRLDmoEV1lnqxYYm2wzwrJXK1GDnc2EUxYf
	 WHyAp6KgAS/Zkl1RqLoSU52Bd1FI4TTDcUYqyzyIXdVAs5MrUp+QKAkfxS9bgf7/ZNfiP
	 OGW8pUpqxUQhf3rzPBYtMkiaauzLO49yizv6JN1C51SYoGww27nRrOCFi1jOIKW/V19wv
	 EUhuZay52WEcWoxh0ATrVGFvFj3fyP/RugUh/CtiMdI32VsPDV5Y3OjwvJiQsOPFp6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yoSCAm28ipYN9p1YMis0TqQoR6RD+Y0eAJaEI7FjsqY=;
	b=zdB24LGF8qO8Ph7Ub4uHCsoWEzivoeYG0KvXW+vtnv03m/9rfLr+xoYA8oeC/xtCptdP
	 syB+MV3+FupDEodeW6YFiHFwdO+iMwnD2ZfTjopQm6mNydwDSGE34f0nKNDWycgv/midY
	 czymeLbLag7kXd2JxL2cZTFC5EUY263RaW6VTswRCh7ZyZoWxpKo1OOZlnqgUcxq3QS/L
	 sSTbqKm0i56KATD+uStFG1WGXzhvMwcwrYFxgs1zFFH72+QWJGe6RnHmTxvbZarHfRt1n
	 S5LgM+BXn9PGe+Uos0gj4uwyURX9QA51HFEhntKSwKVAK+/vIObOjAgYbKuVEcIhViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZX9UPSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915CF60A6F6A;
	Mon, 21 Dec 2026 17:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZX9UPSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B701F008B4;
	Mon, 21 Dec 2026 17:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873693;
	bh=yoSCAm28ipYN9p1YMis0TqQoR6RD+Y0eAJaEI7FjsqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hZX9UPSMnBN/ucpaVyJBDoNzPYrqdWGGQ0Xua3WdFMBUg7G/2uo8Ml925fWIQUh+N
	 jIZ4CeFE7GdaeSRKRQNu4MLYr7g1O47ocbhYXQvn5FU1tQ6FD3jFSoTHpKXZxQqF/3
	 zzkPGJ27ocH4uI/tzrt7SY02wQjkky1REJWUBRUTml1WgmqNX9s7LlJCz17sVbyTEI
	 9HOxVoZhTzJoT2+A/9lvPnhvYpWkGH4SCEQXpzC8Q4KhPPHFqZajL93ROfLdn2aBKo
	 /Gt5JghRwE9MaTLJV0jhQjbs7Nhxsh79aE6Ua0ZD6Sbeak5KQH70tSzc0KLr2q5PoJ
	 7/f6L/SVkVprw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stanley Jhu <stanleyjhu@google.com>,
	Xilin Wu <sophon@radxa.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jejb@linux.ibm.com,
	martin.petersen@oracle.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] scsi: ufs: core: Fast-abort unsupported Query IDNs
Date: Mon, 21 Dec 2026 11:53:04 -0500
Message-ID: <20261221171316.1184659-269-sashal@kernel.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit d1fa5cea5dcd72a9ec21b835c572a28c0c3f4fbf ]

JEDEC JESD220F specifies that devices not supporting an optional Query IDN
return QUERY_RESULT_INVALID_IDN (0xFD) in the Query Response UPIU.

ufshcd_dev_cmd_completion() maps all non-zero Query responses to -EINVAL
and logs dev_err(). A device declining an optional IDN is spec-compliant,
so this reports an error that did not occur and leaves the retry loops
resending a request the device will never accept.

Decode 0xFD as -EOPNOTSUPP, terminate the query retry loops on it, and drop
the dev_err() in the query wrappers and descriptor readers for that
case. Other errors are logged and retried as before.

The suppressed dev_err() calls carried the opcode and IDN; log them with
dev_dbg() where the response is decoded.

Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Tested-by: Xilin Wu <sophon@radxa.com>
Link: https://patch.msgid.link/20260911024319.1346706-2-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d1fa5cea5dcd` to the checked-out `v7.3.6` tree.** This
kernel treats a device’s definitive “unsupported Query IDN” response as
`-EINVAL`. For flag and ordinary attribute requests, that can turn one
rejection into three identical commands and repeated error logs. The
patch fixes that behavior independently, applies cleanly, and compiled
against this tree.

The hardware report establishes a narrower benefit for timestamps. On
the reported Kioxia device, this patch removes two of the three error
messages. The timestamp caller still logs once and tries again on a
later resume. Companion commit `00eec343c730` addresses that remaining
behavior. [Hardware report](https://lists.openwall.net/linux-
kernel/2026/09/10/207) · [Series cover
letter](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/09327.html)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `scsi: ufs: core`. Action `Fast-abort`. Stop
  retrying a Query once the UFS device says it does not support the
  identifier.
- **1.2 Record:** The four trailers are `Signed-off-by: Stanley Jhu
  <stanleyjhu@google.com>`, `Tested-by: Xilin Wu <sophon@radxa.com>`,
  the `Link:` to the original submission, and `Signed-off-by: Martin K.
  Petersen (Oracle) <mkp@kernel.org>`. There are no `Fixes:`, `Reported-
  by:`, `Reviewed-by:`, `Acked-by:`, or stable `Cc:` trailers. [Original
  submission](https://patch.msgid.link/20260911024319.1346706-2-
  stanleyjhu@google.com)
- **1.3 Record:** The author identifies `0xFD` as the JESD220F response
  for an unsupported optional IDN. The host loses that distinction, logs
  an error, and can retry a request that the device has definitively
  declined. The message names no affected kernel release and reports no
  crash. The local UFS header independently identifies `0xFD` as
  `QUERY_RESULT_INVALID_IDN`. [Local response
  definitions](/home/sasha/linux-cve/include/ufs/ufs.h:534)
- **1.4 Record:** This is an explicit protocol-handling fix. Its
  functional effect is visible in the number of commands sent as well as
  in the logs.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `drivers/ufs/core/ufshcd.c`, with 23
  insertions and six deletions across ten functions. All ten hunks
  concern the same Query result. [Submitted
  diff](https://lkml.iu.edu/2609.1/09328.html)
- **2.2 Record:** The before-and-after behavior of each hunk is below.
  Function names use their common `ufshcd_` prefix except where shown.

| Function | Behavior on an unsupported IDN |
|---|---|
| `dev_cmd_completion` | Changes `-EINVAL` plus `dev_err()` to
`-EOPNOTSUPP` plus `dev_dbg()` with the request opcode and IDN. |
| `query_flag_retry` | Returns after the first rejection. Previously it
exhausted three attempts and logged a final failure. |
| `query_flag` | Takes the existing unlock path before logging or
writing the output flag. |
| `query_attr` | Takes the existing unlock path before logging or
writing the output value. |
| `query_attr_retry` | Returns after the first rejection, avoiding two
further commands and the final error log. |
| `query_attr_qword` | Skips its error log and returns through the
existing unlock path. This helper already issues one command per call. |
| `__ufshcd_query_descriptor` | Skips its error log and reaches the
cleanup that clears the descriptor pointer and unlocks. |
| `query_descriptor_retry` | Adds `-EOPNOTSUPP` to its stop conditions.
The old `-EINVAL` mapping already stopped this loop on `0xFD`, so
descriptor requests still take one attempt. |
| `read_desc_param` | Skips its error log and reaches the existing
temporary-buffer cleanup. |
| `read_string_desc` | Skips its error log while preserving the negative
return, null output pointer, and buffer cleanup. |

- **2.3 Record:** The bug is loss of a protocol distinction. The retry
  policy needs to distinguish a permanent device rejection from a
  failure worth retrying. The success path still copies the Query
  response, and other nonzero Query response bytes retain their existing
  decoding. [Local decoder](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:3282)
- **2.4 Record:** The fix is narrow and preserves resource cleanup. The
  main compatibility consideration is the more specific errno. For
  example, `device_lvl_exception_id_show()` passes the errno to
  userspace. Also, if a device rejects a unit-descriptor query with
  `0xFD`, `ufshcd_lu_init()` will take its existing queue-depth-one
  fallback. That consequence follows from the code. The hardware report
  concerns timestamps. [Sysfs caller](/home/sasha/linux-
  cve/drivers/ufs/core/ufs-sysfs.c:590) · [Queue-depth
  fallback](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:5525)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `1a78a56ea652` as the change that
  assigned `-EINVAL` and logged every nonzero Query response. It first
  appears in `v6.14-rc2` and is an ancestor of this checkout. The flag
  and attribute retry policies are older, dating to `dc3c8d3a7d45` and
  `5e86ae441c73` in 2016. The descriptor early exit on `-EINVAL` dates
  to `a70e91b8bbaa`.
- **3.2 Record:** There is no `Fixes:` target. I inspected the blame-
  identified commit instead. It corrected an earlier path that could
  return success for a nonzero Query response. The candidate preserves
  that correction and gives `0xFD` a specific failure result.
- **3.3 Record:** Recent local UFS core history includes clock-scaling,
  command-completion, and auto-hibernation fixes. The relevant series
  relationship is explicit: this candidate is patch 1/2, followed by
  `00eec343c730`, which consumes `-EOPNOTSUPP` in the timestamp caller.
  [Series cover
  letter](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/09327.html)
- **3.4 Record:** Stanley Jhu is a recurring UFS contributor. Local
  author history includes device-command abort and completion fixes such
  as `53d975c6dc84` and `d57db743a4a5`. `MAINTAINERS` lists Martin K.
  Petersen as a SCSI maintainer and Alim Akhtar, Avri Altman, and Bart
  Van Assche as UFS reviewers. [SCSI entry](/home/sasha/linux-
  cve/MAINTAINERS:24586) · [UFS entry](/home/sasha/linux-
  cve/MAINTAINERS:28065)
- **3.5 Record:** No missing prerequisite surfaced. The local tree
  supplies the response constant, request fields, qword helper, and
  cleanup paths. The dependency points from the timestamp companion to
  this candidate. The candidate applies and builds independently.

### Phase 4 — Mailing lists and hardware evidence

- **4.1 Record:** `b4 dig` matched the submission by patch ID. `b4 dig
  -a` found v1, dated September 11, 2026. The six-message submission
  thread includes the hardware-test follow-up and Petersen’s acceptance.
  It contains no NAK or explicit stable nomination. A separate reply
  mentions a possible v2, but the revision search found no later
  submission. [Original patch](https://patch.msgid.link/20260911024319.1
  346706-2-stanleyjhu@google.com) · [Maintainer
  reply](https://lkml.iu.edu/2610.0/09672.html)
- **4.2 Record:** `b4 dig -w` lists Petersen, James Bottomley, Akhtar,
  Altman, Van Assche, `linux-scsi`, and `linux-kernel` among the
  recipients. The testing credit belongs to Wu. The recipient list alone
  does not establish individual review endorsements.
- **4.3 Record:** Wu reported three error messages during initialization
  and runtime resume on a Kioxia `THGJFJT2T85BAT0A`, firmware `0002`. Wu
  confirmed that the **two-patch series**, tested without the model
  quirk, made the error disappear. This establishes one identifiable
  hardware report. The author also reported an arm64 compile test of the
  series. [Device and firmware report](https://lists.openwall.net/linux-
  kernel/2026/09/10/207) · [Hardware-test
  reply](https://lists.openwall.net/linux-kernel/2026/09/15/2193) ·
  [Compile-test
  report](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/09327.html)
- **4.4 Record:** Patch 2 records whether timestamps are supported and
  stops future writes after the first rejection. Patch 1 alone fixes
  shared response decoding, flag and attribute retries, and lower-level
  logging. [Series description](https://lkml.iu.edu/hypermail/linux/kern
  el/2609.1/09327.html)
- **4.5 Record:** Jhu explicitly raised a per-model quirk as an
  alternative for stable in the hardware-report thread. I found no
  maintainer objection to the generic fix and no explicit request for
  this candidate in the retrieved discussion. Stable-archive searches
  returned no match for the subjects or device model. [Stable-specific
  discussion](https://lists.openwall.net/linux-kernel/2026/09/17/1277)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The ten modified functions are listed in Phase 2. No
  function is added. Semcode was unavailable, so I used `git grep -p`,
  the diff, and direct source inspection.
- **5.2 Record:** The decoder is called by `ufshcd_exec_dev_cmd()` and
  the advanced RPMB handler. The changed branch handles Query responses.
  Flag helpers serve device initialization, background operations,
  WriteBooster, and sysfs. Ordinary attribute helpers serve clock
  configuration, exception handling, WriteBooster, sysfs, hwmon, and TX
  equalization. Qword callers include timestamp setup, TX equalization,
  and sysfs. The descriptor retry wrapper calls
  `__ufshcd_query_descriptor()` and is used by descriptor and sysfs
  string readers. `ufshcd_read_desc_param()` serves unit, device,
  geometry, power, string, and sysfs reads. `ufshcd_read_string_desc()`
  serves device identification and sysfs. [Core management
  path](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:3383) · [Sysfs
  queries](/home/sasha/linux-cve/drivers/ufs/core/ufs-sysfs.c:1486)
- **5.3 Record:** The single-query helpers call `ufshcd_exec_dev_cmd()`,
  which issues the command, decodes its completion, and releases the
  management command. Query construction copies the outgoing opcode and
  IDN into the fields used by the new debug message. The wrappers retain
  their unlock and free paths. [Request construction](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:2862) · [Command
  execution](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:3383)
- **5.4 Record:** The reported path is `ufshcd_post_device_init()` or
  `__ufshcd_wl_resume()` → `ufshcd_set_timestamp_attr()` →
  `ufshcd_query_attr_qword()` → `ufshcd_exec_dev_cmd()` →
  `ufshcd_dev_cmd_completion()`. Userspace can also reach Query handling
  through readable sysfs attributes. [Initialization](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:9436) · [Resume](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:10570) · [Sysfs qword
  read](/home/sasha/linux-cve/drivers/ufs/core/ufs-sysfs.c:590)
- **5.5 Record:** Nearby code already uses `-EOPNOTSUPP` when a logical
  unit has no unit descriptor. The descriptor retry loop also already
  distinguishes terminal errors. Both patterns support the candidate’s
  interpretation. [Unit descriptor helper](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:3996) · [Descriptor retry
  loop](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:3782)

### Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. The generic `-EINVAL` decoder and
  three-attempt retry limit are both present. [Kernel
  version](/home/sasha/linux-cve/Makefile:2) · [Retry
  limit](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:62) ·
  [Decoder](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:3282)
- **6.2 Record:** `git apply --check --verbose` accepted all ten hunks,
  each with a 24-line offset. I applied the exact patch to a temporary
  copy of the local source and successfully built
  `drivers/ufs/core/ufshcd.o` for x86-64 with `CONFIG_SCSI_UFSHCD=y`. No
  backport edits were needed.
- **6.3 Record:** The local quirk table suppresses timestamp writes for
  two other Kioxia models. It contains neither Wu’s reported model nor a
  generic response-code fix. The current timestamp caller still logs
  every nonzero result. [Quirk table](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:318) · [Timestamp
  caller](/home/sasha/linux-cve/drivers/ufs/core/ufshcd.c:9263)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** This is shared UFS host-controller code
  under SCSI. Its scope is systems using UFS storage with
  `CONFIG_SCSI_UFSHCD` enabled. [UFS Kconfig](/home/sasha/linux-
  cve/drivers/ufs/Kconfig:6)
- **7.2 Record:** The subsystem is active. The latest 20 local UFS core
  commits include November changes to auto-hibernation, abort handling,
  command completion, and clock scaling. Blame establishes the age of
  this particular bug independently of that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users have UFS hardware that returns `0xFD`
  for a requested IDN. The verified field example is the Kioxia model
  above. The fix also covers flag and ordinary attribute requests
  through the same decoder. [Hardware
  report](https://lists.openwall.net/linux-kernel/2026/09/10/207)
- **8.2 Record:** The reported trigger is device initialization or a
  runtime resume that restores the device to active power mode. It
  requires no race. An unprivileged reader can also initiate relevant
  queries through mode-`0444` sysfs attributes when exposed. The device
  determines the response. [Resume condition](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:10565) · [Sysfs
  attribute](/home/sasha/linux-cve/drivers/ufs/core/ufs-sysfs.c:657) ·
  [Attribute permissions](/home/sasha/linux-
  cve/include/linux/device.h:201)
- **8.3 Record:** **MEDIUM** for recurring false storage errors and
  unnecessary device commands. The timestamp helper returns `void`, and
  its caller continues after a rejected write. The report establishes
  misleading diagnostics during normal operation. It supplies no
  evidence of failed resume, lost I/O, corruption, or a security impact.
  [Timestamp implementation](/home/sasha/linux-
  cve/drivers/ufs/core/ufshcd.c:9263) · [Reported
  symptoms](https://lists.openwall.net/linux-kernel/2026/09/10/207)
- **8.4 Record:** **Moderate benefit, low regression risk.** A flag or
  ordinary attribute rejection saves two commands per retry-wrapper
  invocation. The reported timestamp case loses two lower-level error
  messages immediately. The identifiable risks are the observable errno
  change, the unit-descriptor fallback, and reduced error-level
  visibility for any `0xFD` response. The opcode and IDN remain
  available through `dev_dbg()`.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a field report, a
  hardware-tested series, a permanent protocol rejection that the local
  kernel retries, a clean apply, and a successful local object build.
  The limitations are the remaining timestamp-caller message, the errno
  change visible to some callers, and the absence of a standalone
  hardware run or measured latency improvement.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Explicit device result,
preserved cleanup, successful local build, and hardware testing of the
series. |
| Fixes a real user bug | PASS | Wu documented the device, firmware,
trigger, and three diagnostics. |
| Important enough for stable | PASS | A compliant storage device
produces recurring errors during normal operation, and the shared retry
policy can reissue definitively rejected commands. |
| Small and contained | PASS | One driver file, 23 insertions and six
deletions, all handling the same response. |
| No new feature or API | PASS | Existing requests and interfaces are
used throughout. Some callers observe a more specific errno. |
| Applies to this tree | PASS | All ten hunks apply directly and the
patched object builds. |

- **9.3 Record:** This qualifies as a hardware interoperability bug fix
  under the ordinary stable rules. It adds no model quirk, device ID, DT
  entry, build fix, or documentation exception.
- **9.4 Record:** The candidate has standalone value on `v7.3.6`. The
  companion is needed for suppressing subsequent timestamp writes, while
  the shared decoder and retry fixes are worth taking on their own.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a path-limited subject search and read its
complete message, four trailers, and local `0xFD` definition. |
| 2 | Used `git show --numstat`, inspected all ten hunks and their
cleanup labels, and ran `git diff --check`. Confirmed `+23/−6` with no
whitespace errors. |
| 3 | Ran line-limited `git blame`, inspected the originating diff and
companion commit, and checked ancestry against `HEAD` and release tags.
Path-limited file and author histories established the retry origins and
contributor context. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the six-message
submission and four-message hardware thread. Direct Lore web requests
failed, so I cross-checked the mailboxes against public archive copies.
Stable-specific mailbox queries returned no matches. |
| 5 | Traced callers with `git grep -p` and read request construction,
completion, wrapper cleanup, sysfs, initialization, and resume paths.
Checked the existing `-EOPNOTSUPP` consumer in logical-unit
initialization. |
| 6 | Checked `git describe HEAD`, Makefile version, quirk entries,
local file history, and exact patch application. Built the patched
object in `/tmp` and verified it was an x86-64 relocatable object. The
reviewed source file still matches `HEAD`. |
| 7 | Checked UFS Kconfig, Kbuild, `MAINTAINERS`, and the latest 20
local UFS core commits. |
| 8 | Cross-checked the three reported timestamp messages against their
call sites. Counted flag and attribute attempts from the loop bound.
Checked the timestamp return type, resume condition, sysfs errno
propagation, and read permissions. |
| 9 | Read the local stable rules and assessed the candidate
independently of its companion. **Unverified:** standalone hardware
behavior on this checkout, prevalence beyond the reported device, and
elapsed-time savings. The full JEDEC text was unavailable for
independent inspection. Its interpretation is attributed to the patch
author and corroborated by the kernel constant and device report. |

**YES**

 drivers/ufs/core/ufshcd.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 2c1a14e25099a..07e4adc497ce7 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -3286,6 +3286,11 @@ ufshcd_dev_cmd_completion(struct ufs_hba *hba, struct ufshcd_lrb *lrbp)
 
 		if (response == 0) {
 			err = ufshcd_copy_query_response(hba, lrbp);
+		} else if (response == QUERY_RESULT_INVALID_IDN) {
+			err = -EOPNOTSUPP;
+			dev_dbg(hba->dev, "%s: unsupported opcode 0x%x idn 0x%x\n",
+				__func__, lrbp->ucd_req_ptr->qr.opcode,
+				lrbp->ucd_req_ptr->qr.idn);
 		} else {
 			err = -EINVAL;
 			dev_err(hba->dev, "%s: unexpected response in Query RSP: %x\n",
@@ -3448,6 +3453,8 @@ static int ufshcd_query_flag_retry(struct ufs_hba *hba,
 
 	for (retries = 0; retries < QUERY_REQ_RETRIES; retries++) {
 		ret = ufshcd_query_flag(hba, opcode, idn, index, flag_res);
+		if (ret == -EOPNOTSUPP)
+			return ret;
 		if (ret)
 			dev_dbg(hba->dev,
 				"%s: failed with error %d, retries %d\n",
@@ -3514,7 +3521,8 @@ int ufshcd_query_flag(struct ufs_hba *hba, enum query_opcode opcode,
 	}
 
 	err = ufshcd_exec_dev_cmd(hba, DEV_CMD_TYPE_QUERY, timeout);
-
+	if (err == -EOPNOTSUPP)
+		goto out_unlock;
 	if (err) {
 		dev_err(hba->dev,
 			"%s: Sending flag query for idn %d failed, err = %d\n",
@@ -3579,7 +3587,8 @@ int ufshcd_query_attr(struct ufs_hba *hba, enum query_opcode opcode,
 	}
 
 	err = ufshcd_exec_dev_cmd(hba, DEV_CMD_TYPE_QUERY, dev_cmd_timeout);
-
+	if (err == -EOPNOTSUPP)
+		goto out_unlock;
 	if (err) {
 		dev_err(hba->dev, "%s: opcode 0x%.2x for idn %d failed, index %d, err = %d\n",
 				__func__, opcode, idn, index, err);
@@ -3617,6 +3626,8 @@ int ufshcd_query_attr_retry(struct ufs_hba *hba,
 	for (retries = QUERY_REQ_RETRIES; retries > 0; retries--) {
 		ret = ufshcd_query_attr(hba, opcode, idn, index,
 						selector, attr_val);
+		if (ret == -EOPNOTSUPP)
+			return ret;
 		if (ret)
 			dev_dbg(hba->dev, "%s: failed with error %d, retries %d\n",
 				__func__, ret, retries);
@@ -3678,6 +3689,8 @@ int ufshcd_query_attr_qword(struct ufs_hba *hba, enum query_opcode opcode,
 	}
 
 	err = ufshcd_exec_dev_cmd(hba, DEV_CMD_TYPE_QUERY, dev_cmd_timeout);
+	if (err == -EOPNOTSUPP)
+		goto out_unlock;
 	if (err) {
 		dev_err(hba->dev, "%s: opcode 0x%.2x for idn %d failed, index %d, selector %d, err = %d\n",
 			__func__, opcode, idn, index, sel, err);
@@ -3741,7 +3754,8 @@ static int __ufshcd_query_descriptor(struct ufs_hba *hba,
 	}
 
 	err = ufshcd_exec_dev_cmd(hba, DEV_CMD_TYPE_QUERY, dev_cmd_timeout);
-
+	if (err == -EOPNOTSUPP)
+		goto out_unlock;
 	if (err) {
 		dev_err(hba->dev, "%s: opcode 0x%.2x for idn %d failed, index %d, err = %d\n",
 				__func__, opcode, idn, index, err);
@@ -3784,7 +3798,7 @@ int ufshcd_query_descriptor_retry(struct ufs_hba *hba,
 	for (retries = QUERY_REQ_RETRIES; retries > 0; retries--) {
 		err = __ufshcd_query_descriptor(hba, opcode, idn, index,
 						selector, desc_buf, buf_len);
-		if (!err || err == -EINVAL)
+		if (!err || err == -EINVAL || err == -EOPNOTSUPP)
 			break;
 	}
 
@@ -3833,6 +3847,8 @@ int ufshcd_read_desc_param(struct ufs_hba *hba,
 	ret = ufshcd_query_descriptor_retry(hba, UPIU_QUERY_OPCODE_READ_DESC,
 					    desc_id, desc_index, 0,
 					    desc_buf, &buff_len);
+	if (ret == -EOPNOTSUPP)
+		goto out;
 	if (ret) {
 		dev_err(hba->dev, "%s: Failed reading descriptor. desc_id %d, desc_index %d, param_offset %d, ret %d\n",
 			__func__, desc_id, desc_index, param_offset, ret);
@@ -3919,8 +3935,9 @@ int ufshcd_read_string_desc(struct ufs_hba *hba, u8 desc_index, u8 **buf, enum u
 	ret = ufshcd_read_desc_param(hba, QUERY_DESC_IDN_STRING, desc_index, 0,
 				     (u8 *)uc_str, QUERY_DESC_MAX_SIZE);
 	if (ret < 0) {
-		dev_err(hba->dev, "Reading String Desc failed after %d retries. err = %d\n",
-			QUERY_REQ_RETRIES, ret);
+		if (ret != -EOPNOTSUPP)
+			dev_err(hba->dev, "Reading String Desc failed after %d retries. err = %d\n",
+				QUERY_REQ_RETRIES, ret);
 		str = NULL;
 		goto out;
 	}
-- 
2.53.0

