Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874575;
	b=NaRuPYyUV7FMpBUxDTk1/1R2aFkxseEunar3ioTaTpTKTxX9tDNojepdVqM4T52JHkMD
	 ydEt0dZqzsyNQb0n9S9/lNz4hz8muVfx4317t/fY1lsMmYhLBwxx6F8+7oZxd1GTgaulj
	 BboRUWtFaLsAI3ftA4pbiVp6J5n/c+l3wAJgNYimRie1CmNNzVoFbPqpNtSooW1WFdeTc
	 szVnenMrcOWXEZtRiG8oRMSupnBlCHulAdZYHuD7TALMblrQm4Sc9bVSWLFwx1o+T9rve
	 qIfJLrRY0mOojDa5ow6eLBobKTzbKaIA5P4fkPwe/RQEomZiPAywTP2Rje3gxOTvd3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XqfiwrXkDilkhv1uAtA7O0hSP/ZYAkh3TCKihg2x0js=;
	b=IzkLcW75p6eWlND9kbNPSR7toLft1I/I0CcOXWRS7wLNBDv2YK4VTKt1SVbEXluv4HD3
	 V0J0IVA155feEHqaJSA9T+6jARViLi8VSUlAifYtRuVOL14Xg9DSDeVrodL5BO0d5JT4Y
	 PlhmvlG67Bfd9oemWF1W5oydTncM3/jhuEK9q5V+8k/1RPSEWOsmtTZw7OLYu3Am2Wlca
	 Dfr/+caWpt5HgZH4P5u8AF78wC1ViGgkVafQ2Q06dh+cUS6tVJGslV66fko/90hknrlw7
	 AxnhNjp3fNMqVTIKVrUim0k644Jpca6AezXpX30fGHHod+X/fdXcEHnqygsg4ldBULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j52UjkH9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FB660AE6E0;
	Mon, 21 Dec 2026 17:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j52UjkH9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119331F000DD;
	Mon, 21 Dec 2026 17:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874574;
	bh=XqfiwrXkDilkhv1uAtA7O0hSP/ZYAkh3TCKihg2x0js=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j52UjkH9r6gxNRwL60ODmDjsO6Nt1haD8eNmTqjjOXM6hlpwKYH6zZB59Og/iG1zN
	 HaTevNrFjmxNd2yipqqhCPQuM3DBg4rhBjHCo0jCUdfcUzy1rE+x39VZtFBCm1e4yE
	 u+vDqhz47URSEIm5yVoZanMdKtXzQwOjOBWtvGavrYTVoEW0aUBWlM9jb5UyiktpnU
	 Hcmnc4KI21UPB1HBMT9+Ot5lXYB/vpzbBjzmL+xlhgrGlfxphYEPiSbyzcszKFjOpJ
	 kZQ8gYVZZ/1n29biaQ49rFFW5WaXUKuTEH+JEYJ1UWdI2nlJBKE5alGQ1Qgd4bqzpO
	 D7aaMjvoQDpAQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Ivan Vecera <ivecera@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] netlink: specs: dpll: declare pad in the nests which carry 64-bit values
Date: Mon, 21 Dec 2026 12:00:59 -0500
Message-ID: <20261221171316.1184659-744-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 398f802dba0108e37c4070096a7a223f11d0babb ]

Pads need to be propagated to subsets if they are used.
Otherwise Python YNL can fail with:

  YnlException: Space 'frequency-range' has no attribute with value '4'

This affects only platforms which care about alignment
so not much real impact.

Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Link: https://patch.msgid.link/20260924231211.568213-3-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `398f802dba01` to the checked-out **v7.3.6** tree. Its DPLL
encoder can emit padding that the local Python YNL decoder rejects. I
reproduced the failure in both affected attribute sets. With only the
four-line patch applied, the same padded messages decoded correctly, and
the unpadded controls returned the same values.

### Phase 1 — Commit message

