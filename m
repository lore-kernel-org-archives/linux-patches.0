Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873564;
	b=mbmk9wdAAqly8zKwYbGAvkqOXsHw0xqeuCQRsKQJnjFgjfeFo1s8KGAtENCOPZ7stTS5
	 M8AxtXvOYnhKB48RpwDzzgp+RZWDcCuSvV9WQgyfiEiS+XpaL803xFaKDgL7FJbWxCBKb
	 BzcD6z1fApDNvsimcoy33+Onptyyd0nhG1ja2acHycNaclKerioEWmGrCEFeD4m4gb4gW
	 jZdW28WxG15+iCLOa+3RjWrCCuGnG9jMfkWPUo5wv2d3aHSOyGlOQhQbStcLhr/MnQjRj
	 UlgHiBRsFxNMW6mLeX779fWucVb3f4kYe7cv464i2kA0Uqpft6ro8Sv8bYNVl4pRbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EAIeuC2XkJpABrPg4dcW7NV7J4aJOv1GsQMtYtThkiQ=;
	b=bBbnERzeqwp0wvliePfKOKdVnIZYSCKSlJ5+/8sCoeJpVfwTVGXksZ9aosvut5ZRWe/0
	 x45K7WddQcpJmDNZt8eAz6xrywTTKQ7J8jIjrRetZmJ15bntiSGpIvS2T4PE0FYcL2pjb
	 7EGre3BswqMCer+lg62JisrKJazXSqfGlgcUoSvLjxbLZzsSl3hSyF/V2JwlTgAdQeJ7Y
	 Y6uM2n/1RDtcib2Gdb7IYPoxzXWqORQkW32Eg/PSRkfItVC7+PBskhsB6TP6sCRzr/iPB
	 dEUfvhyKJf4Mp+cEFNWmanjSFFFoXBUQwHnBfo3QYq7DKygjs7rMWv+ZBuz9/qiPxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE0fxsXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE440606CC4E;
	Mon, 21 Dec 2026 17:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE0fxsXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD89C1F000DD;
	Mon, 21 Dec 2026 17:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873563;
	bh=EAIeuC2XkJpABrPg4dcW7NV7J4aJOv1GsQMtYtThkiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LE0fxsXsRqvDnVvDjn6C+UQRHkb7U8Hpaxh5SlTtTBcktBgh2oe+D1zYpovAmXagO
	 5EIAaUWK6VdVsllxk99wyW8GplfvoTsWrpBpn7fJNhJJk/gEkd6pkOSBLoobq9JEWW
	 hcEkZ+yK8zkH92NeTe2e5HWor0wZphDJ7Jfm+1G8Qepv1nu4SV/7nCYPY+MSogr3R7
	 3rnQw5HESttnUDY7Pe9QvI7OpeY/z957hANs3KNgCdrlmz3RGvILvLIjBAYGxClYI1
	 wv5bXVR9W9WdvBAAjqqrfxr6rlJgU7PPOS1t6TUzHBBen2rFxGNNqrTXn/dXqsXecR
	 vNNs1D3s9dPwQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Victor Nogueira <victor@mojatatu.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net/sched: add get_fill_size() to the five actions that lack one
Date: Mon, 21 Dec 2026 11:51:51 -0500
Message-ID: <20261221171316.1184659-196-sashal@kernel.org>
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

From: Victor Nogueira <victor@mojatatu.com>

[ Upstream commit 4ba61bfd4998074322cf2f34e6338151a1456ef6 ]

act_simple, act_mpls, act_nat, act_skbmod and act_connmark each have a
tcf_*_dump but no .get_fill_size callback, so tcf_action_fill_size
budgets only the shared attributes and omits the per-action
TCA_*_PARMS and option bytes the dump emits.

