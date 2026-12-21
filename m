Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873365;
	b=tVazNP7xEncLjVrWVqX2OKwwO0ln7/7n+w2Pbv7JG+EqMEjsqwvlc7NiX7/RpXsUwmV2
	 bA8OsBKWLT9+finjcmtCNpKz8DTCUHAwvPMP7k9O1CWgOC12ocYn8abNcKXrgv88RjlkA
	 TeQnE2Y3LAmEJWlWYFSQcXewwsWsm7CT1Zv8w8aWlmXva3bCtcmvdBQBhk3pWqRRYFA/d
	 eaqoFjwNOSBYbdmLnLjqJDsyGD0bFt//nmAiB704ukK7iXphhYsg1OGJNTp4jrd0qGqaW
	 VpEo1K7UCsPl43MnxMC5tL3YubvftYlNwBsu+D7wEE2xIs2f3GB6A0r5s6QesSVMPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Mv0WZkzj04L4W7cE0mY1ed6R/4c8bXnaujpQ2Z4HHS0=;
	b=Z2b2mJMVnmqsQ2Yuv7pdq7OeknwIf0DTQpGpBGUpBi8Hm81mBdCJozKIHeZWSUIoOm3l
	 f7aceY1C5Z95AcWfv7Fqv+yCxf7rCTW5fMCSBtCWknaKlqXUVubbmwQkgaVJkpb2+s0oh
	 E+SgraJ5/qu+s4CUK7vToBwZu2gUo0IlHza8VpEpzHyCiGz20aHyhqEqwN4JxREv2UXDG
	 P/q5nx+/Gx1dz6C41IUX8UKSHFSbJxXk3tt7crX60YOBJtMvpcfUOzQsFgVyJF4dv34gk
	 /zkNcLfHCTeAsv6iKSwXv8V2ZJuvHNftJ27jp2xaT1uqJvxSfpPLlBsLnT3pWXQl4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Oyy/yud+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9DB606C8B2;
	Mon, 21 Dec 2026 17:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oyy/yud+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6711F00AEA;
	Mon, 21 Dec 2026 17:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873365;
	bh=Mv0WZkzj04L4W7cE0mY1ed6R/4c8bXnaujpQ2Z4HHS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oyy/yud+y4CAHQxh7Jy+vk8VaWjJJDSK1lytNpnXX0cYj1FKlhOLCAfyl6Q8sseEa
	 HmST2gX3Sxb0ty2G7VOoS0lab0etFBZ3KW7Ff47td8aqVF0NNRmKDKfwuuRPYi0c+Y
	 ++Js1K7z5B2Ra7NejO9B+PltBoXyEPAAo3GFAaQW3YjdGgd3lQrt+qRKutUa5xcLjg
	 ka9aX4nbkYjOUkdl6jTIOVnlxtq6CTD+Skkut4B+Rkgc/9u3AZ6C1fubqyiPhOQmgi
	 40FOoteutC9E9NeItGxu7YIODM9XwdmLye8KJYA0QQLRq3joMVk++fYsz5omRUOzQF
	 I+KU0z/Y9QxuQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] netlink: specs: nlctrl: let getfamily take a family id
Date: Mon, 21 Dec 2026 11:50:07 -0500
Message-ID: <20261221171316.1184659-92-sashal@kernel.org>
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

[ Upstream commit 7c6a3f0a8433c850200bc2b706a581b4d0e2c540 ]

ctrl_policy_family[] accepts CTRL_ATTR_FAMILY_ID and ctrl_getfamily()
looks the family up by it, but the spec lists only family-name in the
request.  C YNL generates struct members and setters from that list, so
struct nlctrl_getfamily_req has no way to carry an id and resolving a
family id - the one a client gets handed in nlmsg_type - back to a name
needs a full dump.

Python YNL happens to encode any attribute of the op's attribute set,
which is why this went unnoticed.

