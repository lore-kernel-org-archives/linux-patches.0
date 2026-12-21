Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874664;
	b=QcXzZJBpP3qxMYaDD6IovUSPIxgQ9URvszJB7YIxcGnqsiRPYc1oLovftomEwL7GiXjv
	 ubsJz0OcXiqRvBSR3hnZRs2a536ia+fky2/HB+EKGfK0VkfFLMJ+g9Y3mhgqC2xOhhe3t
	 K7YOOeec3kCc/cc92gsvtey8YsDrXAFIbdjpbK+GiuTljzUGrLhf7vhUKcMmC8T5swNa8
	 T7D1dKnlcwlJ/q1WzBwQ6eT06dnXV8i6T3sEJhiX82bAmLo+I6yb7Fm3vMoZ+pkb9OEH2
	 wNY/AQd1wIjc7T8inTIXUb7zap7UMiv8u1m9PEoEyO3wK8p+pj3kS8CS2O0wDFGTCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=f0eJxAZmdKvAF/oglinS5e7xpj08D2ff/VVrm66K0ds=;
	b=n0e9+o08k+8+Wb4Cm6SXo9bc0ecIJqFXePnjw997hErquT8Ji3yeMDrV2fL7+O8taGCa
	 dkiTt7RmsEeFeLp9LbEQUdml3FdP7OFCShnd/k4dp/8ozjov95bQSgc06mtO/nDHK5IyR
	 WCW530FAT83Xzq+IfONISls6ycvCLNLzP5WTxP+TVFhuNaJ7pXEVDZCJdBFZ3Ho6cbbkY
	 PtV6Ut76/DZjImxiv+OYVrx5DSK6dlQ0d/ZCtpLupDBrAebSa2drYqXNMRYXmrTgB85EZ
	 4mMd8WXH0BKyFCbRLW7uM4XZpTRJQwgw7UlJW+nR/g6+y+zCAHrMNeffZPRrIeTuAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I8cLg/Mz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CE661395E1;
	Mon, 21 Dec 2026 17:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8cLg/Mz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8041F000D9;
	Mon, 21 Dec 2026 17:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874663;
	bh=f0eJxAZmdKvAF/oglinS5e7xpj08D2ff/VVrm66K0ds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I8cLg/MzwDxwvxOd5YaRoBqXoY8s87ufSLyDdMAQa8R1qtWdxHiZ84vlx8M83rEFw
	 2R9BmzgOiTo9wdYkKKpAqiitfmyn6XLJkyZRhwvK/+ERPCXZWLKrLrmLSpNxlU2jLX
	 kQAKGcE+RozffMVuEAQcyvNc8E2Xv6qoHVU/BNDeYKWUEB1YdyrTG+UE7ygOfVVT8x
	 1c3RoAURxt8fT8tjBR/r0h4pekfel74j52UXmbto7fsbVtVktOZThYdQNK159eXn/4
	 8qwKPNp6xpeFgFVKbmhDiavhSqrcV/EmK1yqjYGKaLDWMCv5alMZc2M/0mrgrf2F2E
	 tGeZ72TzBLrTw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: conntrack: fix SCTP conntrack state names
Date: Mon, 21 Dec 2026 12:01:48 -0500
Message-ID: <20261221171316.1184659-793-sashal@kernel.org>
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

[ Upstream commit 924c8a610d3acb186248dd7256e8787cf6a0e422 ]

Correct the names of constants:

Value 1 is SCTP_CONNTRACK_CLOSED, not "cloned".
Value 6 is SCTP_CONNTRACK_SHUTDOWN_RECD, not "shutdown-received".
Value 8 is SCTP_CONNTRACK_HEARTBEAT_SENT, there is no "shutdown-heartbeat"
state.

