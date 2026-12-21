Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875416;
	b=dE8VXY9xGqpd5R/KQGOjWINf1UtNgz9PKFyj9/4f2iu0+fAc5rDdfUTAUZtQmi2WNdsW
	 oj9NaJ+q6FKJINqOtczMQ5ivvGTV5+vvUC4JqeIzmv5SSKcUk/cD/ig3yfv6EA7zODJGj
	 6ingbGYKRBlLAdZesML16XbZI3+1QgdHo2LJYAHIQzRHUUNkfj795wu2FIvEB8mBZPF36
	 H2qkbImYrggrqxczR+Xj451w234qKyYqlay/pRbvvq1tsGVgHWcLdR/40aGlmAR+MD/Wb
	 JjTXWPurcf7ZgcQbIf7A/lqKXpJq3mTIkh1mqTbKmo7nOsAl9oE7u8JKN5h5OmWFaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=p8X8lgWgYG+TSeXjfeIN2fDLMwTMK8b3DT499NLYzJk=;
	b=Z7OGPRjdffGe/wQvODaMBVSh3cOLdPpYDHPb3hIHNaRVfa6JP9Wxb22/B4oKuVpul7RJ
	 W3YQJ8A2WSrJxVBzaLYmIaF+j9o8m8ETwoPUkx+73ZlK7kIo3M+W1hGcnBGeuJFTwFCzb
	 Heys6pOV8oRC7Di9DPBmFngoDga02qOKjBAp52DobQexu5UTXef9sfcus6mqPm0itTvaD
	 6Z06ChAEhMf9MYYml8AHyn93POKD1uONzrG8h09XHKEk6qRFHLw32JcU8kowuWxGJd8Ka
	 mTF6+eyJizX1cBjS/bkXmmmIL/71K8aYfwGiJICOiiTuDXK3S8o6gXRnF4QszAhEglw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAv88paO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC81608ECA0;
	Mon, 21 Dec 2026 17:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAv88paO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40731F000D9;
	Mon, 21 Dec 2026 17:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875415;
	bh=p8X8lgWgYG+TSeXjfeIN2fDLMwTMK8b3DT499NLYzJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eAv88paOrvdTQtFbt+d11NqIhmY4+Jng9K1fhNVmqeEYZpSoLc64Hg1LU5zyIeLjY
	 ZIJ/mTLhlG5DR2DVo4fwoxH6rohvhAMMSUw44EJ7G/WfUBSajDXzDGNRcK3wLLJk9M
	 LmVxtOKujW5vqucLr+mk6uEaJ/T39Q5RLtVd58BbudIBIYVZf2RTzsARiSFtHPhgui
	 3LAG9imJIc6wGuwr3yMsfJn4LFQV/gNW7GBjCl25dilyg/mreNxvPHZX9r9tihM8GO
	 M8bJ1hs6ai8/AtJVHDXMxVKifc/42e3bqccBB+Be6r6djB6trBt5muR3jIE0/JxXqs
	 uzoYZmPZuvPgQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: conntrack: describe CTA_HELP_INFO
Date: Mon, 21 Dec 2026 12:08:43 -0500
Message-ID: <20261221171316.1184659-1208-sashal@kernel.org>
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

[ Upstream commit 6c98fd455ed507f82047816e07d5856db987cacd ]

nfnl_cthelper_to_nlattr() seems to output CTA_HELP_INFO but the spec
doesn't have a definition for it, add one.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260910003852.2184031-6-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6c98fd455ed5` to the checked-out v7.3.6 tree.** Its
conntrack code emits `CTA_HELP_INFO`, but its Netlink specification
defines only `CTA_HELP_NAME`. I tested the practical consequence with
this checkout’s YNL decoder. In strict mode, it rejected a valid helper
attribute. With the six-line patch applied to a copy of the local spec,
it decoded the same payload as `help-info` and preserved every byte. The
patch applies cleanly on its own.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `netlink: specs: conntrack`. The verb is
  *describe*. The intent is to document an existing conntrack helper
  attribute.