Reviewed-by: Donald Hunter <donald.hunter@gmail.com>
Link: https://patch.msgid.link/20260916021516.1701760-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7c6a3f0a8433c` to the checked-out v7.3.6 tree.** Its Generic
Netlink controller already accepts a family ID, but its specification
prevents a generated C client from using that lookup. The one-line
correction applies cleanly. With bindings generated from the patched
v7.3.6 source, I resolved ID `16` directly to `nlctrl` and verified that
lookup by name still worked. [Local specification](/home/sasha/linux-
cve/Documentation/netlink/specs/nlctrl.yaml:172) · [Local
controller](/home/sasha/linux-cve/net/netlink/genetlink.c:1422)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `netlink: specs: nlctrl`. The action is “let
  getfamily take a family id,” meaning declare the numeric selector in
  the request specification.
- **1.2 Record:** The complete trailers are `Reviewed-by: Donald Hunter
  <donald.hunter@gmail.com>`, `Signed-off-by: Jakub Kicinski
  <kuba@kernel.org>`, and the `Link:` to the [original submission](https
  ://patch.msgid.link/20260916021516.1701760-2-kuba@kernel.org).
- **1.3 Record:** The author describes a client that knows the family ID
  from `nlmsg_type` and wants its name. The generated C request cannot
  express that lookup, so the client must dump families and find the
  match. Python YNL can encode the ID from the operation’s attribute
  set. The message gives no affected version, crash trace, or separate
  user report.
- **1.4 Record:** This is a correctness fix. The specification omitted
  an input implemented by the kernel, and that omission has a
  reproducible effect on generated code.

### Phase 2 — Diff

- **2.1 Record:** One file, `Documentation/netlink/specs/nlctrl.yaml`,
  one insertion, zero deletions. No kernel function is modified.
- **2.2 Record:** The sole hunk adds `family-id` alongside `family-name`
  in `getfamily.do.request.attributes`. It affects construction of an
  ordinary single-family request. The reply and dump definitions are
  untouched.
- **2.3 Record:** The bug is a mismatch between the specification and
  the implementation. The local spec already defines `family-id` as
  `u16`. The controller policy accepts `NLA_U16`, and `ctrl_getfamily()`
  reads it with `nla_get_u16()`. [Attribute
  definition](/home/sasha/linux-
  cve/Documentation/netlink/specs/nlctrl.yaml:52) ·
  [Handler](/home/sasha/linux-cve/net/netlink/genetlink.c:1434)
- **2.4 Record:** The generated diff adds a request field, a presence
  bit, a setter, and a conditional `ynl_attr_put_u16()`. The regression
  consideration is the changed C request structure layout. I built the
  generated header and implementation together and verified the existing
  name-only request.

### Phase 3 — Git history

- **3.1 Record:** Blame on both local `HEAD` and the candidate’s parent
  traced the name-only list to `768e044a5fd4c`, Donald Hunter’s original
  `nlctrl` specification. Ancestry checks place its introduction in
  v6.9, present by v6.9-rc1.
- **3.2 Record:** There is no `Fixes:` trailer to follow. Inspection of
  `768e044a5fd4c` and an ancestry check independently confirmed the
  origin and its presence in local `HEAD`.
- **3.3 Record:** The three subsequent edits to this file in local
  history changed indexed-array terminology, YAML document markers, and
  spacing. Upstream patch 1/2, `0fa13b71c3303`, changes the numbering of
  `mask` and `pad` in a different attribute set.
- **3.4 Record:** Local `MAINTAINERS` lists both Jakub Kicinski and
  Donald Hunter as YNL maintainers. The author’s path-limited history
  also includes corrections to the devlink specification. [YNL
  maintainers](/home/sasha/linux-cve/MAINTAINERS:30079)
- **3.5 Record:** No prerequisite was needed. Applying only this
  candidate to a copy of the local spec was sufficient to generate,
  compile, and exercise the corrected bindings.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submitted diff by patch ID. It
  found v1 of a two-patch `net-next` series. Donald Hunter replied with
  his review. The retrieved thread contains no objection, change
  request, or stable nomination. [Submission](https://patch.msgid.link/2
  0260916021516.1701760-2-kuba@kernel.org) ·
  [Review](https://lore.kernel.org/netdev/m2wlskntmv.fsf@gmail.com/)
- **4.2 Record:** The original recipients included `netdev`, Hunter,
  David Miller, Eric Dumazet, Paolo Abeni, Andrew Lunn, and Simon
  Horman. Hunter supplied the recorded review.
- **4.3 Record:** The commit link leads to the patch. An archive search
  for the request structure and family-ID symptom returned the five
  series messages. I found no separate bug report or affected-user
  count.
- **4.4 Record:** Patch 1/2 concerns decoding policy dumps. Its diff
  does not touch the `getfamily` request. The standalone test confirmed
  independence. [Patch 1/2](https://patch.msgid.link/20260916021516.1701
  760-1-kuba@kernel.org)
- **4.5 Record:** Stable-list searches for the subject and
  `nlctrl_getfamily_req` returned no matches. I found no stable-specific
  technical objection or nomination.

### Phase 5 — Code semantics

- **5.1 Record:** The patch edits no handwritten function. Regeneration
  adds `nlctrl_getfamily_req_set_family_id()` and changes the encoder in
  `nlctrl_getfamily()`.
- **5.2 Record:** The YNL build generates the C header and source from
  the YAML. On the kernel side, `genl_ctrl_ops` registers
  `ctrl_getfamily()` as the `CTRL_CMD_GETFAMILY` `doit` callback.
  [Generation rules](/home/sasha/linux-
  cve/tools/net/ynl/generated/Makefile:42) · [Operation
  registration](/home/sasha/linux-cve/net/netlink/genetlink.c:1779)
- **5.3 Record:** For an ID request, `ctrl_getfamily()` calls
  `genl_family_find_byid()`, checks namespace visibility, builds a reply
  with `ctrl_build_family_msg()`, and sends it with `genlmsg_reply()`.
  The reply includes the family name and ID. The dump callback instead
  iterates the family registry. [Reply fields](/home/sasha/linux-
  cve/net/netlink/genetlink.c:1238) · [Dump
  iteration](/home/sasha/linux-cve/net/netlink/genetlink.c:1352)
- **5.4 Record:** A userspace Generic Netlink request reaches
  `genl_rcv()`, then `genl_rcv_msg()`, `genl_family_rcv_msg()`, and the
  `doit` dispatcher. This operation carries no admin-permission flag.
  The direct lookup also succeeded in a process with UID 1000 and no
  effective capabilities. [Dispatch and permission
  checks](/home/sasha/linux-cve/net/netlink/genetlink.c:1177)
- **5.5 Record:** The same local spec already lists both `family-name`
  and `family-id` for `getpolicy`. Python YNL iterates the caller-
  supplied values against the operation’s attribute set. Its unpatched
  CLI successfully queried ID `16`. [Sibling
  operation](/home/sasha/linux-
  cve/Documentation/netlink/specs/nlctrl.yaml:193) · [Python
  encoder](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/ynl.py:1350)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The Makefile confirms `7.3.6`. The checked-out request
  lists only `family-name`, and the checked-out handler accepts the ID.
  [Makefile](/home/sasha/linux-cve/Makefile:2) · [Request
  list](/home/sasha/linux-
  cve/Documentation/netlink/specs/nlctrl.yaml:176)
- **6.2 Record:** `git apply --check --verbose` succeeded with a 15-line
  offset. The original hunk applied without editing.
- **6.3 Record:** Local file history and the generated baseline header
  confirmed the omission persists. Compiling a call to the ID setter
  against that header failed because the setter was undeclared.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** for Generic Netlink discovery tooling.
  The affected interface is the `nlctrl` specification and generated
  client binding. Kernel packet processing is outside the patch.
- **7.2 Record:** The last 20 commits under
  `Documentation/netlink/specs` show active maintenance, including
  corrections to devlink and conntrack attributes. The `nlctrl` request
  list itself dates to the original specification.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is C YNL clients that need a
  family name and know only its numeric ID. Readers of the generated
  reference also see an incomplete request description.
- **8.2 Record:** The limitation occurs whenever such a client tries to
  construct the typed request. It requires neither unusual timing nor
  privilege. Workload frequency is unverified.
- **8.3 Record:** **LOW severity.** The lookup remains possible through
  enumeration. In the baseline C test, the dump returned 23 families to
  identify one match. The patched client retrieved that family directly.
- **8.4 Record:** The benefit is narrow and demonstrated. Regression
  risk is low with regenerated bindings built together. The numeric
  attribute is emitted only when set, and both name and ID lookups
  passed after regeneration.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the verified local mismatch,
  the failed baseline compile, successful patched lookups, maintainer
  review, and clean standalone application. The limiting factors are low
  severity, an available dump workaround, and the generated structure
  layout change. Deployment prevalence is unknown.
- **9.2 Record:** The six requested checks are below. The local stable
  rules allow a real user-visible fix and exclude trivial changes
  without user benefit. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The declared type matches the
  handler. Generated C passed name and ID lookups. |
  | Real user-visible bug | PASS | The baseline C request cannot express
  a supported operation. |
  | Important failure by severity | FAIL | Enumeration works. The
  demonstrated impact is low. |
  | Small and contained | PASS | One YAML insertion in one operation. |
  | No new kernel feature or API | PASS | The command, attribute, and
  handler exist in v7.3.6. The new C setter exposes them. |
  | Applies to the local tree | PASS | Clean application and successful
  regeneration from the local source. |

- **9.3 Record:** The documentation-correction exception applies. The
  generated reference gains the missing selector, and C clients gain a
  tested way to use the documented behavior.
- **9.4 Record:** The concrete client benefit and low backport risk
  justify inclusion in this tree despite the low failure severity.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited Git history and read the
complete commit object. Its body and three trailers match the supplied
candidate. |
| 2 | Inspected the full diff, numstat, local attribute definition,
controller policy, and handler. Compared generated headers, sources, and
reference documentation before and after the insertion. |
| 3 | Ran line-limited blame, inspected the introducing commit, checked
release and `HEAD` ancestry, and searched file and author history. Read
the adjacent policy changes and the YNL maintainer entry. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately after the
combined options were rejected. Read all five archived messages. Direct
web fetches failed, but `b4` retrieved the thread. Stable-list searches
through `liblore` returned its no-match response. |
| 5 | Semcode was unavailable. Used source searches and direct reads to
trace the generator, Python encoder, Netlink dispatch, handler, reply,
and dump. Ran the stock Python ID lookup successfully. |
| 6 | Checked `HEAD`, the Makefile, path-limited history, and the
working-tree diff. Dry-ran the original patch, applied it to a temporary
copy, and generated both sets of bindings. GCC reproduced the missing-
setter failure against the original header. |
| 7 | Read `MAINTAINERS` and the last 20 path-limited specification
commits to verify ownership and activity. |
| 8 | Compiled and ran baseline and patched C clients. The baseline
passed name lookup and dump lookup. The patched client passed name and
direct ID lookup. The temporary dump test initially lacked `<string.h>`
and passed after including it. Live requests ran on host kernel
`7.3.4+deb14-amd64`; the source, generator, and applicability checks
used v7.3.6. An exact v7.3.6 boot and deployment frequency remain
unverified. |
| 9 | Compared the observed behavior, patch scope, and test results with
the checked-out stable rules. |

**YES**

 Documentation/netlink/specs/nlctrl.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/netlink/specs/nlctrl.yaml b/Documentation/netlink/specs/nlctrl.yaml
index 8b4472a6aa36a..7d06359151a39 100644
--- a/Documentation/netlink/specs/nlctrl.yaml
+++ b/Documentation/netlink/specs/nlctrl.yaml
@@ -176,6 +176,7 @@ operations:
         request:
           value: 3
           attributes:
+            - family-id
             - family-name
         reply: &all-attrs
           value: 1
-- 
2.53.0