Note that there's also a value of 9 (HEARTBEAT_ACKED) but sctp_nla_policy
caps the attribute at HEARTBEAT_SENT and HEARTBEAT_ACKED is marked no
longer used in the header.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260910003852.2184031-4-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `924c8a610d3a` to the checked-out **v7.3.6** tree. Its YNL
decoder displays a closed SCTP connection as `cloned` and a heartbeat as
`shutdown-heartbeat-sent`. I tested identical Netlink attributes against
the original and patched specifications. The patch corrected exactly
three labels, preserved all nine supported numeric values, and applied
cleanly on its own.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show -s` identified the subsystem as `netlink:
  specs: conntrack` and the action as `fix`. The stated intent is to
  correct SCTP conntrack state names.
- **1.2 Record:** The complete trailers are `Reviewed-by: Hangbin Liu
  <liuhangbin@kylinos.cn>`, `Signed-off-by: Jakub Kicinski
  <kuba@kernel.org>`, and the `Link:` to the [original submission](https
  ://patch.msgid.link/20260910003852.2184031-4-kuba@kernel.org). There
  is no `Fixes:`, `Reported-by:`, `Tested-by:`, `Acked-by:`, or `Cc:`
  trailer.
- **1.3 Record:** The author identifies incorrect names at values 1, 6,
  and 8. The explanation for excluding value 9 matches the checkout. The
  UAPI marks `HEARTBEAT_ACKED` as no longer used, and `sctp_nla_policy`
  caps the attribute at `HEARTBEAT_SENT`, value 8. The message gives no
  affected version, crash trace, or field report. [SCTP UAPI
  enum](/home/sasha/linux-
  cve/include/uapi/linux/netfilter/nf_conntrack_sctp.h:8) · [Netlink
  policy](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_proto_sctp.c:592)
- **1.4 Record:** This is an explicit correctness fix. Its less obvious
  effect is on software that reads the specification. The wrong names
  appear in decoded replies as well as generated documentation, both
  verified below.

### Phase 2 — Diff

- **2.1 Record:** `git show --numstat` and the full diff show one file,
  one hunk, three additions, and three deletions. The hunk changes `nf-
  ct-sctp-state` in `Documentation/netlink/specs/conntrack.yaml`. It
  modifies no function. [Local enum](/home/sasha/linux-
  cve/Documentation/netlink/specs/conntrack.yaml:71)
- **2.2 Record:** The single hunk makes these substitutions on the
  normal state-decoding path.

  | Value | v7.3.6 label | Patched label | Local UAPI constant |
  |---:|---|---|---|
  | 1 | `cloned` | `closed` | `SCTP_CONNTRACK_CLOSED` |
  | 6 | `shutdown-received` | `shutdown-recd` |
  `SCTP_CONNTRACK_SHUTDOWN_RECD` |
  | 8 | `shutdown-heartbeat-sent` | `heartbeat-sent` |
  `SCTP_CONNTRACK_HEARTBEAT_SENT` |

- **2.3 Record:** The bug is a value-to-name mapping error. YNL assigns
  these enum values by position and looks up each received value by
  number. The patch changes the names at the existing positions. [Enum
  construction](/home/sasha/linux-
  cve/tools/net/ynl/pyynl/lib/nlspec.py:109) ·
  [Decoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:918)
- **2.4 Record:** All three replacements match the local UAPI and the
  kernel’s own state-name table. The compatibility risk is confined to
  symbolic consumers. I verified that YNL’s symbolic lookup rejects all
  three old spellings with the patched spec. A script matching one of
  those output strings would need adjustment. [Kernel state
  names](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_proto_sctp.c:30)

### Phase 3 — Git history

- **3.1 Record:** `git blame -L 70,83` attributes all three names to
  Florian Westphal’s `23fc9311a526`, which added the conntrack dump and
  stats specification. `git merge-base --is-ancestor` found it absent
  from `v6.14` and present in `v6.15-rc1`, `v6.15`, and local `HEAD`.
  Its first mainline release was v6.15.
- **3.2 Record:** There is no `Fixes:` target. I inspected the
  introducing commit identified by blame and verified its ancestry
  directly.
- **3.3 Record:** Path-limited history showed later local corrections to
  conntrack filter types and dump masks. The upstream candidate follows
  `68fd293d99e4` and `19be13c9c1e9`, which change timestamp attributes
  and GET reply lists, respectively. Their diffs touch separate
  sections.
- **3.4 Record:** The author-filtered Netlink history shows Jakub
  Kicinski authored both neighboring corrections. The local
  `MAINTAINERS` file lists him as a maintainer of YAML Netlink and
  general networking. [YNL maintainers](/home/sasha/linux-
  cve/MAINTAINERS:30079)
- **3.5 Record:** Neither preceding series commit is an ancestor of
  `HEAD`. The candidate applied and passed the decoder test without
  either one. No prerequisite backport is needed.

### Phase 4 — Submission and review

- **4.1 Record:** `b4 dig -c 924c8a610d3a` matched patch 3/7 by exact
  patch ID. `b4 dig -a` found one revision, v1. Direct web access
  failed, and the first `b4` lookup encountered transient HTTP 503
  responses. A subsequent `b4 dig -m` retrieved the 11-message thread.
  Hangbin Liu reviewed the series against the conntrack code. The
  retrieved discussion contained no objection or stable nomination. [Sub
  mission](https://patch.msgid.link/20260910003852.2184031-4-
  kuba@kernel.org) ·
  [Review](https://lore.kernel.org/netdev/aqJQ2rz2HDF5FTM3@fedora/)
- **4.2 Record:** `b4 dig -w` confirmed that the recipients included
  `netdev`, `netfilter-devel`, YNL maintainer Donald Hunter, and
  Netfilter maintainers Florian Westphal and Pablo Neira Ayuso. Hangbin
  Liu supplied the recorded review.
- **4.3 Record:** The commit’s link leads to the patch submission. The
  cover letter describes issues found during review. I found no separate
  user report establishing an incident or affected-user count. [Series
  cover letter](https://lore.kernel.org/netdev/20260910003852.2184031-1-
  kuba@kernel.org/)
- **4.4 Record:** The other six patches cover timestamps, GET reply
  lists, NAT attribute IDs, helper information, per-CPU stats, and
  obsolete attributes. The series listing and standalone application
  test establish that the SCTP correction can be taken independently.
- **4.5 Record:** Direct stable-archive web access returned HTTP 403.
  Archive queries through `liblore` found the netdev thread and returned
  no matches for the stable-list subject and old-label searches. I found
  no stable-specific rationale in either direction.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. Semcode was
  unavailable, so I traced the enum reference and its consumers using
  local source searches.
- **5.2 Record:** The `sctp-state` attribute references `nf-ct-sctp-
  state` and has type `u8`. The Python YNL CLI passes dump replies
  through `YnlFamily`, whose `_decode()` follows the nested attributes
  and calls `_decode_enum()`. [Attribute definition](/home/sasha/linux-
  cve/Documentation/netlink/specs/conntrack.yaml:255) · [CLI dump
  path](/home/sasha/linux-cve/tools/net/ynl/pyynl/cli.py:313)
- **5.3 Record:** `_decode_enum()` obtains the label through
  `entries_by_val[raw].name`. On the kernel side, `sctp_to_nlattr()`
  writes `ct->proto.sctp.state` with `nla_put_u8()`. This explains how
  the kernel can emit the correct byte while the tool displays the wrong
  state. [YNL lookup](/home/sasha/linux-
  cve/tools/net/ynl/pyynl/lib/ynl.py:918) · [Kernel
  serialization](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_proto_sctp.c:559)
- **5.4 Record:** I traced a userspace GET dump through
  `ctnetlink_get_conntrack()`, `ctnetlink_dump_table()`,
  `ctnetlink_fill_info()`, and `ctnetlink_dump_info()` to
  `ctnetlink_dump_protoinfo()` and the SCTP serializer. The CLI prints
  the decoded reply. [GET handler](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_netlink.c:3773) · [Protocol
  dispatch](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_netlink.c:197)
- **5.5 Record:** A scoped `git grep` over Netlink documentation, YNL,
  Netfilter, and its UAPI headers found the three old enum entries only
  in `conntrack.yaml`. The sibling TCP state attribute uses the same
  enum-reference mechanism.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`. The Makefile
  independently reported `7.3.6`. The checked-out specification matches
  `HEAD` and contains all three incorrect entries at lines 75, 80, and
  82. [Local specification](/home/sasha/linux-
  cve/Documentation/netlink/specs/conntrack.yaml:75)
