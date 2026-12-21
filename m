Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875356;
	b=Al5cRx1oF9M36zBCxk+aMGb44g/IAzGZmQ0umlwbuE5kfBq5V9XSu6RaeeQng6sp98L9
	 0sAtRNM4SimnWRrbPjCg8sW5ZcaED+/b0qXNVfwsMgfR9zlSSlO0ikcF5jX3kNqZ4hub0
	 sD2v0+cU7vwMlcdG1fZXtq327cKtNlg2PoRmMIf5fsjjdFyEjZ3BKIhBl9DS90jQsd73B
	 eQdt0HhW7LkOckXA3t2CXVQFhwwaCZVXDK0SwInzQZB48AfmUyknh2CijG5C/WwZPceSq
	 Uy/ijXFw6Vuf3xxEFjKdY4bSalVohxycDiZS4L2EOiG59N8hzFWCpb9Ju0mh+CbYNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SOLzZ/KlNM9J2QUPTBrM4odkRzOpkufAaPRwWeJsvJo=;
	b=rUG2AABkGpUZFwPQw+PXM3gNS6IIHbweNTZSRlLlhVPq4KLisYaH6m+C/zFhlhTkF/II
	 s2r2TH4/uOLOccT23//9rVvXWCvvX0op3RB8rfFomxJhogaXK5qE13cZmS4EC/gOaB1VA
	 HZm4V7DBrcdkbDUvVgyzQtQtzbtN5+QWDtdlWmXbu9rv8wf7aPa6fqUcgAmbPtNhg3VRE
	 BhNUlJf+JseDFpuVGkw3vlhePWfQt1nNoXMSMX40TC5gyVIvqgf/CMlFWMckyCZF8GmVs
	 stq8SOBUph0nCTB+OM7eN4lmFBnnad67qUn6gr0FHZg27LC5+5xHHAmSCvjiOZ7olmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7QhZlSE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C93A61A8100;
	Mon, 21 Dec 2026 17:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7QhZlSE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4426F1F000DB;
	Mon, 21 Dec 2026 17:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875356;
	bh=SOLzZ/KlNM9J2QUPTBrM4odkRzOpkufAaPRwWeJsvJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F7QhZlSEAwdAZVch8qcvUkd6CgHmHOaiIOYo7G+HFeVK8Vq8VLXE3g/xwiLEagE+y
	 5dSDZUeJCor2COC08+6jb60HwE+JhZW5X5qTIwdIu5Ab5z42q4xpSe1OOxFBq27JkK
	 YCOe2cgPDR4Ohs06x2rSQZ8TmBwu2IRqWLSbHJCrY8IzFjKQX3+kNt6sQb7+oqJK9a
	 qOy7+/3ftuXjcwXaaGjRwSusP1xoN9Qud1tLhhlWoUN/bYupOSWkhUHYcip7+yZGrg
	 7LLg9AFLPMQQTn0VKFVJwKQaZWCO7nX34/bKYgKXpWJQJfexVNzMN4qSE5/gkMprqD
	 cBqKroHqapy+g==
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
Subject: [PATCH AUTOSEL 7.3-6.12] netlink: specs: tcp_metrics: fix the attribute length checks
Date: Mon, 21 Dec 2026 12:08:11 -0500
Message-ID: <20261221171316.1184659-1176-sashal@kernel.org>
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

[ Upstream commit 4358a3e8e7cc986f3a589bc0251b7d6d73090faf ]

TCP_FASTOPEN_COOKIE_MAX is the longest cookie we accept, not the shortest
one. Cookies are even sized, from 4 bytes up, and the ones Linux itself
generates are 8 bytes, so a 16 byte minimum declares all but the longest
cookie invalid. The reference policy kept under #if 0 in tcp_metrics.c
spells it as a maximum, which is what .len means for NLA_BINARY.

The IPv6 addresses err the other way. The policy uses
NLA_POLICY_EXACT_LEN() for both, so a request carrying a longer address is
rejected with -ERANGE, even though the spec advertises 16 bytes as a mere
minimum. Were the policy generated from this spec, as kernel-policy: global
promises, the check would turn into NLA_POLICY_MIN_LEN() and start
accepting over-long addresses, of which nla_get_in6_addr() would take the
first 16 bytes.