- **1.1 Record:** `netlink: specs: dpll` is the subsystem prefix. The
  action is *declare*. The patch declares an existing padding attribute
  in two nested DPLL attribute sets.
- **1.2 Record:** The complete trailers are `Reviewed-by: Ivan Vecera
  <ivecera@redhat.com>`, `Signed-off-by: Jakub Kicinski
  <kuba@kernel.org>`, and the `Link:` to the [original submission](https
  ://patch.msgid.link/20260924231211.568213-3-kuba@kernel.org).
- **1.3 Record:** The author reports `YnlException: Space 'frequency-
  range' has no attribute with value '4'` on platforms that need
  alignment padding. The message identifies the missing subset
  declaration and gives no affected release, hardware model, or user
  count.
- **1.4 Record:** This is a functional fix. Python YNL uses the
  specification at runtime to decide whether it can decode a reply.

### Phase 2 — Diff analysis

- **2.1 Record:** One file changes,
  `Documentation/netlink/specs/dpll.yaml`, with four additions and zero
  deletions. No function changes.
- **2.2 Record:** The first hunk adds `pad` to `pin-parent-device`,
  which can carry a signed 64-bit phase offset. The second adds `pad` to
  `frequency-range`, which carries unsigned 64-bit minimum and maximum
  frequencies. Both affect ordinary reply decoding.
- **2.3 Record:** The parent `pin` set already defines attribute 4 as
  `pad`. YNL builds each subset’s numeric lookup table from its
  explicitly listed members. A strict decoder therefore raises an
  exception at lookup, before it reaches the existing code that skips
  known padding. [Subset construction](/home/sasha/linux-
  cve/tools/net/ynl/pyynl/lib/nlspec.py:228) ·
  [Decoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1052)
- **2.4 Record:** The fix reuses the parent attribute’s number and type.
  Regenerating the kernel source, kernel header, and UAPI header
  produced byte-identical files. The generated userspace C header also
  matched, and its source gained exactly two `YNL_PT_IGNORE` entries.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the original subsets to `3badff3a25d8`
  and the padded frequency-range encoder to `9d71b54b65b1`. The parent-
  device phase-offset declaration and encoder came from `c3c6ab95c397`
  and `d7fbc0b7e846`. Release-tag ancestry places all four in v6.7 for
  the first time, and all four are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` trailer to follow. The
  introducing commits above were identified from the affected lines and
  their history.
- **3.3 Record:** Subsequent changes added `operstate` and fractional
  frequency offsets to `pin-parent-device`. An earlier correction,
  `520ad9e96937`, added missing fields to the `pin-get` reply
  description. The local file history and current source still show both
  padding omissions.
- **3.4 Record:** `MAINTAINERS` lists Jakub Kicinski as a YNL and
  general networking maintainer, and Ivan Vecera as a DPLL reviewer.
  Kicinski’s nearby DPLL specification work includes `f4ac7c7a846d` on
  `pin-get` and `28f363015aea` on `pin-set`. [YNL
  maintainers](/home/sasha/linux-cve/MAINTAINERS:30079) · [DPLL
  maintainers and reviewer](/home/sasha/linux-cve/MAINTAINERS:7914)
- **3.5 Record:** The local parser already supports inherited attribute
  numbers and the `pad` type. The candidate applied and passed the
  decoder test on its own.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search returned v1 only. The saved thread contains Vecera’s review,
  with no objection, requested change, or stable nomination for this
  patch. [Original patch](https://patch.msgid.link/20260924231211.568213
  -3-kuba@kernel.org) · [Review reply](https://lore.kernel.org/netdev/d7
  c2c701-cfca-4d97-bee7-757b6f31f0d8@redhat.com/)
- **4.2 Record:** The original recipients included `netdev`, all three
  listed DPLL maintainers, Vecera, and fellow YNL maintainer Donald
  Hunter. Vecera supplied the review.
- **4.3 Record:** The cover letter attributes discovery to a
  specification scan. The patch gives the exact exception. The archive
  search returned the series and its replies, without an independent
  hardware report or affected-user count. [Cover letter](https://patch.m
  sgid.link/20260924231211.568213-1-kuba@kernel.org)
- **4.4 Record:** This was patch 2/3. Patch 1 changes frequency
  validation on the *set* path. Patch 3 corrects text about
  `DPLL_MODE_DETACHED`. Neither is required to decode padded replies. [S
  eries](https://patch.msgid.link/20260924231211.568213-1-
  kuba@kernel.org)
- **4.5 Record:** The cross-list searches returned only `netdev`
  messages. Direct stable-archive searches failed, so separate stable-
  specific discussion remains unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The modified objects are the `pin-parent-device` and
  `frequency-range` attribute sets. The relevant consumer is
  `YnlFamily._decode()`.
- **5.2 Record:** `dpll_nl_pin_get_doit()`, `dpll_nl_pin_get_dumpit()`,
  and `dpll_pin_event_send()` all call `dpll_cmd_pin_get_one()`. Thus
  single-pin reads, dumps, and pin notifications can carry these nests.
  [Reply builder](/home/sasha/linux-cve/drivers/dpll/dpll_netlink.c:713)
  · [Notification sender](/home/sasha/linux-
  cve/drivers/dpll/dpll_netlink.c:910)
- **5.3 Record:** `dpll_msg_add_pin_freq()` and
  `dpll_msg_add_pin_esync()` pass `DPLL_A_PIN_PAD` when writing
  frequency bounds. `dpll_msg_add_pin_dplls()` calls
  `dpll_msg_add_phase_offset()`, which passes the same pad ID. Netlink
  emits the empty attribute when the next 64-bit payload needs
  alignment. [Frequency bounds](/home/sasha/linux-
  cve/drivers/dpll/dpll_netlink.c:505) · [Embedded-sync
  bounds](/home/sasha/linux-cve/drivers/dpll/dpll_netlink.c:550) ·
  [Phase offset](/home/sasha/linux-cve/drivers/dpll/dpll_netlink.c:416)
  · [Alignment condition](/home/sasha/linux-
  cve/include/net/netlink.h:2364)
- **5.4 Record:** A userspace `pin-get` request reaches the reply
  builder through Generic Netlink. On receipt, YNL’s `_ops()` calls
  `_decode()`, which recursively selects the nested attribute set.
  Notification handling uses the same decoder. [Request
  registration](/home/sasha/linux-cve/drivers/dpll/dpll_nl.c:135) ·
  [Python reply handling](/home/sasha/linux-
  cve/tools/net/ynl/pyynl/lib/ynl.py:1365)
- **5.5 Record:** Both regular and embedded-sync frequency ranges use
  `frequency-range`, so one declaration fixes both. The sibling `pin-
  parent-pin` and `reference-sync` nests carry 32-bit ID/state fields
  and do not use the 64-bit padding helper.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The local specification defines top-level pin padding
  but omits it from both affected subsets. [Local
  specification](/home/sasha/linux-
  cve/Documentation/netlink/specs/dpll.yaml:548)
- **6.2 Record:** `git apply --check --index` passed. The exact
  candidate also applied cleanly to a temporary copy of the local file.
  Differences from the candidate’s parent are in the operations section,
  outside both hunks.
- **6.3 Record:** The path-limited history search found no equivalent
  padding correction. Running the local decoder against the original
  specification confirmed the bug is present.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in impact scope. The change affects
  consumers of DPLL pin information through the DPLL Generic Netlink
  specification.
- **7.2 Record:** The last 20 commits under `drivers/dpll` show active
  maintenance, including frequency, embedded-sync, and reference-pin
  fixes. Blame independently establishes that this particular mismatch
  is longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is DPLL users whose kernel
  emits alignment pads and whose Python YNL client rejects unknown
  attributes. Strict handling is the local default when an explicit
  specification path is supplied.
- **8.2 Record:** The trigger requires an applicable pin attribute and a
  message layout that needs padding on a kernel built without
  `CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS`. It is deterministic for that
  layout. Direct pin gets and dumps require `CAP_NET_ADMIN`. An
  unprivileged listener can receive an affected event through the DPLL
  `monitor` group, which has no capability flag. [Operation and group
  flags](/home/sasha/linux-cve/drivers/dpll/dpll_nl.c:135) · [Generic
  Netlink permission check](/home/sasha/linux-
  cve/net/netlink/genetlink.c:1182) · [Multicast
  permissions](/home/sasha/linux-cve/net/netlink/genetlink.c:1844)
- **8.3 Record:** **MEDIUM** severity. The client loses a valid reply or
  notification during decoding. The demonstrated failure is a userspace
  exception.
- **8.4 Record:** The benefit is narrow but concrete, and regression
  risk is very low. All three tested padded cases recovered their
  expected values. All three unpadded controls also passed.

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes a demonstrated local
failure, independent DPLL review, a clean standalone application, and
unchanged generated kernel and UAPI files. The limiting factors are the
alignment-dependent trigger and the limited user population. Live-
hardware incidence and separate stable-list discussion remain
unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local before/after decoder test
covered both subsets and unpadded controls. |
| Fixes a real user-visible bug | PASS | A valid padded message caused
the reported exception. |
| Important issue | PASS | Affected clients lose an entire management
reply or notification. |
| Small and contained | PASS | Four additions in one specification file.
|
| No new feature or API | PASS | The kernel already emits attribute 4,
and the regenerated UAPI header matched byte for byte. |
| Applies to this tree | PASS | Index applicability check and standalone
application both succeeded. |

**9.3 Record:** This qualifies as a correction to a machine-readable
interface specification. It also has a directly tested runtime benefit
for its userspace consumer.

**9.4 Record:** Backport the candidate by itself to the checked-out
tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact commit with a path-limited subject search. Read
its body and all trailers with `git show`. |
| 2 | Inspected both diff hunks, the parent pin enum, subset
construction, and decoder. Regenerated and compared the kernel, UAPI,
and userspace C outputs. |
| 3 | Blamed both YAML subsets and both kernel emission sites. Inspected
the introducing commits, checked release and `HEAD` ancestry, and
searched path-limited file and author history. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read the
eight-message thread and searched by subject and exception. Direct web
access failed, and stable-specific searches returned HTTP 403 or 404.
The working cross-list search returned only the `netdev` thread. |
| 5 | Semcode was unavailable. Traced the kernel callers, emitters,
alignment helpers, notification path, and Python decoder in local
source. Checked sibling nests and their field widths. |
| 6 | Verified the tag, Makefile version, source, and index. Compared
the candidate parent with local `HEAD`, ran the applicability check, and
applied the exact diff only to a temporary copy. |
| 7 | Checked DPLL, networking, and YNL ownership in `MAINTAINERS`, and
read the last 20 DPLL subsystem commits. |
| 8 | Checked configuration and permission gates. Validated both
specifications against the local schema and ran 12 offline decode cases:
three message shapes, padded and unpadded, before and after. Only the
three original padded cases failed. Live hardware and field frequency
were not tested. |
| 9 | Read the checkout’s stable rules and confirmed the candidate is in
mainline ancestry. The decision rests on the local decoder test, patch
scope, and clean applicability. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |

**YES**

 Documentation/netlink/specs/dpll.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/netlink/specs/dpll.yaml b/Documentation/netlink/specs/dpll.yaml
index 16cf8a7561cf7..7a8ae714c0448 100644
--- a/Documentation/netlink/specs/dpll.yaml
+++ b/Documentation/netlink/specs/dpll.yaml
@@ -549,6 +549,8 @@ attribute-sets:
     attributes:
       -
         name: parent-id
+      -
+        name: pad
       -
         name: direction
       -
@@ -575,6 +577,8 @@ attribute-sets:
     name: frequency-range
     subset-of: pin
     attributes:
+      -
+        name: pad
       -
         name: frequency-min
       -
-- 
2.53.0