- **1.2 Record:** The complete trailers are `Reviewed-by: Hangbin Liu
  <liuhangbin@kylinos.cn>`, `Signed-off-by: Jakub Kicinski
  <kuba@kernel.org>`, and `Link:` pointing to the [original submission](
  https://patch.msgid.link/20260910003852.2184031-6-kuba@kernel.org).
- **1.3 Record:** The author identifies a mismatch between
  `nfnl_cthelper_to_nlattr()` and the spec. The message gives no
  affected version, user report, test result, or crash trace.
- **1.4 Record:** The omission is explicit. The less obvious consequence
  is that the spec drives userspace decoding, so an omitted field can
  cause an operation to fail.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, six insertions, zero deletions,
  zero functions modified. The hunk appends one entry to `help-attrs`.
  [Local specification](/home/sasha/linux-
  cve/Documentation/netlink/specs/conntrack.yaml:289)
- **2.2 Record:** Before the change, the set describes only `help-name`,
  attribute 1. Appending `help-info` gives it attribute 2 and type
  `binary`. That matches the UAPI enum and the producer’s use of
  `nla_put()` with an explicit byte length. [UAPI
  enum](/home/sasha/linux-
  cve/include/uapi/linux/netfilter/nfnetlink_conntrack.h:231) ·
  [Producer](/home/sasha/linux-
  cve/net/netfilter/nfnetlink_cthelper.c:119)
- **2.3 Record:** This fixes a schema correctness bug on the normal
  reply path. Strict YNL raises `Space 'help-attrs' has no attribute
  with value '2'`. Permissive YNL returns the bytes under
  `UnknownAttr(2)`. [Decoder](/home/sasha/linux-
  cve/tools/net/ynl/pyynl/lib/ynl.py:1045)
- **2.4 Record:** The field’s position, type, and nonzero-length
  condition match the code. The name-only control decoded identically
  before and after. The one observed compatibility consideration is that
  permissive consumers now see the documented key `help-info` in place
  of `UnknownAttr(2)`.

### Phase 3 — Git history

- **3.1 Record:** Blame traces `help-attrs` to `23fc9311a526`, which
  introduced the conntrack spec with only `help-name`. Ancestry checks
  place its first release in v6.15. The emitter predates the spec:
  `12f7a505331e` already emitted `CTA_HELP_INFO` for nonzero private-
  data length in 2012.
- **3.2 Record:** There is no `Fixes:` trailer to follow. Inspection of
  the original spec and its ancestry independently establishes that
  v7.3.6 inherited the omission.
- **3.3 Record:** Recent local conntrack-spec fixes cover filter type
  (`2a004bfb62bd`) and dump masks (`8b348496cbec`). The candidate was
  submitted in a series, but its helper-attribute change stands alone.
- **3.4 Record:** Jakub Kicinski is listed as a YNL and general
  networking maintainer. His scoped history includes comparable devlink
  attribute descriptions, and he authored the adjacent conntrack-spec
  corrections. [YNL maintainers](/home/sasha/linux-
  cve/MAINTAINERS:30079)
- **3.5 Record:** No prerequisite was identified. The four preceding
  series patches modify other parts of the spec. Applying and testing
  patch 5 alone on the local file verified its independence.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search returned v1 only. Hangbin Liu reviewed the series and confirmed
  that the changes matched the conntrack code. The retrieved thread
  contained no objection to patch 5 or request to send it to stable.
  [Series
  review](https://lore.kernel.org/netdev/aqJQ2rz2HDF5FTM3@fedora/)
- **4.2 Record:** Original recipients included YNL maintainer Donald
  Hunter, Netfilter maintainers Pablo Neira Ayuso and Florian Westphal,
  and the `netdev` and `netfilter-devel` lists. Hangbin supplied the
  review recorded on the commit. [Original submission](https://patch.msg
  id.link/20260910003852.2184031-6-kuba@kernel.org)
- **4.3 Record:** The `Link:` leads to the patch. The cover letter
  attributes the series to findings during review. I found no separate
  field report for this omission, so production incidence is unverified.
  [Cover letter](https://lore.kernel.org/netdev/20260910003852.2184031-
  1-kuba@kernel.org/)
- **4.4 Record:** This was patch 5/7. Its siblings address timestamps,
  reply attribute lists, SCTP names, NAT IDs, per-CPU statistics, and
  obsolete attributes. None supplies a definition used by patch 5.
  [Series contents](https://lore.kernel.org/netdev/20260910003852.218403
  1-1-kuba@kernel.org/)
- **4.5 Record:** A stable-list subject search from submission through
  November 27 found no match. A broader `CTA_HELP_INFO` search found
  unrelated NULL-check patches that quoted the emitter as context. I
  found no stable-specific technical objection.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The relevant
  existing functions are the kernel producer `nfnl_cthelper_to_nlattr()`
  and the userspace consumer `YnlFamily._decode()`.
- **5.2 Record:** `nfnl_cthelper_create()` installs the producer as
  `helper->to_nlattr`. `ctnetlink_dump_helpinfo()` invokes it inside the
  `CTA_HELP` nest. That dump helper is used by extended conntrack
  replies, the event path, and the Netfilter Netlink glue path.
  [Callback registration](/home/sasha/linux-
  cve/net/netfilter/nfnetlink_cthelper.c:251) · [Callback
  invocation](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_netlink.c:222)
- **5.3 Record:** The producer obtains the connection’s helper, checks
  `helper->data_len`, and passes exactly that many bytes from
  `help->data` to `nla_put()`. YNL’s plain `binary` decoder returns the
  raw payload. [Kernel producer](/home/sasha/linux-
  cve/net/netfilter/nfnetlink_cthelper.c:119) · [Binary
  decoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:942)
- **5.4 Record:** A userspace conntrack GET reaches
  `ctnetlink_get_conntrack()`. Both single GET and table dump call
  `ctnetlink_fill_info()` with extended information enabled, which
  reaches `ctnetlink_dump_helpinfo()`. YNL decodes the nested attribute
  before appending the reply. [GET and dump dispatch](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_netlink.c:1668) · [YNL reply
  handling](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1427)
- **5.5 Record:** A scoped search found one kernel emitter of
  `CTA_HELP_INFO` and an existing input-side parser. The same spec
  already uses plain `binary` for opaque fields such as `labels`. [Input
  parser](/home/sasha/linux-
  cve/net/netfilter/nf_conntrack_netlink.c:1554) · [Comparable
  declaration](/home/sasha/linux-
  cve/Documentation/netlink/specs/conntrack.yaml:468)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Both the emitting code and the incomplete spec are
  present.
- **6.2 Record:** `git apply --check --verbose` succeeded. The upstream
  hunk also applied to a temporary copy with zero fuzz and passed local
  schema validation.
- **6.3 Record:** Local file history and direct inspection found no
  equivalent correction. The unpatched decoder test independently
  confirmed the omission.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, scoped to the Netlink specification and
  tooling for Netfilter connection tracking. The change touches no
  kernel C code.
- **7.2 Record:** The subsystem is active. The last 20 local commits
  touching Netlink specs include both conntrack corrections and
  comparable devlink attribute descriptions.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of spec-driven
  conntrack tools inspecting connections with a userspace helper. Kernel
  support for that helper is controlled by
  `CONFIG_NF_CT_NETLINK_HELPER`, which depends on
  `CONFIG_NF_CT_NETLINK`. [Kconfig](/home/sasha/linux-
  cve/net/netfilter/Kconfig:385)
- **8.2 Record:** The helper must be attached and have a nonzero
  registered private-data length. A direct GET or dump request requires
  `CAP_NET_ADMIN` in the relevant network namespace. The decoder failure
  is deterministic for the tested input. Its frequency in deployments is
  unknown. [Registration](/home/sasha/linux-
  cve/net/netfilter/nfnetlink_cthelper.c:251) · [Permission
  check](/home/sasha/linux-cve/net/netfilter/nfnetlink.c:659)
- **8.3 Record:** **MEDIUM** for affected tools. A valid attribute
  causes strict decoding to raise an exception during reply processing.
  The demonstrated failure is in userspace.
- **8.4 Record:** The benefit is a working decoder for affected replies
  and an accurate field name for permissive consumers. Regression risk
  is very low. The test preserved the existing name field, its ID, and
  the helper payload bytes.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the verified local
  ABI mismatch, demonstrated decoder failure and correction, maintainer
  authorship, independent review, and clean standalone application.
  Weighing against it are narrow exposure and the observable key change
  for permissive clients. Production prevalence and end-to-end behavior
  with a live registered helper were not measured.
- **9.2 Record:** The stable criteria were assessed against the local
  rules, which require a concrete user benefit and exclude trivial edits
  without one. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | UAPI and producer agree. Both
  schemas validated, and the before/after decoder test passed. |
  | Fixes a real user-visible bug | PASS | Strict YNL rejected the valid
  field before the patch and decoded it afterward. |
  | Important issue | PASS | The omission can abort a supported
  userspace GET or dump. Its impact is a functional failure of medium
  severity. |
  | Small and contained | PASS | Six added lines in one YAML attribute
  set. |
  | No new feature or API | PASS | The UAPI value and kernel producer
  already exist in v7.3.6. |
  | Applies to this checkout | PASS | Clean apply, zero fuzz, tested
  without sibling patches. |

- **9.3 Record:** The documentation-fix exception applies. The corrected
  document is also the machine-readable specification used by the tested
  decoder.
- **9.4 Record:** Include this commit as a standalone backport to
  v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout from `git describe HEAD`, the HEAD
subject, and the Makefile. Matched the supplied subject in path-limited
upstream history and read the complete commit message and trailers. |
| 2 | Inspected `git show --numstat` and the full hunk. Compared the
attribute order and type with the local UAPI enum and `nla_put()` call.
|
| 3 | Blamed the local spec and producer, inspected both introducing
commits, and checked release and HEAD ancestry with `git merge-base
--is-ancestor`. Read path-limited local, upstream, and author histories
and compared the preceding series hunks. |
| 4 | Used `b4 dig -c`, `-a`, `-w`, and `-m` and read the 11-message
thread. The installed `b4` required separate `-w` and `-m` calls. Direct
web access failed and direct HTTP returned 403. `b4` retrieved the
discussion, and `lei` completed the subject and stable-list searches. |
| 5 | Semcode was unavailable. Scoped source searches and function-body
inspection traced registration, callers, output, input parsing, request
dispatch, and YNL decoding. |
| 6 | Dry-ran the upstream patch against the checkout, applied it to a
temporary copy with zero fuzz, and validated both files against
`netlink-raw.yaml`. The tracked spec was unchanged after testing. |
| 7 | Checked `MAINTAINERS`, reviewer and author history, and the last
20 local commits under `Documentation/netlink/specs/`. |
| 8 | Checked Kconfig, object selection, helper registration, and the
capability gate. With the socket mocked, fed identical nested attribute
bytes to the local YNL decoder in strict and permissive modes. Both
patched modes returned `help-info` with bytes `00 81 ff`. The name-only
control passed before and after. |
| 9 | Compared the results with the checked-out stable rules. The
decision rests on local source, a clean apply, and the offline decoder
test. Live-helper testing and production frequency remain unverified. |

**YES**

 Documentation/netlink/specs/conntrack.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/netlink/specs/conntrack.yaml b/Documentation/netlink/specs/conntrack.yaml
index 2b7f16cc4133b..df19026243852 100644
--- a/Documentation/netlink/specs/conntrack.yaml
+++ b/Documentation/netlink/specs/conntrack.yaml
@@ -292,6 +292,12 @@ attribute-sets:
         name: help-name
         type: string
         doc: helper name
+      -
+        name: help-info
+        type: binary
+        doc: >-
+          Private data of a user space helper, only present for helpers
+          registered via nfnetlink_cthelper with a non-zero data length.
   -
     name: nat-proto-attrs
     attributes:
-- 
2.53.0

