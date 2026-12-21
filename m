Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874480;
	b=ebJYC7jXlqCDk2FjTLuSu37lNr1oxfpqyNYACcS1kEOyuaFOqvHIqTrHg/gpy1DcFeuK
	 jF2Ms95CU6l20/j4bfjynMD7UfgcCjkRWnJINSlP3T1VzkcGsMQTnbV/skTDdCnqXPi00
	 CHJRB0SA6SVkuDH29+FDdUS+7jGDDeXopioh0WF31lEq/ADXrqbyzGp791N2Z/xrQieYQ
	 uUa07yZqYDXm93CsXv10VScta/eEOcSnPp5Wds5v/k9UAzpwci3+zGVjFgz85obYmTNzN
	 ZEGAcipK1HQzGqeJIL7ZLgoxf9eZ45KVIy7jfLXGE9sGSmtonZ/RYsgeL/0kSmpKkvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lNrTxMiyuK60cks82OBZchtPp+nIUkydjCb19RSFv2k=;
	b=uSu9NqvBdIa/lwo1MKOv9GM09vAzrI6W7EEFZHoJyfgoglnDEL1GzW5UpS2ICOdURi0F
	 lfsukHTydK84lh1A1bGqSuQz666eXtxUJ+ljWVSwvxUNQNa9wj9/cWhSqiS/MZib4dLZT
	 6KqwaFI33E5G1cUcI6F025TegGY+Jzcxrf/v7P8EuOyCI2Pllg35NWArzfatYNrXqXTaY
	 jYyFEwGMUFlNbK9posNbtJASysKQq4v5pfQLkRGvRr7e2hfU/TA+Az/uwYpRrNRjbDPGw
	 AqojtHsyd6JoEsC9bOATO61CLAaMMTITDze/QLc+evy+6W0CgCreI4KvOcMhyaBqaiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkLcKJ14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C14560A92C9;
	Mon, 21 Dec 2026 17:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkLcKJ14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A34C1F000D9;
	Mon, 21 Dec 2026 17:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874480;
	bh=lNrTxMiyuK60cks82OBZchtPp+nIUkydjCb19RSFv2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GkLcKJ14rlvH92nf3kPAdDMaFabj4wC8GSZJZNEwKFtFAsq1tmUV9BWo8AQvM+fiK
	 5C+QVj8Ij4vViGoCVY//l+DusvLHCtgKYHCQnA6X6fdEiUZMYtlMDxJUhzqpUuG+W/
	 a109+0F2oHhjnvccwweY3Ec5GWRca54glfJRVaTLdprNmfHLavxbt5qKOhgYoSOEgW
	 eS7BaAQlxdefn/kbbrKFXDNt4rmaY9uJdLiCgx8WEfQVnH7MIONUiUwIZalT7/0WHX
	 713MYxzl86yk49FfeNiphCpjU20JjGuOQ/IIlq/JA4fDmuMwdET5lfrQF9s2QYew6G
	 audiG7PTgrNNA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] netlink: specs: tcp_metrics: drop the RTT shift instructions
Date: Mon, 21 Dec 2026 12:00:05 -0500
Message-ID: <20261221171316.1184659-690-sashal@kernel.org>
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

[ Upstream commit 1a523f29fe4f663594926005714a3c10b9c04539 ]

All four RTT attributes tell the reader to left-shift, which inflates the
value by 16 to 64 times, and the two usec ones say the result is in msecs.
The attributes carry srtt_us and mdev_us, which hold 3 and 2 fractional
bits. The shift to get the integer part would be a right shift.

Drop the instructions instead of turning them around. The number of
fractional bits is the part worth documenting, whether to shift, divide or
convert to a double is up to the caller.

While at it fix the acronym on the two variance attributes.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260912234337.308298-2-kuba@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `1a523f29fe4f` to the checked-out **Linux v7.3.6** tree. Its
TCP metrics specification gives readers a calculation that can overstate
RTT by a factor of 64. The patch corrects all four affected
descriptions, applies independently, and passes the local schema and
documentation-rendering checks.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `netlink: specs: tcp_metrics`. The
  action is “drop.” The author removes incorrect decoding instructions
  from four RTT attributes.