- **6.2 Record:** `git apply --check --verbose` accepted the upstream
  diff. I separately applied it with zero fuzz to a temporary copy of
  the `HEAD` file. Both original and patched specifications passed
  validation against the checkout’s `netlink-raw.yaml` schema.
- **6.3 Record:** Path-limited history searches for the SCTP names found
  the original definition and no intervening correction. Decoding with
  the unmodified local file independently confirmed that the defect is
  still present.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, scoped to the Netfilter conntrack
  Netlink specification and its consumers. The affected file falls under
  the local YNL maintainers. Live SCTP conntrack reporting uses the
  objects selected by `CONFIG_NF_CT_PROTO_SCTP` and
  `CONFIG_NF_CT_NETLINK`. [Netfilter build rules](/home/sasha/linux-
  cve/net/netfilter/Makefile:16)
- **7.2 Record:** The latest 20 non-merge commits under
  `Documentation/netlink/specs` show active maintenance, including
  conntrack filter and mask fixes. Blame shows that the three SCTP
  labels survived those edits.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers of the conntrack
  specification and users of tools that consume it. Running the
  checkout’s RST generator before and after produced exactly the three
  documented label changes.
- **8.2 Record:** The display error occurs every time a spec-based
  decoder encounters 1, 6, or 8 in an SCTP state attribute. A live
  conntrack dump requires `CAP_NET_ADMIN` in the relevant network
  namespace. Reading the documentation or decoding saved attributes
  needs no live dump. Field frequency is unverified. [Netfilter
  permission check](/home/sasha/linux-cve/net/netfilter/nfnetlink.c:650)
