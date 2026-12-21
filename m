Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873859;
	b=pRj7wC+UDwfK76rHDC8h2rQ4i91FsVjbrE8C59zUl0gut8g3QRHTymg9rDcG0dU+riuV
	 OvppVHzkVhjUAK+LUGprMHINNbGs3AR3+84zRc7DTrHh20dayGONzq0g3Gqcy6naClWvm
	 A9Dp7A9pQpX6GnC5dgq/dTGkz7Nmb7CZ4DddGg0hyhRQ7KC1COWvDXV9CDN60pa7hpTeS
	 nL2GjDP7qvsEsRmg16UiM57GuYvjfnhQBGqPD72Toixpd2Ixpobo0WMHkdPPzQEexp31U
	 aY3qL3aKDrEVUUBkW8eaUvpBxT8ohXtgN4yDXPEprKrRiUG/daYq8RM9KXqVACWi+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6o+3hfh7XgFKn/39lVs7HP2vYuodBKaaSMAodzzjJac=;
	b=P7saMo77G8YRRbA7BK+DddAib6SOgA1mdCBH60ye88sh6ho3AdJMB+kCLrYKrCKfp3ct
	 Hta/gErzYXBYfZq2i/iKwQQl9gzSl+pR9DxhwwuspBQCHWZG54jGcTkn29U60K54HbUdm
	 flyzsMDoloHa2hRXBAQfUIqG45vhMk6Q5Pzc0mLkmmZsxyAVHz7In/tQN60ZaNntBWgD5
	 iZV0RpQ14f1qMR8qGjgBdZGBlLsuzSOapUi6PbhDF7iIHSBGaQ6w/zdvleN6RDB24CUgp
	 +P+SGwNl5SQndi/U3L+rbOiVwZ5jMVmUtZ2UhBjFuFPfLUSc1W3YCSTXkC4AuS5H5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fh8EXWu4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2606085E14;
	Mon, 21 Dec 2026 17:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fh8EXWu4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EED1F000E8;
	Mon, 21 Dec 2026 17:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873859;
	bh=6o+3hfh7XgFKn/39lVs7HP2vYuodBKaaSMAodzzjJac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fh8EXWu4ddbigYi/8F8mOIFpiWktSGKuAfYozO6C05l64/mHHE/lmv/HCHCQpZJO0
	 oxFmH5kA0b8VjTS3waseCkvhAa6sambiePGS5ugynYJhxzljhMuSUVAFFGoDlpO/nX
	 x/HcSzzAn+mKp32pyrZqFvuOFuVK/LxK+MNQ/JX8eAl61YRpwMLRj84RbEboEKDF6U
	 qeefYVUJYEBYV5QT4TtloIba+tYrIBvbDZLcM5Ims77loladZ9FPhcmWfWJi013EUf
	 3jxyyF12hCltQUNTkDDcRtfHRC/QKdyA7ostkV6fXyrkmr/9nqVmkNYmh3T1HZUjoR
	 nENF9ilxlUaXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"Sashiko (nipa)" <sashiko-bot@kernel.org>,
	Xin Long <lucien.xin@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net/sched: cls_flower: exact-match ERSPAN key when no mask supplied
Date: Mon, 21 Dec 2026 11:54:36 -0500
Message-ID: <20261221171316.1184659-361-sashal@kernel.org>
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

From: Jamal Hadi Salim <jhs@mojatatu.com>

[ Upstream commit e0edf25f141a7acc03748902bcb43974bd885353 ]

Commit 292207809486 ("net: sched: fix erspan_opt settings in cls_flower")
removed the unconditional memset of the erspan_metadata mask in
fl_set_erspan_opt(). On the mask-parse pass, when userspace supplies the
encap option key but no mask (TCA_FLOWER_KEY_ENC_OPTS without
TCA_FLOWER_KEY_ENC_OPTS_MASK), the !depth early return leaves the mask
zeroed -- a wildcard. A filter keyed on an ERSPAN index (v1), or dir/hwid
(v2), then matches every ERSPAN packet's values instead of exact-matching.