- **1.2 Record:** The complete trailers are `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>`, `Reviewed-by: Hangbin Liu
  <liuhangbin@kylinos.cn>`, `Link:
  https://patch.msgid.link/20260912234337.308298-2-kuba@kernel.org`, and
  `Signed-off-by: Paolo Abeni <pabeni@redhat.com>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailers. [Original submission](https://patch.msgid.link/2026091223433
  7.308298-2-kuba@kernel.org)
- **1.3 Record:** The author identifies two errors. All four
  descriptions tell readers to left-shift a fixed-point value. The two
  microsecond descriptions also label the result as milliseconds. The
  proposed correction specifies each unit and fractional-bit count,
  leaving readers free to preserve fractional precision. The message
  gives no affected version, crash trace, or application incident.
- **1.4 Record:** This is an explicit documentation bug with a
  measurable consequence. The acronym correction is secondary to the
  decoding error.

### Phase 2 — Diff and arithmetic

- **2.1 Record:** The diff changes one file,
  `Documentation/netlink/specs/tcp_metrics.yaml`, with **4 additions and
  8 deletions** across two standard-context hunks. All edits are inside
  `doc` strings. No function changes.
- **2.2 Record:** The first hunk removes the left shifts from `rtt` and
  `rttvar` and corrects the variance acronym. The second removes the
  left shifts and incorrect millisecond-result wording from `rtt-us` and
  `rttvar-us`. It also identifies `rttvar-us` as variance. The affected
  path is documentation consumed by readers of normal metric replies.
  [Local specification](/home/sasha/linux-
  cve/Documentation/netlink/specs/tcp_metrics.yaml:93)
- **2.3 Record:** A raw value of `80` demonstrates each error. The “old
  instruction” column shows the numerical result before the additional
  unit-label error on the microsecond attributes.

  | Attribute | Correct decoding | Old instruction | Overstatement |
  |---|---:|---:|---:|
  | `rtt` | 80 / 8 = 10 ms | 80 << 3 = 640 | 64× |
  | `rttvar` | 80 / 4 = 20 ms | 80 << 2 = 320 | 16× |
  | `rtt-us` | 80 / 8 = 10 µs | 80 << 3 = 640 | 64× |
  | `rttvar-us` | 80 / 4 = 20 µs | 80 << 3 = 640 | 32× |

- **2.4 Record:** The new descriptions agree with the local TCP field
  definitions and Netlink encoder. Both the original and patched local
  YAML passed schema validation. The documentation generator rendered
  all four corrections, and a parsed comparison found every other field
  identical. Runtime regression risk is negligible. [TCP field
  definitions](/home/sasha/linux-cve/include/linux/tcp.h:277) · [Netlink
  encoder](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:693)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes all four original instructions to
  Jakub Kicinski’s `85674625e0bc`, which introduced the YAML spec on
  June 27, 2024. Ancestry checks place it in `v6.11-rc1` and `v6.11`,
  outside `v6.10`, and in local `HEAD`. The documentation error first
  shipped in v6.11.
- **3.2 Record:** There is no `Fixes` target. Inspection of the
  introducing commit identified by blame confirms that it added these
  descriptions when exposing `tcp_metrics` through YNL.
- **3.3 Record:** Local file history contains the original spec and two
  subsequent formatting changes, `ce6bd277e1f7` and `880d43ca9aa4`. The
  candidate is patch 2/2. Its companion, `4358a3e8e7cc`, changes IPv6
  address and Fast Open cookie length checks in different attributes.
- **3.4 Record:** Kicinski authored the original spec, the companion
  patch, and this correction. The local `MAINTAINERS` file lists him as
  a YAML Netlink maintainer. [YAML Netlink
  maintainers](/home/sasha/linux-cve/MAINTAINERS:30079)
- **3.5 Record:** The companion commit is outside local `HEAD` ancestry.
  The candidate nevertheless applies cleanly on its own, and the
  resulting local spec validates and renders. There is no backport
  prerequisite.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the commit by exact patch ID. Its
  revision search found one v1 series, submitted September 12, 2026.
  Hangbin Liu replied with `Reviewed-by`. The retrieved thread contained
  no objection, revision request, or stable nomination. [Submission](htt
  ps://patch.msgid.link/20260912234337.308298-2-kuba@kernel.org) ·
  [Review
  reply](https://lore.kernel.org/netdev/aqeY_G3XtQ3zSE0k@fedora/)
- **4.2 Record:** `b4 dig -w` identified David Miller, the netdev list,
  Eric Dumazet, Paolo Abeni, Andrew Lunn, Simon Horman, Donald Hunter,
  and Jakub Kicinski. Both listed YNL maintainers were included. Liu
  supplied the review, and Abeni signed off. [Original recipients](https
  ://patch.msgid.link/20260912234337.308298-2-kuba@kernel.org)
- **4.3 Record:** The commit link leads to the patch submission. The
  retrieved thread documents the arithmetic error but identifies no
  affected application, user count, or separate bug report.
- **4.4 Record:** The two-patch series pairs the RTT documentation
  correction with the independent attribute-length correction. The
  companion diff and the standalone application test establish their
  independence. [Companion submission](https://patch.msgid.link/20260912
  234337.308298-1-kuba@kernel.org)
- **4.5 Record:** Stable-specific discussion outside the retrieved
  thread is **unverified**. Direct lore searches returned HTTP 403, and
  stable-scoped archive queries returned HTTP 404. The successful
  aggregate archive search returned the netdev thread. This limitation
  does not affect the technical decision.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No functions are modified. The relevant unchanged
  functions are `tcp_update_metrics()`, which updates the cache, and
  `tcp_metrics_fill_info()`, which encodes it. [Cache
  update](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:381) · [Reply
  encoder](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:654)
- **5.2 Record:** `tcp_metrics_nl_cmd_get()` calls the encoder for an
  individual lookup. `tcp_metrics_nl_dump()` reaches it through
  `tcp_metrics_dump_info()` for a dump. [Individual
  lookup](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:889) · [Dump
  path](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:766)
- **5.3 Record:** The encoder reads each nonzero cached value with
  `tcp_metric_get()`. For RTT and variance it emits the raw microsecond
  value with `nla_put_u32()`, then emits the legacy millisecond
  attribute using `max(val / 1000, 1U)`. This preserves the respective
  fixed-point scales, subject to rounding and the minimum on the legacy
  attributes. [Encoding loop](/home/sasha/linux-
  cve/net/ipv4/tcp_metrics.c:693)
- **5.4 Record:** Userspace can reach both paths through
  `TCP_METRICS_CMD_GET`. The operation registers both `.doit` and
  `.dumpit` without an administrative permission flag. The affected
  decision happens when a consumer interprets the reply. [Operation
  registration](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:982) ·
  [Generic Netlink permission checks](/home/sasha/linux-
  cve/net/netlink/genetlink.c:1182)
- **5.5 Record:** Searching the local Netlink specs for left-shift
  instructions found these four instances. The local TCP estimator
  provides an independent cross-check: it uses `srtt >> 3` and `mdev_us
  >> 2` when deriving unscaled quantities. [TCP
  estimator](/home/sasha/linux-cve/net/ipv4/tcp_input.c:1093)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, the Makefile
  reports `7.3.6`, and `HEAD` is `1a0388846138`. All four erroneous
  instructions are present in this checkout. [Local
  Makefile](/home/sasha/linux-cve/Makefile:2) · [Local
  spec](/home/sasha/linux-
  cve/Documentation/netlink/specs/tcp_metrics.yaml:93)
- **6.2 Record:** The upstream diff passed `git apply --check` against
  the worktree and index. It also applied with zero fuzz to a disposable
  copy of the file taken directly from `HEAD`. No adjustment is needed.
- **6.3 Record:** File history, a path-limited subject search, and
  inspection of the current text found no equivalent correction. The
  local spec still instructs readers to left-shift all four values.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** under the requested classification. This
  is userspace-facing documentation for the TCP metrics Generic Netlink
  family. Its impact is specific to consumers of that interface. [Family
  registration](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:998)
- **7.2 Record:** The latest 20 commits under
  `Documentation/netlink/specs` show active maintenance, including
  Devlink and conntrack corrections. The individual `tcp_metrics.yaml`
  file has only three commits in local history, and blame shows the
  decoding text survived both intervening edits.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is developers and users of
  consumers that interpret TCP metric replies using this spec. The local
  build includes `tcp_metrics.o` in the IPv4 networking code selected by
  `CONFIG_INET`. [Network build selection](/home/sasha/linux-
  cve/net/Makefile:17) · [IPv4 objects](/home/sasha/linux-
  cve/net/ipv4/Makefile:11)
- **8.2 Record:** The trigger is deterministic: a consumer reads a
  nonzero RTT attribute and follows its documented shift. An
  unprivileged GET or dump can supply the value. How often applications
  follow the erroneous instruction is unverified.
- **8.3 Record:** **MEDIUM** for metric interpretation. The demonstrated
  error is large enough to give a materially wrong latency or variance
  reading. The diff and thread establish no kernel crash, corruption, or
  security failure.
- **8.4 Record:** The benefit is correcting a demonstrably wrong
  calculation for interface consumers. The cost is a clean, four-
  description edit with negligible runtime risk and verified
  documentation output. That trade-off favors backporting.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence in favor includes the incorrect instructions
  in local `HEAD`, agreement between the corrected text and the encoder,
  independent review, clean application, and successful rendering. The
  limitation is the absence of a verified downstream incident. Wider
  stable-list discussion remains unresolved.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local stable rules require user benefit and exclude trivial spelling-
  only changes. The decoding error provides that benefit. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10)

  | Criterion | Result | Basis |
  |---|---|---|
  | Obviously correct and tested | PASS | Field scales and encoder
  checked. Local schema validation and rendering passed. |
  | Fixes a real user-facing bug | PASS | The published instruction
  gives demonstrably wrong numerical results. |
  | Important runtime issue | FAIL | No crash, security failure,
  corruption, or deadlock is established. |
  | Small and contained | PASS | One spec, four descriptions, +4/−8
  lines. |
  | No new feature or API | PASS | All parsed fields outside the four
  descriptions compare equal. |
  | Applies to this tree | PASS | Worktree, index, and standalone zero-
  fuzz checks passed. |

- **9.3 Record:** The **incorrect-documentation exception** applies. The
  fixed-point decoding error independently qualifies the change under
  the requested rubric.
- **9.4 Record:** Backport the standalone commit to v7.3.6. The
  companion length-check change is unnecessary for this correction.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the Git commit object and matched its subject, body, author,
committer, and trailers to the submission. |
| 2 | Inspected the full diff and `--numstat`. Applied it to a copy of
the local spec, validated both YAML documents against the local
`genetlink-legacy` schema, rendered the patched document with
`ynl_gen_rst.py`, compared parsed fields, and checked all four numerical
examples. |
| 3 | Ran line-range blame, inspected the introducing and companion
commits, checked release and `HEAD` ancestry, and searched file and
author history with path limits. Cross-checked the author’s role in
`MAINTAINERS`. |
| 4 | Ran `b4 dig` with the commit hash and its `-a`, `-w`, and `-m`
modes. Read the matched thread and Liu’s review reply. Aggregate archive
searches recovered the series. Dedicated stable searches failed as
recorded in 4.5. |
| 5 | Semcode was unavailable. Searched and read the local TCP fields,
estimator, cache update, reply encoder, both caller chains, operation
registration, and Generic Netlink permission checks. Searched sibling
specs for the same instruction. |
| 6 | Checked `git describe HEAD`, `HEAD`, Makefile version, current
file content, file history, worktree/index equality, and patch
applicability. Confirmed the reviewed file still matches `HEAD` after
testing. |
| 7 | Read the networking and YNL maintainer entries and compared the
latest 20 spec-directory commits with the complete local history of this
file. |
| 8 | Checked build selection, GET flags, encoder behavior, and
arithmetic. Downstream application incidence and affected-user counts
remain **unverified**. |
| 9 | Read the checkout’s stable rules and applied the requested
documentation exception. Temporary inode exhaustion interrupted initial
shell, mailbox, and test attempts. The local checks and mailbox
retrieval succeeded on retry. |

**YES**

 Documentation/netlink/specs/tcp_metrics.yaml | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/Documentation/netlink/specs/tcp_metrics.yaml b/Documentation/netlink/specs/tcp_metrics.yaml
index 13144aeed31a5..d42e8571efe00 100644
--- a/Documentation/netlink/specs/tcp_metrics.yaml
+++ b/Documentation/netlink/specs/tcp_metrics.yaml
@@ -93,14 +93,12 @@ attribute-sets:
         name: rtt
         type: u32
         doc: |
-          Round Trip Time (RTT), in msecs with 3 bits fractional
-          (left-shift by 3 to get the msec value).
+          Round Trip Time (RTT), in msecs with 3 bits fractional.
       -
         name: rttvar
         type: u32
         doc: |
-          Round Trip Time VARiance (RTT), in msecs with 2 bits fractional
-          (left-shift by 2 to get the msec value).
+          Round Trip Time VARiance (RTTVAR), in msecs with 2 bits fractional.
       -
         name: ssthresh
         type: u32
@@ -117,14 +115,12 @@ attribute-sets:
         name: rtt-us
         type: u32
         doc: |
-          Round Trip Time (RTT), in usecs, with 3 bits fractional
-          (left-shift by 3 to get the msec value).
+          Round Trip Time (RTT), in usecs, with 3 bits fractional.
       -
         name: rttvar-us
         type: u32
         doc: |
-          Round Trip Time (RTT), in usecs, with 2 bits fractional
-          (left-shift by 3 to get the msec value).
+          Round Trip Time VARiance (RTTVAR), in usecs, with 2 bits fractional.
 
 operations:
   list:
-- 
2.53.0