Add a callback to each, sized from the attributes its dump emits. Size
every optional attribute unconditionally: reading the current flags to
size it conditionally would race a concurrent replace, which can flip
the attributes between sizing and dumping.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260824153903.4143642-1-victor@mojatatu.com
Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Link: https://patch.msgid.link/QDISC-RYTB.v1.20260918093205@mojatatu.com.2
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `4ba61bfd4998` to the checked-out **Linux
v7.3.6** tree. A valid `RTM_GETACTION` reply can exceed the allocated
buffer even after accounting for `NLMSG_GOODSIZE` and allocator
rounding. In an offline calculation using this checkout’s x86-64
layouts, a 3,800-byte MPLS reply has only 3,776 usable bytes. The patch
raises the size request to 4,824 bytes. I verified the error path in
source and compiled all five patched action objects. I did not run the
transaction on a live kernel.

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `net/sched`, verb `add`. The commit supplies
  missing size callbacks for five existing traffic-control actions.
- **1.2 Record:** The trailers, in order, are `Reported-by: Sashiko
  <sashiko-bot@kernel.org>`, `Link:` to the Sashiko report, `Co-
  developed-by: Jamal Hadi Salim <jhs@mojatatu.com>`, `Signed-off-by:
  Jamal Hadi Salim <jhs@mojatatu.com>`, `Signed-off-by: Victor Nogueira
  <victor@mojatatu.com>`, `Link:` to the patch submission, `Reviewed-by:
  Simon Horman <horms@kernel.org>`, and `Signed-off-by: Paolo Abeni
  <pabeni@redhat.com>`. There is no `Fixes`, `Tested-by`, `Acked-by`, or
  stable Cc trailer. Sashiko reported the issue through automated code
  review. [Sashiko report](https://netdev-ai.bots.linux.dev/sashiko/#/pa
  tchset/20260824153903.4143642-1-victor@mojatatu.com) · [Patch
  submission](https://patch.msgid.link/QDISC-
  RYTB.v1.20260918093205@mojatatu.com.2)
- **1.3 Record:** The body identifies the omitted bytes: each action
  dumps parameters and, in some cases, options, while the core budgets
  only shared attributes. It gives no affected release, crash trace, or
  observed failure for these five actions. The author budgets optional
  fields unconditionally so the estimate remains valid if the installed
  options change.
- **1.4 Record:** The callback additions correct an existing size
  calculation. All the attributes they account for are already emitted
  by v7.3.6.

## Phase 2 — Diff

**2.1–2.2 Record:** The patch adds 39 lines and removes none across five
files. Each action previously contributed zero private bytes. Each now
registers the callback below. `act_simple.c` has separate hunks for the
function and its registration. The other four files place both in one
hunk.

| File | Lines | New callback | Attributes budgeted | x86-64 bytes |
|---|---:|---|---|---:|
| `act_connmark.c` | +6 | `tcf_connmark_get_fill_size` | `tc_connmark`
parameters | 28 |
| `act_mpls.c` | +11 | `tcf_mpls_get_fill_size` | `tc_mpls` parameters,
label, TC, TTL, BOS, protocol | 68 |
| `act_nat.c` | +6 | `tcf_nat_get_fill_size` | `tc_nat` parameters | 40
|
| `act_simple.c` | +7 | `tcf_simp_get_fill_size` | `tc_defact`
parameters and up to `SIMP_MAX_DATA` bytes including the string
terminator | 60 |
| `act_skbmod.c` | +9 | `tcf_skbmod_get_fill_size` | `tc_skbmod`
parameters, both MAC addresses, EtherType | 68 |

- **2.3 Record:** This is a netlink message-size accounting bug.
  `tcf_action_fill_size()` returns only the shared size when the
  callback is absent. The table accounts for each private attribute’s
  header and alignment. The common code already budgets the timestamp
  and its possible alignment padding. [Shared and per-action
  sizing](/home/sasha/linux-cve/net/sched/act_api.c:429)