Nothing generated changes. fopen-cookie is reply-only so it never gets a
policy entry, and exact-len only feeds the policy (and the fixed size array
form, which needs a sub-type).

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260912234337.308298-1-kuba@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4358a3e8e7cc` to the checked-out Linux v7.3.6 tree.** Its
published TCP metrics specification describes Linux’s own 8-byte Fast
Open cookie as invalid and a 17-byte IPv6 address as valid. Both
descriptions contradict the implementation. The patch corrects three
YAML lines, applies cleanly, and leaves the running kernel and generated
userspace code unchanged. It qualifies under the documentation-fix
exception.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `netlink: specs: tcp_metrics` · `fix` · Correct the
length checks for two IPv6 address attributes and the Fast Open cookie.
|
| 1.2 Tags | `Signed-off-by: Jakub Kicinski <kuba@kernel.org>` ·
`Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>` · `Signed-off-by:
Paolo Abeni <pabeni@redhat.com>`. The fourth trailer is the `Link` to
the [original submission](https://patch.msgid.link/20260912234337.308298
-1-kuba@kernel.org). |
| 1.3 Body | The author identifies two mistakes in the YAML. It treats
the maximum cookie length as a minimum and the exact IPv6 address length
as a minimum. The message gives the ordinary 8-byte Linux cookie as a
counterexample and `-ERANGE` as the kernel response to an oversized IPv6
request attribute. It names no affected release or reported client
failure. |
| 1.4 Hidden fix | The subject states the fix directly. The defect is in
the machine-readable description of the interface. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`Documentation/netlink/specs/tcp_metrics.yaml`, with 3 additions and 3
deletions. No function changes. |
| 2.2 Hunks | `addr-ipv6` changes from minimum 16 to exactly 16 bytes.
`fopen-cookie` changes from minimum 16 to maximum 16 bytes. `saddr-ipv6`
changes from minimum 16 to exactly 16 bytes. The addresses are request
selectors and reply fields. The cookie is a reply field. |
| 2.3 Mechanism | Both live IPv6 policy entries use
`NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr))`. Binary range validation
returns `-ERANGE` outside that range. The Fast Open parser accepts
nonempty cookies of even length from 4 through 16 bytes, Linux generates
8-byte cookies, and the metrics reply emits the stored cookie length.
The disabled reference policy also gives the cookie a 16-byte maximum. |
| 2.4 Quality | Each edit corrects a demonstrated mismatch. The cookie
edit describes the upper bound without purporting to encode every TCP
option constraint. Both YAML versions pass schema validation. The
generated userspace C source and header were byte-identical before and
after. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All three incorrect lines came from `85674625e0bc2`, which
introduced the YAML specification. The file is absent at v6.10 and
present at v6.11-rc1 and v6.11. The introducing commit is an ancestor of
local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow. Blame
and the introducing diff independently identify the origin. |
| 3.3 File history | The only subsequent local changes to the file added
a YAML document marker and adjusted bracket spacing. The candidate was
submitted as patch 1 of 2. |
| 3.4 Author | Jakub Kicinski authored the original TCP metrics spec and
is listed as a YNL and networking maintainer. His path-limited history
also includes corrections to conntrack and devlink specifications. |
| 3.5 Prerequisites | The checkout’s legacy Generic Netlink schema and
generator already understand both replacement keys. The candidate
applies independently of patch 2. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch ID and found
one revision, v1. Hangbin Liu reviewed patch 1. The five-message thread
contains no objection, change request, or stable nomination. [Review thr
ead](https://lore.kernel.org/netdev/20260912234337.308298-1-
kuba@kernel.org/T/) |
| 4.2 Recipients | `b4 dig -w` identified Jakub Kicinski, David Miller,
Eric Dumazet, Paolo Abeni, Andrew Lunn, Simon Horman, Donald Hunter, and
`netdev@vger.kernel.org`. The recipients included both listed YNL
maintainers. |
| 4.3 Bug report | The commit links to the patch submission. Neither the
commit nor the retrieved thread identifies a failing application, a
reporter, or an affected-user count. |
| 4.4 Series | Patch 2, `1a523f29fe4f`, corrects the RTT shift and unit
descriptions. It changes separate fields and supplies no prerequisite.
[Companion
patch](https://patch.msgid.link/20260912234337.308298-2-kuba@kernel.org)
|
| 4.5 Stable discussion | **Unverified beyond the original thread.** The
stable archive returned HTTP 403, b4’s stable-list searches returned
server errors, and the mirror requests failed. The web index returned no
matches. This did not affect the decision. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The diff modifies no functions. The relevant
implementation is the family policy, the GET and DEL handlers, and the
metrics reply formatter. |
| 5.2 Callers | `tcp_metrics_nl_cmd_get()` and
`tcp_metrics_nl_cmd_del()` call the address parsers. GET calls
`tcp_metrics_fill_info()` for a matching entry. Dumps reach the same
formatter through `tcp_metrics_nl_dump()` and `tcp_metrics_dump_info()`.
|
| 5.3 Callees | `__parse_nl_addr()` reads IPv6 attributes with
`nla_get_in6_addr()`. `tcp_metrics_fill_info()` emits IPv6 addresses
with `nla_put_in6_addr()` and positive-length cookies with `nla_put()`
using `tfom->cookie.len`. [TCP metrics
implementation](/home/sasha/linux-cve/net/ipv4/tcp_metrics.c:628) |
| 5.4 Reachability | Userspace reaches these handlers through the
registered Generic Netlink family. GET and dump carry no administrative
permission flag. DEL requires `CAP_NET_ADMIN`. For a single GET or DEL,
Generic Netlink parses the attributes against the policy before calling
the handler. |
| 5.5 Similar pattern | The local MPTCP path-manager spec already uses
`exact-len: 16` for its binary IPv6 address. [MPTCP
specification](/home/sasha/linux-
cve/Documentation/netlink/specs/mptcp_pm.yaml:108) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. All three incorrect bounds are present in the [local TCP
metrics spec](/home/sasha/linux-
cve/Documentation/netlink/specs/tcp_metrics.yaml:32). |
| 6.2 Apply check | The local spec and the candidate’s parent have the
identical Git blob `13144aeed31a5`. `git apply --check --verbose`
passed. No backport adjustment is needed. |
| 6.3 Equivalent fix | The file history and current contents confirm
that no local change corrected these fields. The handwritten kernel
policy already implements the intended address bounds. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — TCP metrics is a userspace
networking interface. The change is confined to its published YNL
specification. |
| 7.2 Activity | The latest 20 non-merge changes under
`Documentation/netlink/specs` include active corrections to several
families. The TCP metrics file itself has only three commits in local
history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The direct beneficiaries are developers and tools
reading the TCP metrics YAML. The YNL installation rules distribute this
file. |
| 8.2 Trigger | Evaluating the published bounds is sufficient to expose
the defect. Before the patch, an 8-byte cookie fails its declared
minimum and a 17-byte IPv6 address satisfies its declared minimum.
Afterward, both are classified correctly. No timing condition is
involved. How often an application enforces these checks is unverified.
|
| 8.3 Severity | **LOW** — the shipped specification gives incorrect
guidance. No runtime crash, corruption, or security failure was
established. |
| 8.4 Trade-off | The benefit is an accurate, installable description of
an existing interface. Regression risk is very low. Generated userspace
source, userspace header, UAPI header, and rendered RST were identical.
Explicitly requesting *kernel-policy* generation changed exactly the two
IPv6 entries from minimum to exact length. The running family uses its
handwritten policy. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** concrete counterexamples in both directions,
agreement with the implementation, independent review, clean
application, and identical generated userspace artifacts. **Against:**
low severity and no demonstrated application failure. **Unresolved:**
downstream incidence and any separate stable-list discussion. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Source
inspection, schema validation, boundary checks, and generation
comparisons agree. **2. Real user-facing bug — PASS.** The installable
spec misdescribes values the interface actually produces and accepts.
**3. Serious runtime issue — FAIL.** The verified impact is
documentation correctness. **4. Small and contained — PASS.** Three
replacements in one file. **5. No new feature or API — PASS.** Existing
attributes retain their meaning. **6. Applies locally — PASS.** The
preimage matches and the apply check succeeds. |
| 9.3 Exception | The requested **documentation-fix exception** applies.
Correcting which byte lengths the published interface declares valid
gives users a concrete benefit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 Decision | Take the standalone specification correction for
v7.3.6. |

### Verification

- **Phase 1:** Read the Git commit object, author, committer, full
  message, and trailers. Matched the supplied subject and patch to
  `4358a3e8e7cc986f3a589bc0251b7d6d73090faf`.
- **Phase 2:** Inspected the three Git hunks, `--numstat`, the YAML
  operation lists, `tcp_metrics_nl_policy`, Netlink range validation,
  the Fast Open constants, parser, and cookie generator. [Fast Open
  constants](/home/sasha/linux-cve/include/linux/tcp.h:85) · [Binary
  range validation](/home/sasha/linux-cve/lib/nlattr.c:197)
- **Phase 3:** Ran line-limited blame, inspected the introducing commit,
  compared release-tag trees, checked ancestry, and searched file- and
  author-scoped history. Checked the YNL and networking entries in
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:30079).
- **Phase 4:** Ran `b4 dig` in match, revision, recipient, and mbox
  modes. Read both submissions, both review replies, and the patchwork
  reply. The direct web viewer could not open the thread, but the b4
  mbox supplied it. Separate stable-list searches through HTTP, b4,
  public mirrors, and the web index yielded no verifiable discussion.
- **Phase 5:** Semcode was unavailable. Used Git and source searches to
  trace family registration, permissions, policy parsing, GET, DEL,
  dump, and reply emission. Checked the sibling MPTCP declaration.
  [Generic Netlink dispatch](/home/sasha/linux-
  cve/net/netlink/genetlink.c:1182)
- **Phase 6:** Verified the tag, Makefile version, `HEAD`, matching
  preimage blobs, clean apply, unchanged working copy of the spec, and
  absence of a local equivalent. Initial sandbox commands failed during
  mount setup. The checkout checks succeeded on retry.
- **Phase 7:** Inspected the last 20 non-merge subsystem changes, the
  target file’s local history, and the YNL build and install rules. [YNL
  build rules](/home/sasha/linux-
  cve/tools/net/ynl/generated/Makefile:25)
- **Phase 8:** Validated both specs against `genetlink-legacy.yaml`.
  Evaluated 16- and 17-byte addresses and 4-, 8-, 16-, and 18-byte
  cookies. Ran the checkout’s generators on both inputs and compared the
  outputs byte for byte. These were specification and generator tests.
  No live client failure was reproduced.
- **Phase 9:** Checked upstream ancestry and read the checkout’s stable
  rules. The decision rests on the verified documentation defect, the
  clean local application, and the requested documentation exception.

**YES**

 Documentation/netlink/specs/tcp_metrics.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/netlink/specs/tcp_metrics.yaml b/Documentation/netlink/specs/tcp_metrics.yaml
index d42e8571efe00..779e8a22b765e 100644
--- a/Documentation/netlink/specs/tcp_metrics.yaml
+++ b/Documentation/netlink/specs/tcp_metrics.yaml
@@ -32,7 +32,7 @@ attribute-sets:
         name: addr-ipv6
         type: binary
         checks:
-          min-len: 16
+          exact-len: 16
         byte-order: big-endian
         display-hint: ipv6
       -
@@ -63,7 +63,7 @@ attribute-sets:
         name: fopen-cookie
         type: binary
         checks:
-          min-len: tcp-fastopen-cookie-max
+          max-len: tcp-fastopen-cookie-max
       -
         name: saddr-ipv4
         type: u32
@@ -73,7 +73,7 @@ attribute-sets:
         name: saddr-ipv6
         type: binary
         checks:
-          min-len: 16
+          exact-len: 16
         byte-order: big-endian
         display-hint: ipv6
       -
-- 
2.53.0