Default the match fields on the no-mask path the same way the with-mask
branches default them: v1 index to 0xff, v2 dir and hwid to their
exact-match masks. The union cannot just be memset to 0xff -- that would
re-mask the overlapping timestamp/sgt bytes of the v2 header that the
commit deliberately left to 0.

A mask and a key that declare different ERSPAN versions describe different
union layouts, so the mask would silently wildcard the key's matched
fields. Reject that combination. Have fl_set_erspan_opt() report the
parsed key's version back through a u8 pointer so the mask pass uses it
without re-reading the union.

This is a follow-up to commit fee10655709c ("net/sched: cls_flower:
validate mask pointer after nla_next()").

Conditions to recreate the bug: add an ERSPAN encap-opts flower filter
with a key but no mask (raw netlink, TCA_FLOWER_KEY_ENC_OPTS present,
TCA_FLOWER_KEY_ENC_OPTS_MASK absent); dump the filter and observe the
match mask is zero (wildcard) instead of exact for the supplied fields.
For the mismatch case, pair a v1 key with a v2 mask (or vice versa) and
observe the request is accepted with a mask of the other version.

Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260826025123.62758-1-ljp1205831794@gmail.com
Link: https://lore.kernel.org/netdev/20260826025123.62758-1-ljp1205831794@gmail.com/
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/netdev/179003833955.2160803.1077681716391858800@kernel.org/
Suggested-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/QDISC-4CSL.v2.20260924114800@mojatatu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e0edf25f141a` to the checked-out **v7.3.6** tree
(`1a0388846138`). A flower rule can silently ignore the ERSPAN fields
that distinguish the traffic it is supposed to match. All five patch
hunks apply without edits. The patched classifier compiled against this
checkout, and isolated tests passed for both ERSPAN versions.

### Phase 1 — Commit message

- **1.1 Record:** `net/sched: cls_flower` is the subsystem and
  classifier. The action is “exact-match.” The intent is to honor a
  supplied ERSPAN key when userspace omits the mask.
- **1.2 Record:** The committed trailers are listed below. The commit
  has no `Fixes`, `Tested-by`, `Acked-by`, or stable `Cc` trailer. The
  posted patch carries additional trailers, recorded in Phase 4.

  | Trailer | Value |
  |---|---|
  | `Closes` | [Sashiko report on the August patch](https://netdev-ai.bo
  ts.linux.dev/sashiko/#/patchset/20260826025123.62758-1-
  ljp1205831794@gmail.com) |
  | `Link` | [August netdev submission](https://lore.kernel.org/netdev/2
  0260826025123.62758-1-ljp1205831794@gmail.com/) |
  | `Reported-by` | Sashiko (nipa) `<sashiko-bot@kernel.org>` |
  | `Link` | [Sashiko review of v1](https://lore.kernel.org/netdev/17900
  3833955.2160803.1077681716391858800@kernel.org/) |
  | `Suggested-by` | Xin Long `<lucien.xin@gmail.com>` |
  | `Signed-off-by` | Jamal Hadi Salim `<jhs@mojatatu.com>` |
  | `Reviewed-by` | Simon Horman `<horms@kernel.org>` |
  | `Reviewed-by` | Xin Long `<lucien.xin@gmail.com>` |
  | `Link` | [v2 submission](https://patch.msgid.link/QDISC-
  4CSL.v2.20260924114800@mojatatu.com) |
  | `Signed-off-by` | Jakub Kicinski `<kuba@kernel.org>` |

- **1.3 Record:** The body traces the regression to `292207809486`. With
  no mask attribute, the parser returns before setting the mask for the
  v1 index or the v2 direction and hardware ID. A filter dump exposes
  the incorrect mask. The body also identifies acceptance of conflicting
  key and mask versions. It gives no affected release number or crash
  trace.
- **1.4 Record:** This is an explicit packet-classification fix. The
  observable failure is that a configured rule can select traffic with
  different ERSPAN field values.

### Phase 2 — Diff

- **2.1 Record:** One file, `net/sched/cls_flower.c`, changes by **34
  insertions and 5 deletions**. The only modified functions are
  `fl_set_erspan_opt()` and `fl_set_enc_opt()`.
- **2.2 Record:** Hunk 1 sets the missing mask according to the key
  version before the early return. Hunk 2 records the parsed key version
  and rejects an explicit mask whose effective version differs. Hunk 3
  adds a local `u8 key_ver`. Hunks 4 and 5 pass its address through the
  key and mask calls, respectively. These changes run during rule or
  template configuration.
- **2.3 Record:** This is a mask-initialization and validation bug. The
  fix sets all 32 v1 index bits, or the one direction bit and six
  hardware-ID bits for v2. It leaves the v2 timestamp, security-group
  tag and unrelated bits wildcarded. The local UAPI layout and
  `set_hwid()` confirm those widths. [ERSPAN layout](/home/sasha/linux-
  cve/include/uapi/linux/erspan.h:20) · [Hardware-ID
  helper](/home/sasha/linux-cve/include/net/erspan.h:144)
- **2.4 Record:** The main compatibility change is precise. An explicit
  mask with no version still defaults to v1. A v1 key accepts it, while
  a v2 key now receives `-EINVAL`. Omitting the *entire mask* remains
  valid for both versions. Explicit same-version partial masks retain
  their supplied values. The isolated tests covered each case.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the early return to `79b1011cb33d`,
  which introduced flower ERSPAN matching in v5.5. The early return
  originally followed whole-structure initialization. `292207809486`
  removed that initialization and placed the relevant field defaults
  below the return. Tag ancestry puts the regression first in mainline
  **v6.13-rc2**.
- **3.2 Record:** The commit body names `292207809486`, and the posted
  v2 explicitly identifies it in `Fixes`. I inspected its diff and
  confirmed it is an ancestor of local `HEAD`. It corrected excessive
  matching of unrelated metadata, which explains why restoring the old
  whole-structure `memset` would be wrong. [Posted
  v2](https://lists.openwall.net/netdev/2026/09/24/338)
- **3.3 Record:** The recent file history includes `fee10655709c`, which
  validates the advanced mask cursor, and `0cc691a899a4`, which fixes
  mask lifetime after deletion. Neither initializes the missing ERSPAN
  field masks. The candidate is a standalone follow-up.
- **3.4 Record:** Jamal Hadi Salim is a listed TC maintainer. His local
  subsystem history includes classifier error-path and action-validation
  fixes. Xin Long authored both the original ERSPAN support and
  `292207809486`. [TC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:26672)
- **3.5 Record:** Both referenced commits are ancestors of local `HEAD`.
  The metadata layout, setters and both parser calls are present. The
  clean application and object build confirm that no prerequisite change
  is needed here.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the patch ID. It found Jamal’s v1
  dated September 19 and v2 dated September 24, 2026. Xin suggested
  returning the parsed version through a pointer. Sashiko flagged the
  handling of explicit versionless masks and conflicting layouts. V2
  addressed both points. The recovered v2 thread contains reviews from
  Simon and Xin and no NAK. V2 was the latest revision found. [Xin’s
  suggestion](https://lists.openwall.net/netdev/2026/09/21/3) · [Sashiko
  review](https://lists.openwall.net/netdev/2026/09/22/40) · [v2 submiss
  ion](https://patch.msgid.link/QDISC-
  4CSL.v2.20260924114800@mojatatu.com)
- **4.2 Record:** `b4 dig -w` confirmed that netdev, TC maintainer Jiri
  Pirko, networking maintainers, Simon Horman, Xin Long and the stable
  list were included. The posted v2 also carries `Tested-by: hybris
  <hybris@mojatatu.ai>`. The thread does not specify the test
  environment. [Posted
  patch](https://lists.openwall.net/netdev/2026/09/24/338) · [Simon’s
  review](https://lists.openwall.net/netdev/2026/09/25/303) · [Xin’s
  review](https://lists.openwall.net/netdev/2026/09/25/312)
- **4.3 Record:** The linked August thread concerns cursor validation.
  The September bot report rates its two v1 review findings medium. The
  posted patch credits two Sashiko reports from the same bot address. I
  found no verified affected-user count or production incident. [August
  submission](https://lore.kernel.org/netdev/20260826025123.62758-1-
  ljp1205831794@gmail.com/) · [September
  report](https://lists.openwall.net/netdev/2026/09/22/40)
- **4.4 Record:** The August patch is separate. V1 and v2 are revisions
  of the same single patch. The review history identifies no companion
  patch required for the correction.
- **4.5 Record:** The stable-list subject search returned the copied
  netdev discussion. I found no separate reviewer request for a stable
  backport or stable-specific technical objection in those messages.

### Phase 5 — Code semantics

- **5.1 Record:** `fl_set_erspan_opt()` parses one ERSPAN key or mask.
  `fl_set_enc_opt()` dispatches the tunnel-option parser and checks the
  resulting lengths.
- **5.2 Record:** `fl_set_enc_opt()` is the only direct caller of
  `fl_set_erspan_opt()` and calls it twice, key first. `fl_set_key()`
  calls `fl_set_enc_opt()` for encapsulation options. Both `fl_change()`
  and `fl_tmplt_create()` call `fl_set_key()`. [ERSPAN
  calls](/home/sasha/linux-cve/net/sched/cls_flower.c:1608) · [Filter
  setup](/home/sasha/linux-cve/net/sched/cls_flower.c:2475) · [Template
  setup](/home/sasha/linux-cve/net/sched/cls_flower.c:2839)
- **5.3 Record:** The helper uses `nla_parse_nested()`, attribute
  accessors and `set_hwid()`. `fl_change()` supplies a zero-allocated
  mask. The existing early return therefore leaves the ERSPAN union mask
  zero even though the separate version member is set to 1.
  [Allocation](/home/sasha/linux-cve/net/sched/cls_flower.c:2386) ·
  [Early return](/home/sasha/linux-cve/net/sched/cls_flower.c:1373)
- **5.4 Record:** `RTM_NEWTFILTER` reaches `tc_new_tfilter()`, then
  flower’s `.change` callback. During software classification,
  `fl_classify()` obtains tunnel metadata, looks up the masked packet
  key and executes the matching filter’s actions. `fl_set_masked_key()`
  computes a bitwise AND for both rule and packet lookup. A zero mask
  therefore removes the field from the decision even when all other
  selectors match. [TC dispatch](/home/sasha/linux-
  cve/net/sched/cls_api.c:2453) · [Mask operation](/home/sasha/linux-
  cve/net/sched/cls_flower.c:185) · [Packet lookup and
  action](/home/sasha/linux-cve/net/sched/cls_flower.c:349)
- **5.5 Record:** The adjacent Geneve parser explicitly documents exact
  matching when the mask is absent. VXLAN, GTP and PFCP also initialize
  mask data before their early returns. ERSPAN needs field-specific
  initialization because the two versions use different union layouts.
  [Sibling parsers](/home/sasha/linux-cve/net/sched/cls_flower.c:1240)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, and the
  Makefile agrees. The checked-out parser contains both the early return
  and the independent key and mask version parsing.
- **6.2 Record:** `git apply --check --verbose` accepted all five hunks,
  each with a six-line offset. The patch also applied to a temporary
  copy with fuzz disabled. The patched `cls_flower.o` compiled against
  this checkout.
- **6.3 Record:** The path-limited history and direct inspection found
  no equivalent correction. The recent local mask-lifetime fix accounts
  for unrelated context differences. The reviewed source in the checkout
  matches `HEAD`.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT.** This is the networking traffic-control
  flower classifier. The affected population is deployments that use
  flower with ERSPAN metadata. The driver is selectable through
  `CONFIG_NET_CLS_FLOWER`. [Kconfig](/home/sasha/linux-
  cve/net/sched/Kconfig:572)
- **7.2 Record:** The latest 20 commits under `net/sched/` show active
  maintenance across classifiers, qdiscs and actions, including flower’s
  separate mask-lifetime fix.

### Phase 8 — Impact and risk

- **8.1 Record:** Configurations with flower built in or loaded can
  encounter this defect. The workspace’s current `.config` disables
  flower. The source tree supports it, and the isolated object build
  explicitly enabled the module code path.
- **8.2 Record:** The omitted-mask bug is deterministic for clients that
  send an ERSPAN key without the outer mask. The inspected iproute2 `tc`
  implementation synthesizes and sends a same-version mask when its user
  omits one on the command line. This narrows exposure. Creating the
  filter requires `CAP_NET_ADMIN` in the relevant network namespace.
  Deployment frequency is unverified. [iproute2 flower parser](https://g
  ithub.com/iproute2/iproute2/blob/main/tc/f_flower.c#L1296-L1334) ·
  [Rtnetlink permission check](/home/sasha/linux-
  cve/net/core/rtnetlink.c:7068)
- **8.3 Record:** **MEDIUM severity** for silent traffic
  misclassification. An overbroad rule can apply its configured action
  to otherwise matching traffic with the wrong ERSPAN metadata. The in-
  tree forwarding selftest uses ERSPAN-specific drop rules, illustrating
  why the distinction matters. The evidence establishes a classifier
  correctness defect. [ERSPAN forwarding test](/home/sasha/linux-
  cve/tools/testing/selftests/net/forwarding/tc_flower.sh:679)
- **8.4 Record:** **High benefit for affected configurations, low
  regression risk.** The patch restores the requested match during
  configuration and leaves the per-packet lookup implementation alone.
  The compatibility cost is rejection of previously accepted,
  inconsistent key/mask layouts.

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting rests on the locally verified
  wrong mask, its direct effect on packet actions, a clean apply, a
  successful build and passing helper tests. The counterweights are
  limited reach through ordinary `tc` usage and stricter validation of
  inconsistent masks. Production prevalence and end-to-end behavior on a
  booted patched kernel remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Field masks agree with the
  UAPI layout. Both versions passed isolated tests. Posted v2 carries a
  testing credit. |
  | Fixes a real user-visible bug | PASS | A zero field mask
  demonstrably discards a configured selector during lookup. |
  | Important issue | PASS | A valid traffic-control rule can silently
  apply its action too broadly. |
  | Small and contained | PASS | One file, two private functions, 34
  insertions and 5 deletions. |
  | No new feature or API | PASS | Existing ERSPAN attributes gain
  correct defaults and consistent validation. |
  | Applies to this tree | PASS | Five clean hunks and a successful
  local object build. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  functional correction to an existing classifier.
- **9.4 Record:** The local defect and the verified correction justify
  backporting the candidate unchanged.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse
HEAD` and the Makefile. Located the candidate by a path-limited subject
search and checked its full message and trailers. The matching project
directory had no memory index. |
| 2 | Compared both Git blobs, inspected the five hunks, checked
`--numstat` and read the ERSPAN layout and bitfield setters. `git diff
--check` passed. |
| 3 | Used line-limited blame, inspected `79b1011cb33d`, `8e1b3ac47866`,
`292207809486` and `fee10655709c`, tested ancestry against `HEAD` and
release tags, and checked path-limited file and author history plus
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w` and `-m` separately. Initial
archive requests returned HTTP errors, and the combined options were
rejected. Separate retries recovered the revisions, recipients and v2
mbox. Read the reviews and linked report, checked archive mirrors, and
searched the stable-list subject. The Sashiko dashboard fetch exposed
only its landing page. |
| 5 | Semcode was unavailable. Source searches and direct reads traced
both setup callers, zero allocation, tunnel metadata extraction, masked-
key lookup, action execution, filter dumping and sibling parser
behavior. |
| 6 | Compared the working source to `HEAD`, searched local history for
equivalent fixes, dry-ran the patch, applied it to a temporary copy with
zero fuzz, and built the patched x86-64 classifier object. |
| 7 | Checked TC ownership, the `net/sched/` history, Kconfig, Makefile
wiring and the workspace configuration. |
| 8 | Read the namespace capability check, iproute2 encoder and
forwarding selftest. Compiled and ran the actual patched helper with
stubbed attribute decoding. Both versions passed absent-mask, explicit-
default, partial-mask, conflicting-version and versionless-mask checks.
The first harness compile used an overly broad header search path. The
corrected build passed with warnings treated as errors. |
| 9 | Compared the findings with the checkout’s stable rules and
verified upstream ancestry. No live-kernel packet test, hardware-offload
test or production impact count was verified. |

**YES**

 net/sched/cls_flower.c | 39 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
index 92a7f2d6efc02..32c2e0f60a63e 100644
--- a/net/sched/cls_flower.c
+++ b/net/sched/cls_flower.c
@@ -1364,17 +1364,29 @@ static int fl_set_vxlan_opt(const struct nlattr *nla, struct fl_flow_key *key,
 
 static int fl_set_erspan_opt(const struct nlattr *nla, struct fl_flow_key *key,
 			     int depth, int option_len,
-			     struct netlink_ext_ack *extack)
+			     struct netlink_ext_ack *extack, u8 *key_ver)
 {
 	struct nlattr *tb[TCA_FLOWER_KEY_ENC_OPT_ERSPAN_MAX + 1];
 	struct erspan_metadata *md;
 	int err;
 
 	md = (struct erspan_metadata *)&key->enc_opts.data[key->enc_opts.len];
-	md->version = 1;
 
-	if (!depth)
+	if (!depth) {
+		/* No mask attribute supplied: exact-match every field the
+		 * key set, keyed off the key's own version so the v2 dir/hwid
+		 * bytes are masked without touching the overlapping
+		 * timestamp/sgt bytes of the union (see 292207809486).
+		 */
+		md->version = *key_ver;
+		if (md->version == 1) {
+			memset(&md->u.index, 0xff, sizeof(md->u.index));
+		} else if (md->version == 2) {
+			md->u.md2.dir = 1;
+			set_hwid(&md->u.md2, 0xff);
+		}
 		return sizeof(*md);
+	}
 
 	if (nla_type(nla) != TCA_FLOWER_KEY_ENC_OPTS_ERSPAN) {
 		NL_SET_ERR_MSG(extack, "Non-erspan option type for mask");
@@ -1393,6 +1405,22 @@ static int fl_set_erspan_opt(const struct nlattr *nla, struct fl_flow_key *key,
 
 	if (tb[TCA_FLOWER_KEY_ENC_OPT_ERSPAN_VER])
 		md->version = nla_get_u8(tb[TCA_FLOWER_KEY_ENC_OPT_ERSPAN_VER]);
+	else
+		md->version = 1;
+
+	/* The key and mask must describe the same union layout: the
+	 * per-version default below only exact-matches the fields of its own
+	 * version, so a mask version that differs from the key's would
+	 * silently wildcard the key's matched fields.  A mask without a
+	 * version keeps the historical v1 default.
+	 */
+	if (option_len && md->version != *key_ver) {
+		NL_SET_ERR_MSG(extack, "Tunnel key erspan option ver mismatch");
+		return -EINVAL;
+	}
+
+	if (!option_len)
+		*key_ver = md->version;
 
 	if (md->version == 1) {
 		if (!option_len && !tb[TCA_FLOWER_KEY_ENC_OPT_ERSPAN_INDEX]) {
@@ -1515,6 +1543,7 @@ static int fl_set_enc_opt(struct nlattr **tb, struct fl_flow_key *key,
 {
 	const struct nlattr *nla_enc_key, *nla_opt_key, *nla_opt_msk = NULL;
 	int err, option_len, key_depth, msk_depth = 0;
+	u8 key_ver = 1;
 
 	err = nla_validate_nested_deprecated(tb[TCA_FLOWER_KEY_ENC_OPTS],
 					     TCA_FLOWER_KEY_ENC_OPTS_MAX,
@@ -1613,7 +1642,7 @@ static int fl_set_enc_opt(struct nlattr **tb, struct fl_flow_key *key,
 			key->enc_opts.dst_opt_type = IP_TUNNEL_ERSPAN_OPT_BIT;
 			option_len = fl_set_erspan_opt(nla_opt_key, key,
 						       key_depth, option_len,
-						       extack);
+						       extack, &key_ver);
 			if (option_len < 0)
 				return option_len;
 
@@ -1624,7 +1653,7 @@ static int fl_set_enc_opt(struct nlattr **tb, struct fl_flow_key *key,
 			mask->enc_opts.dst_opt_type = IP_TUNNEL_ERSPAN_OPT_BIT;
 			option_len = fl_set_erspan_opt(nla_opt_msk, mask,
 						       msk_depth, option_len,
-						       extack);
+						       extack, &key_ver);
 			if (option_len < 0)
 				return option_len;
 
-- 
2.53.0