- **2.4 Record:** I matched the five callbacks against the local dump
  functions. MPLS always emits the protocol and conditionally emits
  label, TC, TTL, and BOS. `skbmod` conditionally emits its address and
  EtherType attributes. `simple` stores its string in a 32-byte buffer.
  The callbacks return constants without taking locks or reading mutable
  action state. The regression risk is a bounded increase in control-
  message allocation, including occasional movement to a larger
  allocator bucket. [MPLS dump](/home/sasha/linux-
  cve/net/sched/act_mpls.c:328) · [skbmod dump](/home/sasha/linux-
  cve/net/sched/act_skbmod.c:241) · [simple string
  storage](/home/sasha/linux-cve/net/sched/act_simple.c:52)

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the shared-only fallback to
  `4e76e75d6aba`, first released in v4.17. The dump registrations for
  connmark (`22a5dc0e5e3e`), NAT (`b4219952356b`), simple
  (`e9ce1cd3cf6c`), and skbmod (`86da71b57383`) predate it. MPLS arrived
  with the same omission in `2a2ea50870ba`, first released in v5.3.
  Release-boundary ancestry checks confirmed both dates.
- **3.2 Record:** There is no `Fixes` target. I inspected the blame-
  identified commit directly. It introduced action-size accumulation for
  add/delete messages and is an ancestor of local `HEAD`.
- **3.3 Record:** `8e2efb3f45a5` supplied callbacks for eight other
  actions. Its author documented reproduced failures for other actions
  and reserved the remaining callbacks for a follow-up. `13eb543cebef`
  corrected shared accounting, `e9ca46ebc326` made targeted GET use the
  estimate, and `251367a0a331` corrected reoffload-delete sizing. All
  three core changes are present locally.
- **3.4 Record:** Victor Nogueira authored those related sizing changes.
  Local `MAINTAINERS` lists co-developer Jamal Hadi Salim as a TC
  maintainer, Simon Horman as a networking reviewer, and Paolo Abeni as
  a networking maintainer. [TC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:26672) · [Networking maintainers](/home/sasha/linux-
  cve/MAINTAINERS:19014)
- **3.5 Record:** The callback interface from `a03b91b17684` and its
  caller are present. Neither adjacent patch in the submission supplies
  a symbol or data structure used here. This patch applies
  independently.

## Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` found an exact patch-ID match for `[PATCH
  net-next 2/3]`, posted September 19. `b4 dig -a` also associated an
  August series. Its cover letter explicitly deferred these five
  callbacks, so it was earlier related work. The retrieved September
  thread contains a series-wide review from Simon Horman. I found no
  later revision, objection, or stable nomination in that thread.
  [September cover
  letter](https://lists.openwall.net/netdev/2026/09/19/280) · [Horman’s
  review](https://lists.openwall.net/netdev/2026/09/21/417) · [August
  cover letter](https://lists.openwall.net/netdev/2026/08/24/263)
- **4.2 Record:** `b4 dig -w` confirmed that TC maintainers Jamal Hadi
  Salim and Jiri Pirko, the networking maintainers, Simon Horman, and
  `netdev@vger.kernel.org` received the patch. Horman supplied the
  recorded review.
- **4.3 Record:** Sashiko identified all five missing callbacks, rated
  its finding **low**, and supplied an MPLS size calculation. I found no
  field report or affected-user count. Separately, Syzbot CI passed the
  patched series’ KASAN build, boot, and fuzz jobs with all five actions
  enabled. Those results establish general test coverage. They do not
  establish that CI exercised this particular reply-size boundary.
  [Sashiko report](https://netdev-ai.bots.linux.dev/sashiko/#/patchset/2
  0260824153903.4143642-1-victor@mojatatu.com) · [Series
  CI](https://ci.syzbot.org/series/6ce83ae5-fe1f-4ff0-9264-842aadb9e819)
- **4.4 Record:** Patch 1 budgets a mirred block ID. Patch 3 budgets a
  top-level extended warning string. Both address independent omissions.
  The targeted GET case below passes `NULL` for the extended
  acknowledgment and uses neither change. [Series cover
  letter](https://lists.openwall.net/netdev/2026/09/19/280)
- **4.5 Record:** The retrieved netdev thread contains no stable-
  specific discussion. Direct stable-archive searches returned HTTP
  errors, and an indexed search found no matching discussion. Wider
  stable-list history remains unverified.

## Phase 5 — Code semantics

- **5.1 Record:** The five functions in the diff table are the only new
  functions. The existing packet-processing and dump functions have no
  edits.
- **5.2 Record:** All five callbacks have one indirect caller,
  `tcf_action_fill_size()`. Its three direct callers are
  `tcf_action_init()` during initialization, `tca_action_gd()` for
  targeted GET/delete, and `tcf_reoffload_del_notify_msg()` for a
  reoffload-delete notification. [Core size
  dispatcher](/home/sasha/linux-cve/net/sched/act_api.c:477)
- **5.3 Record:** Each callback uses only `nla_total_size()`. During
  serialization, `tca_get_fill()` calls `tcf_action_dump()`, which
  reaches the action’s `.dump` through `tcf_action_dump_1()` and
  `tcf_action_dump_old()`. `nla_put()` checks available tailroom before
  writing. A shortage causes the message to be trimmed and the targeted
  GET wrapper to return `-EINVAL`. [Reply
  construction](/home/sasha/linux-cve/net/sched/act_api.c:1660) ·
  [Tailroom check](/home/sasha/linux-cve/lib/nlattr.c:1094)
- **5.4 Record:** The registered `RTM_GETACTION` handler reaches
  `tc_ctl_action()` → `tca_action_gd()` → `tcf_get_notify()`. Targeted
  GET can read existing actions without `CAP_NET_ADMIN`. NEW and DELETE
  require that capability. Multipart enumeration uses a separate
  `.dumpit` handler. Standalone action commands take RTNL, so a race
  between two such requests is unnecessary to establish this bug.
  [Action handlers](/home/sasha/linux-cve/net/sched/act_api.c:2330) ·
  [Capability check](/home/sasha/linux-cve/net/sched/act_api.c:2168) ·
  [RTNL dispatch](/home/sasha/linux-cve/net/core/rtnetlink.c:7137)
- **5.5 Record:** Local sibling actions including `csum`, `skbedit`, and
  `vlan` already register size callbacks. The earlier eight-action fix
  provides another direct precedent. [Local skbedit
  registration](/home/sasha/linux-cve/net/sched/act_skbedit.c:426)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. All five operations tables lack the callback, and all
  five dumps emit the private attributes listed above.
- **6.2 Record:** All five files are byte-for-byte identical to the
  candidate’s parent. `git apply --check --verbose` passed for every
  file. No backport adjustment is required.
- **6.3 Record:** The earlier shared-size and targeted-GET fixes are
  present. Neither supplies these five private sizes. File history and
  direct inspection found no equivalent local correction.

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, traffic-control action management under
  `net/sched`. The affected interface serves administrators and
  monitoring tools querying or managing these actions. [TC subsystem
  scope](/home/sasha/linux-cve/MAINTAINERS:26672)
- **7.2 Record:** The latest 20 local `net/sched` commits include
  action-management, classifier, and qdisc fixes. The subsystem is
  active. Blame establishes that this particular accounting omission is
  longstanding.

## Phase 8 — Impact and risk

- **8.1 Record:** Exposure is configuration-specific. It requires
  `CONFIG_NET_CLS_ACT` and at least one affected action enabled or
  loaded. [Action build rules](/home/sasha/linux-
  cve/net/sched/Makefile:11)
- **8.2 Record:** I checked a valid targeted GET for 16 filter-created
  MPLS actions with full MPLS options, a rate estimator, an explicit
  hardware-statistics preference, and a user action flag. The local
  classifier passes the estimator through to action creation. The dump
  emits 168 shared bytes and 68 private bytes per action. The old
  estimate reserves 232 bytes per action. Including the 24-byte message
  envelope, the estimate is **3,736 bytes**, the allocation provides
  **3,776 usable bytes**, and the reply requires **3,800 bytes**. The
  patched estimate is **4,824 bytes**. This is a source-based sizing
  check using local x86-64 constants. It requires neither concurrent
  replacement nor a hardware statistics update. Field frequency is
  unknown. [Classifier estimator input](/home/sasha/linux-
  cve/net/sched/cls_matchall.c:210) · [Statistics
  serialization](/home/sasha/linux-cve/net/sched/act_api.c:1610) · [skb
  allocation and rounding](/home/sasha/linux-cve/net/core/skbuff.c:606)
- **8.3 Record:** **MEDIUM** functional severity. A valid targeted query
  can fail with `-EINVAL`. On NEW, the kernel inserts newly created
  actions before building a requested echo or notification, so a fill
  error can be returned after installation. On DELETE, a required
  notification is built before deletion, so a fill error can prevent
  deletion. The verified consequence is failed control-plane reporting
  or operation. The attribute writer bounds-checks the write. [Insertion
  order](/home/sasha/linux-cve/net/sched/act_api.c:1573) · [Add
  notification](/home/sasha/linux-cve/net/sched/act_api.c:2098) ·
  [Delete ordering](/home/sasha/linux-cve/net/sched/act_api.c:2003)
- **8.4 Record:** **Moderate benefit, low regression risk.** The change
  fixes a concrete reply-size boundary. On this ABI it adds at most 68
  estimated bytes per affected action, with a local request limit of 32
  actions. Allocator rounding can increase the actual allocation by
  more. [Request limit](/home/sasha/linux-
  cve/include/uapi/linux/pkt_cls.h:55)

## Phase 9 — Decision

- **9.1 Record:** The evidence for backporting is the verified size
  shortfall, reachable error path, exact source match, bounded change,
  maintainer involvement, and passing series CI. The counterweights are
  the absence of a field report for these five actions and the extra
  allocation for options that may be absent. The live failure rate and
  wider stable-list discussion remain unverified.
- **9.2 Record:** The requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Attribute-by-attribute
comparison, five compiled objects, offline size check, passing series CI
|
| Fixes a real user-facing bug | PASS | A valid targeted reply can
exceed actual skb tailroom |
| Important enough for stable | PASS | A control request can report
failure after installation, and an existing configuration can fail to
read back |
| Small and contained | PASS | 39 additions, 99 lines with standard diff
context, five action implementations |
| No new feature or API | PASS | Uses the existing callback and existing
netlink attributes |
| Applies to this tree | PASS | Identical preimages and clean
application check |

- **9.3 Record:** No exception category is needed. This qualifies as a
  control-plane correctness fix.
- **9.4 Record:** Backport `4ba61bfd4998` directly to the checked-out
  tree. Neither series neighbor is required.

## Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Located the exact subject on `origin/master`. `git show` confirmed
the body, author, and all trailers. |
| 2 | Inspected every hunk, counted additions and context, compared all
five dumps with their callbacks, and checked string bounds, netlink
alignment, and common timestamp sizing. Disassembly of the compiled
callbacks confirmed the five byte counts in the table. |
| 3 | Ran line-limited blame for all five tables and the core
dispatcher, path-limited file and author histories, `git show` on the
introducing and related changes, and `merge-base --is-ancestor` for
local prerequisites and release boundaries. |
| 4 | Ran `b4 dig` in match, revision, recipient, and saved-thread
modes. Read the September thread, the August thread, Sashiko’s detailed
finding, and the series CI results and configuration. Direct lore
browsing failed. `b4` recovered the original discussions. The broader
stable-list search remained inconclusive after HTTP 403, 404, and 503
responses. |
| 5 | Used source search and direct reads to trace all three sizing
callers, action replacement, serialization, capability checks, RTNL
dispatch, notification gating, and insufficient-tailroom returns. |
| 6 | Checked `HEAD`, the Makefile version, target-file status, all five
parent blobs, local history, and clean patch application. Compiled
patched copies in a temporary directory. The first connmark compile
exposed a disabled local `NF_CONNTRACK_MARK` prerequisite. Repeating
that object check with its declared prerequisite enabled passed. The
checkout’s tracked sources were untouched. |
| 7 | Checked TC ownership in `MAINTAINERS`, action selection in Kconfig
and the Makefile, and the latest 20 path-limited subsystem commits. |
| 8 | Compiled the checkout’s x86-64 layout constants and checked the
MPLS attribute count against the statistics serializer and skb
allocation code. The offline calculation confirmed the 24-byte shortage.
A live transaction and population-wide frequency remain unverified. |
| 9 | Compared the evidence with the checked-out stable rules and the
six requested criteria. |

**YES**

 net/sched/act_connmark.c |  6 ++++++
 net/sched/act_mpls.c     | 11 +++++++++++
 net/sched/act_nat.c      |  6 ++++++
 net/sched/act_simple.c   |  7 +++++++
 net/sched/act_skbmod.c   |  9 +++++++++
 5 files changed, 39 insertions(+)

diff --git a/net/sched/act_connmark.c b/net/sched/act_connmark.c
index c634af5edfcdc..0b6ac6be60d24 100644
--- a/net/sched/act_connmark.c
+++ b/net/sched/act_connmark.c
@@ -236,12 +236,18 @@ static void tcf_connmark_cleanup(struct tc_action *a)
 		kfree_rcu(parms, rcu);
 }
 
+static size_t tcf_connmark_get_fill_size(const struct tc_action *act)
+{
+	return nla_total_size(sizeof(struct tc_connmark)); /* TCA_CONNMARK_PARMS */
+}
+
 static struct tc_action_ops act_connmark_ops = {
 	.kind		=	"connmark",
 	.id		=	TCA_ID_CONNMARK,
 	.owner		=	THIS_MODULE,
 	.act		=	tcf_connmark_act,
 	.dump		=	tcf_connmark_dump,
+	.get_fill_size	=	tcf_connmark_get_fill_size,
 	.init		=	tcf_connmark_init,
 	.cleanup	=	tcf_connmark_cleanup,
 	.size		=	sizeof(struct tcf_connmark_info),
diff --git a/net/sched/act_mpls.c b/net/sched/act_mpls.c
index 4ea8b2e08c3a4..aa56521b71798 100644
--- a/net/sched/act_mpls.c
+++ b/net/sched/act_mpls.c
@@ -438,12 +438,23 @@ static int tcf_mpls_offload_act_setup(struct tc_action *act, void *entry_data,
 	return 0;
 }
 
+static size_t tcf_mpls_get_fill_size(const struct tc_action *act)
+{
+	return nla_total_size(sizeof(struct tc_mpls)) /* TCA_MPLS_PARMS */
+		+ nla_total_size(sizeof(u32)) /* TCA_MPLS_LABEL */
+		+ nla_total_size(sizeof(u8)) /* TCA_MPLS_TC */
+		+ nla_total_size(sizeof(u8)) /* TCA_MPLS_TTL */
+		+ nla_total_size(sizeof(u8)) /* TCA_MPLS_BOS */
+		+ nla_total_size(sizeof(u16)); /* TCA_MPLS_PROTO */
+}
+
 static struct tc_action_ops act_mpls_ops = {
 	.kind		=	"mpls",
 	.id		=	TCA_ID_MPLS,
 	.owner		=	THIS_MODULE,
 	.act		=	tcf_mpls_act,
 	.dump		=	tcf_mpls_dump,
+	.get_fill_size	=	tcf_mpls_get_fill_size,
 	.init		=	tcf_mpls_init,
 	.cleanup	=	tcf_mpls_cleanup,
 	.offload_act_setup =	tcf_mpls_offload_act_setup,
diff --git a/net/sched/act_nat.c b/net/sched/act_nat.c
index abb332dee836d..a201979ac7cf7 100644
--- a/net/sched/act_nat.c
+++ b/net/sched/act_nat.c
@@ -313,12 +313,18 @@ static void tcf_nat_cleanup(struct tc_action *a)
 		kfree_rcu(parms, rcu);
 }
 
+static size_t tcf_nat_get_fill_size(const struct tc_action *act)
+{
+	return nla_total_size(sizeof(struct tc_nat)); /* TCA_NAT_PARMS */
+}
+
 static struct tc_action_ops act_nat_ops = {
 	.kind		=	"nat",
 	.id		=	TCA_ID_NAT,
 	.owner		=	THIS_MODULE,
 	.act		=	tcf_nat_act,
 	.dump		=	tcf_nat_dump,
+	.get_fill_size	=	tcf_nat_get_fill_size,
 	.init		=	tcf_nat_init,
 	.cleanup	=	tcf_nat_cleanup,
 	.size		=	sizeof(struct tcf_nat),
diff --git a/net/sched/act_simple.c b/net/sched/act_simple.c
index 8e69a919b4fee..80e5084b4dbd7 100644
--- a/net/sched/act_simple.c
+++ b/net/sched/act_simple.c
@@ -79,6 +79,12 @@ static int reset_policy(struct tc_action *a, const struct nlattr *defdata,
 	return 0;
 }
 
+static size_t tcf_simp_get_fill_size(const struct tc_action *act)
+{
+	return nla_total_size(sizeof(struct tc_defact)) /* TCA_DEF_PARMS */
+		+ nla_total_size(SIMP_MAX_DATA); /* TCA_DEF_DATA */
+}
+
 static const struct nla_policy simple_policy[TCA_DEF_MAX + 1] = {
 	[TCA_DEF_PARMS]	= { .len = sizeof(struct tc_defact) },
 	[TCA_DEF_DATA]	= { .type = NLA_STRING, .len = SIMP_MAX_DATA },
@@ -204,6 +210,7 @@ static struct tc_action_ops act_simp_ops = {
 	.owner		=	THIS_MODULE,
 	.act		=	tcf_simp_act,
 	.dump		=	tcf_simp_dump,
+	.get_fill_size	=	tcf_simp_get_fill_size,
 	.cleanup	=	tcf_simp_release,
 	.init		=	tcf_simp_init,
 	.size		=	sizeof(struct tcf_defact),
diff --git a/net/sched/act_skbmod.c b/net/sched/act_skbmod.c
index 7579cf1e0ff37..09e9dcf582531 100644
--- a/net/sched/act_skbmod.c
+++ b/net/sched/act_skbmod.c
@@ -279,12 +279,21 @@ static int tcf_skbmod_dump(struct sk_buff *skb, struct tc_action *a,
 	return -1;
 }
 
+static size_t tcf_skbmod_get_fill_size(const struct tc_action *act)
+{
+	return nla_total_size(sizeof(struct tc_skbmod)) /* TCA_SKBMOD_PARMS */
+		+ nla_total_size(ETH_ALEN) /* TCA_SKBMOD_DMAC */
+		+ nla_total_size(ETH_ALEN) /* TCA_SKBMOD_SMAC */
+		+ nla_total_size(sizeof(u16)); /* TCA_SKBMOD_ETYPE */
+}
+
 static struct tc_action_ops act_skbmod_ops = {
 	.kind		=	"skbmod",
 	.id		=	TCA_ACT_SKBMOD,
 	.owner		=	THIS_MODULE,
 	.act		=	tcf_skbmod_act,
 	.dump		=	tcf_skbmod_dump,
+	.get_fill_size	=	tcf_skbmod_get_fill_size,
 	.init		=	tcf_skbmod_init,
 	.cleanup	=	tcf_skbmod_cleanup,
 	.size		=	sizeof(struct tcf_skbmod),
-- 
2.53.0