- **8.3 Record:** **LOW severity.** I compiled the enum and attribute
  constants from local UAPI headers, constructed nested Netlink
  attributes, and ran the checkout’s YNL decoder against identical bytes
  before and after the patch. All nine supported values round-tripped
  under both specifications. Only 1, 6, and 8 changed their displayed
  names, and all nine patched names matched the UAPI. This was an
  offline decoder test.
- **8.4 Record:** **Modest benefit, low risk, favorable trade-off.** The
  fix removes a demonstrably misleading diagnostic, particularly the
  implication that a heartbeat signifies shutdown. The wire values and
  kernel state machine are unaffected. Dependence on old output strings
  is the specific compatibility concern. No deployed dependency on them
  was verified.

### Phase 9 — Stable decision

- **9.1 Record:** In favor are the reproduced decoder error, incorrect
  generated documentation, independent review, three-line scope, and
  clean standalone application. Against are the low severity and the
  change to three observable strings. The number of affected deployments
  and any scripts relying on the old labels remain unverified.
- **9.2 Record:** I checked the requested criteria against the patch,
  the local tests, and the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8).

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | All nine patched labels
  matched the compiled UAPI constants in the decoder test. |
  | Fixes a real user-visible bug | PASS | The local decoder and
  generated documentation both produced the incorrect names. |
  | Serious failure such as crash, corruption, or deadlock | FAIL | The
  verified consequence is incorrect state reporting, rated LOW. |
  | Small and contained | PASS | One YAML hunk, three lines replaced. |
  | No new feature or API | PASS | The existing attribute, numeric
  values, and supported state set are preserved. |
  | Applies to this tree | PASS | Clean apply to v7.3.6 without
  prerequisites or adjustments. |

- **9.3 Record:** The requested exception is a **documentation
  correction**. The local stable rules exclude trivial spelling changes
  *without user benefit*. The before-and-after decoder test establishes
  that benefit here.
- **9.4 Record:** Backport the candidate independently to v7.3.6. It
  corrects what users see for existing kernel states with a tested,
  narrowly scoped change.

**YES**

 Documentation/netlink/specs/conntrack.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/netlink/specs/conntrack.yaml b/Documentation/netlink/specs/conntrack.yaml
index 1357a34b88831..81da2c02a43fb 100644
--- a/Documentation/netlink/specs/conntrack.yaml
+++ b/Documentation/netlink/specs/conntrack.yaml
@@ -72,14 +72,14 @@ definitions:
     type: enum
     entries:
       - none
-      - cloned
+      - closed
       - cookie-wait
       - cookie-echoed
       - established
       - shutdown-sent
-      - shutdown-received
+      - shutdown-recd
       - shutdown-ack-sent
-      - shutdown-heartbeat-sent
+      - heartbeat-sent
   -
     name: nf-ct-status
     type: flags
-- 
2.53.0

