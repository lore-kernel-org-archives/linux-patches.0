Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874306;
	b=fULRLbcYXx4MzycxlbtyXfPvQzUqrBogd2tNpzVDtsUnGHV8eDLzigqNi125Kj/g4Ce/
	 cEYyuUbIoh743ZArzM8Ad96DzOHBAP9w1Zu/94iIq6gJVJlfVKvjp7DZ1raXvzolh4uOG
	 nns6/Ghb5WDXy5Lpb/diHlh8Fp8/j6jOctSAaeALroWEeuRtaCHgGn0QW/ML3pWy4qDTP
	 9pUGZxeUmnhI46E/CtRJuYmp91a2X/BCv3pcm7Nbd6tkY/AQm8DmYM4tUiw4vPRrl+lTW
	 70uEWSBSac/63jYNRrAXOQQBb5vK9t2iBo4TuKhw9NLt6Y3/aU9eAGc5X9uNvKwi8YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4/mBFMwwFJNqwraUZFiH0AcD/9U1pE5y7xlSTKsAzQE=;
	b=OW5AfAYM6UaVm1dayXIbvfKwfVlLW4lQMFZh7v7xuqz9jvFjI4kvBqzwjR7lgyY6K9xr
	 9cL0HSlPAvEmUvQoxuhTvXB06VWpAvb4W2X4hJjPWy/OQwqrWj6TJcl0IvB93I+sjl1cr
	 DxBjjhuXKAwNoDd17qeYE1JAclgK/iSgbCztN0UBi+VzQBk4Ltxb1UpO8jilofHwpOTtF
	 pcnNTBfADNhOYH3nHr4MkOeBrOT1cyeRUy0FBs67aJi+xxYBn2elSRPIohsE1SJEEqSHS
	 +f13IUxNix8cQKs/Xg0bs1mXh0WcDIRka8AxdNr8lcx2sDJmJ97bPu0/6Ma34LrKwZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnlqQywr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A25609B08D;
	Mon, 21 Dec 2026 17:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnlqQywr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABB901F00AEB;
	Mon, 21 Dec 2026 17:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874306;
	bh=4/mBFMwwFJNqwraUZFiH0AcD/9U1pE5y7xlSTKsAzQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MnlqQywrq8nMFiQNzZNudo5o72wTXg6BEZ44OK0pKjtTQ/JRd9E1Q/cltBTMcauTX
	 BtBny7edi9aZEqiqX+W6Io8f4tPJsHeBwbYMY7d9qpuX3uopFZ2ECgzBHrTG7xnKte
	 chNStBFYWwMtrURmze+dbWOwZk4geBYutQ33bOwJBU9Bh3xGEysA7sywyUCjr3DXdI
	 F9hY5STaIXnTDhbpxuxNIUhgT7aTS4GDlZ/FUL/itLQRwFar5FjxSfLns5UROBS4oz
	 Knfs1ewOZhVCEqSvkJ1QRYrJdmHdX91ag1GbAT9QhU1vZsExRpGnNXDJD98XXBioP6
	 JE+LTbeDyfMSw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	jiri@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] netlink: specs: devlink: complete the port function nest
Date: Mon, 21 Dec 2026 11:58:26 -0500
Message-ID: <20261221171316.1184659-591-sashal@kernel.org>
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

[ Upstream commit 4ced66fc97bf7f979f76256ee04a180f65261b7e ]

dl-port-function stops at caps, but the nest also carries
DEVLINK_PORT_FN_ATTR_DEVLINK (5) and DEVLINK_PORT_FN_ATTR_MAX_IO_EQS (6)
both put by devlink_nl_port_function_attrs_put() on every port-get
do and dump. YNL raises

  Space 'dl-port-function' has no attribute with value '6'

for any port reporting max_io_eqs or a nested devlink handle,
i.e. for mlx5 SFs and VFs.

Commit 5af3e3876d56 ("devlink: Support setting max_io_eqs") added the
uAPI value and the hand written policy but never touched the spec.

Add the missing attributes, subsequent commit reworks the code
to use the YNL-generated policy.

Link: https://patch.msgid.link/20260915161341.1053476-5-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4ced66fc97bf` to the checked-out Linux v7.3.6 tree.** I
reproduced both decoding failures with this checkout’s Python YNL
decoder. Before the patch, a port reply containing attribute 5 or 6
raised an exception. After applying the candidate to a temporary copy,
the same replies decoded as a peer devlink handle and `max-io-eqs: 32`.
All three files applied cleanly, both generated files matched the local
generator’s output byte for byte, and the generated C object compiled.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `netlink: specs: devlink:`. **Verb** `complete`.
The stated intent is to describe two existing attributes missing from
the port-function nest. |
| 1.2 | The complete trailers are `Link:
https://patch.msgid.link/20260915161341.1053476-5-kuba@kernel.org` and
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. There are no
reporter, tester, reviewer, acknowledgement, `Fixes:`, or stable Cc
trailers. |
| 1.3 | The author reports that YNL fails to decode port-get replies
carrying a peer handle or maximum I/O event-queue count. The body
identifies `5af3e3876d56` as the origin of the queue-count omission and
gives the exception for attribute 6. It names mlx5 subfunctions and
virtual functions, gives no affected release number, and describes the
policy rewrite as subsequent work. |
| 1.4 | This is a functional fix under a descriptive subject. An unknown
attribute aborts strict YNL decoding of the reply. I reproduced that
behavior separately for each attribute. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | `Documentation/netlink/specs/devlink.yaml` **+8/−0**,
`net/devlink/netlink_gen.c` **+10/−1**, `net/devlink/netlink_gen.h`
**+2/−1**. Total **+20/−2**. One spec and its two generated artifacts
change. No function body changes. |
| 2.2 | **YAML:** the list ending at `caps` gains `devlink` as a `dl-
nested-devlink` nest and `max-io-eqs` as `u32`. **C:** a peer-handle
policy is generated and the port-function policy gains entries for IDs 5
and 6. **Header:** the new policy is declared and the port-function
array bound grows to `DEVLINK_PORT_FN_ATTR_MAX_IO_EQS + 1`. |
| 2.3 | **Protocol-description mismatch.** The kernel’s UAPI and reply
formatter already support both fields. The old spec gives YNL no mapping
for either ID. The new entries supply the existing wire types at the
correct positions. |
| 2.4 | The fix is narrow and its correctness is directly testable. The
generated policy also participates in `port-set` request validation, so
there is a kernel-side effect. The local setter still performs its own
strict nested parse, omits the output-only peer field from its input
policy, and checks support before setting the queue count. Regression
risk is low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies `0b7a2721e36c` as introducing the peer-handle
UAPI and `f2f9dd164db0` as introducing the spec and generated policy
ending at `caps`. Both first appeared in v6.7, so the peer handle was
missing from the spec at its introduction. `5af3e3876d56` added the
queue-count field in v6.10. All three commits are ancestors of this
checkout. |
| 3.2 | There is no formal `Fixes:` trailer. I followed the body
reference anyway. `5af3e3876d56` added the UAPI enum entry, reply
emission, handwritten input policy, and setter support. Its diff did not
update `devlink.yaml`. The current local spec confirms the omission
persisted. |
| 3.3 | This was patch 4 in a series. The relevant preceding change
defined `dl-nested-devlink`, which is present locally through
`d9a8d1dc40a6`. The following change, `3ec610a6bb12`, converts the
setter to generated policy. The decoder test passed without that
conversion. |
| 3.4 | `MAINTAINERS` lists Jakub Kicinski as a general networking
maintainer and Jiri Pirko as the devlink maintainer. Path-limited author
history shows Kicinski also authored the initial partial devlink spec,
`74bf6477c18b`, and related spec corrections. |
| 3.5 | The reusable nested-handle type, both UAPI constants, and the
generated index-range validator exist in v7.3.6. Applying, regenerating,
and compiling the candidate independently confirmed that no additional
patch is needed here. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the patch ID. It found v1 **4/8** on September
10 and v2 **4/9** on September 15, 2026. The v2 submission records no
change to this patch. The automated review suggested origin tags for
stable tracking, a description for `max-io-eqs`, and noted the inherited
`netns-id` signedness issue. I found no NAK in either retrieved patch
discussion. [v1 submission](https://lore.kernel.org/netdev/2026091020031
2.2665792-5-kuba@kernel.org/) · [v2 submission](https://lore.kernel.org/
netdev/20260915161341.1053476-5-kuba@kernel.org/) · [v2 review](https://
lore.kernel.org/netdev/178958612108.22033.8567015919160539222@kernel.org
/) |
| 4.2 | `b4 dig -w` confirmed that netdev, Jiri Pirko, the networking
maintainers, Donald Hunter, and NVIDIA recipients were included. The
retrieved patch replies were automated. I found no independent human
review or test endorsement for this patch. |
| 4.3 | The commit link leads to the submission. An archive search for
the decoder error returned the patch discussions. I found no separate
user report or affected-user count. Local decoder testing independently
confirmed the symptom. |
| 4.4 | The cover letter and patches 3–5 establish the dependency
direction. Patch 3 supplies the nested-handle description. Patch 4 fixes
decoding. Patch 5 separates writable attributes and replaces the
handwritten setter policy. [Series cover letter](https://lore.kernel.org
/netdev/20260915161341.1053476-1-kuba@kernel.org/) · [Setter conversion]
(https://lore.kernel.org/netdev/20260915161341.1053476-6-
kuba@kernel.org/) |
| 4.5 | The v1 automated reviewer explicitly suggested tags so affected
stable trees would pick up the fix. Searches of the stable archive by
subject and by attribute names returned no matches. I found no separate
maintainer nomination or objection there. [v1 review](https://lore.kerne
l.org/netdev/178915747642.219967.2565421837062696358@kernel.org/) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The changed C objects are `devlink_dl_port_function_nl_policy`
and the new `devlink_dl_nested_devlink_nl_policy`. The validation
function visible in the diff context is untouched. |
| 5.2 | On input, `devlink_port_set_nl_policy` references the generated
port-function policy. On output, both `devlink_nl_port_get_doit()` and
the dump callback `devlink_nl_port_get_dump_one()` use
`devlink_nl_port_fill()`. The notification and port-creation reply paths
also reuse that formatter. |
| 5.3 | `devlink_nl_port_function_attrs_put()` calls
`devlink_port_fn_max_io_eqs_fill()`, which writes a `u32` when the
driver getter succeeds. It also calls
`devlink_rel_devlink_handle_put()`, which emits a nested handle when the
peer relation resolves. The formatter checks both on each fill. Their
presence in the reply is conditional. |
| 5.4 | A userspace `DEVLINK_CMD_PORT_GET` request reaches the single-
port or dump handler, then the common formatter. Neither GET operation
has an admin-permission flag. YNL decodes the returned attributes using
the operation’s attribute set and recursively enters `dl-port-function`.
An unprivileged reader with visibility of an affected port can encounter
the error. |
| 5.5 | The local spec already uses `dl-nested-devlink` for device-level
`nested-devlink` and for `parent-dev` replies. The candidate reuses that
representation. Its inherited `netns-id` is `u32`, while the kernel
emits it with `nla_put_s32()`. The author addressed the negative-
sentinel display issue separately in the series discussion. [Author’s re
sponse](https://lore.kernel.org/netdev/20260917182146.228f838f@kernel.or
g/) |

### Phase 6 — Applicability to the local tree

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The local UAPI defines IDs 5 and 6, the formatter emits them, and the
local spec stops at ID 4. [UAPI enum](/home/sasha/linux-
cve/include/uapi/linux/devlink.h:738) · [Port-function
spec](/home/sasha/linux-
cve/Documentation/netlink/specs/devlink.yaml:960) · [Reply
formatter](/home/sasha/linux-cve/net/devlink/port.c:453) |
| 6.2 | `git apply --check --verbose` passed for all three files. Only
the YAML hunk moved, by 13 lines. I applied the exact diff to a
temporary copy, regenerated the C and header with this checkout’s
generator, compared both byte for byte, and compiled `netlink_gen.o`. No
backport adjustments were necessary. |
| 6.3 | Related local fixes describe other nests. None adds either field
to `dl-port-function`. The unmodified local decoder raised the expected
exceptions for both IDs, ruling out an equivalent fix for this path. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** — devlink is a networking device-management
interface. The affected operation reads port information. The failure
affects clients decoding that information. |
| 7.2 | The last 20 path-limited `net/devlink/` commits include active
work on port attributes, resource reporting, rate management, and
reference leaks. Blame and the release ancestry checks establish the age
of this particular mismatch. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users run spec-driven YNL against devlink ports
exposing one of these fields. The mlx5 PF/VF and SF operation tables
both register the queue-count getter, and the mlx5 SF code establishes
peer devlink relations. The devlink subsystem is gated by
`CONFIG_NET_DEVLINK`. [mlx5 port operations](/home/sasha/linux-
cve/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c:132) ·
[SF peer registration](/home/sasha/linux-
cve/drivers/net/ethernet/mellanox/mlx5/core/sf/devlink.c:474) |
| 8.2 | The trigger is an ordinary GET or dump containing either field,
decoded with unknown attributes treated as errors. It is deterministic
for that payload. Device capabilities and peer registration determine
which fields appear. YNL’s permissive mode can instead return an
`UnknownAttr` entry. [YNL decoder](/home/sasha/linux-
cve/tools/net/ynl/pyynl/lib/ynl.py:1045) |
| 8.3 | **MEDIUM** — one valid field can abort the port query or dump in
userspace. The observed failure was a decoder exception. The
investigation found no kernel crash, corruption, or security impact. |
| 8.4 | **Benefit is high for affected tooling; regression risk is
low.** The change restores a routine management operation, matches the
existing wire format, and passes focused before-and-after tests. The
principal risk is the enlarged request-validation policy. The
handwritten setter continues to enforce the writable subset. [Generated
request policy](/home/sasha/linux-cve/net/devlink/netlink_gen.c:93) ·
[Setter validation](/home/sasha/linux-cve/net/devlink/port.c:781) |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the reproduced user-
visible failure, matching on-wire types, available prerequisite, clean
application, exact regeneration, and successful object build. The
limiting factors are the hardware-dependent reach, the change to
generated input validation, and the inherited namespace-ID signedness
issue. I tested representative encoded replies offline. Live mlx5
behavior and the number of affected installations remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The local decoder failed before
and returned the expected values after. Generated artifacts matched and
the C object compiled. |
| Fixes a real user-visible bug | PASS | A valid peer handle or queue
count independently caused a strict YNL read to fail. |
| Important issue | PASS | Loss of a normal port-management query or
dump qualifies as a functional failure under the local stable rules.
Severity is medium. |
| Small and contained | PASS | 20 additions and 2 deletions across one
spec and its generated C and header. |
| No new feature or API | PASS | Both UAPI values, their wire types, and
the kernel emitters predate the candidate. |
| Applies to this tree | PASS | Exact patch applied to v7.3.6 with a
YAML line offset only. |

**9.3 Record:** The documentation/specification correction category
applies. The machine-readable spec also drives executable decoding and
kernel policy generation, so the functional tests matter.

**9.4 Record:** The candidate fixes the demonstrated failure on this
checkout as a standalone backport.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified HEAD with `git describe`, `git rev-parse`, and the
Makefile version fields. Located the candidate by path-limited subject
search and read its complete commit object and trailers. The matching
project directory had no memory index. |
| 2 | Read the full candidate diff and `--numstat`, then checked each
schema field, array bound, and policy entry against the local UAPI and
handwritten setter. |
| 3 | Ran line-limited blame on the YAML, generated C/header, and UAPI
enum. Inspected `0b7a2721e36c`, `f2f9dd164db0`, `5af3e3876d56`, the
local nested-handle prerequisite, and the subsequent setter conversion.
Used `merge-base --is-ancestor` for release boundaries and local
presence. Checked file and author history and `MAINTAINERS`. |
| 4 | The initial `b4` lookup received HTTP 503; the retry matched the
patch ID. Ran `b4 dig -a`, `-w`, and `-m` separately after the tool
rejected combining them. Read both revisions’ replies and the v2 series
mailbox. Direct web requests failed, including HTTP 403 on the stable
archive. Public-inbox mailbox searches retrieved the netdev discussions
and returned no matches for the two stable queries. |
| 5 | Semcode was unavailable. Used symbol searches and direct source
reads to trace GET, dump, notifications, port creation, setters, mlx5
callbacks, peer-handle encoding, Generic Netlink permissions, and YNL
reply decoding. Checked sibling nests and the signed namespace-ID
emitter. |
| 6 | Checked relevant tracked files against HEAD. Ran a dry
application, applied the candidate under `/tmp`, validated the spec,
regenerated and compared both generated artifacts, and built the patched
x86-64 object. The reviewed checkout files remained clean. |
| 7 | Checked subsystem ownership, Kbuild gating, and the 20 most recent
devlink commits. |
| 8 | Fed the local decoder two encoded port-function replies
independently. Before the patch, IDs 5 and 6 each raised the unknown-
attribute exception. Afterward, ID 5 yielded the expected bus/device
handle and ID 6 yielded `32`. Checked strict and permissive handling in
source. No live hardware or full-kernel runtime test was performed. |
| 9 | Checked the findings against the checkout’s stable rules and
confirmed upstream ancestry. The decision rests on the local failure,
fix, and applicability tests. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |

**YES**

 Documentation/netlink/specs/devlink.yaml |  8 ++++++++
 net/devlink/netlink_gen.c                | 11 ++++++++++-
 net/devlink/netlink_gen.h                |  3 ++-
 3 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 5a01304ef9715..7a7b6208c78ff 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -992,6 +992,14 @@ attribute-sets:
         type: bitfield32
         enum: port-fn-attr-cap
         enum-as-flags: true
+      -
+        name: devlink
+        type: nest
+        nested-attributes: dl-nested-devlink
+        doc: Handle of the peer devlink instance instantiated for this function.
+      -
+        name: max-io-eqs
+        type: u32
 
   -
     name: dl-dpipe-tables
diff --git a/net/devlink/netlink_gen.c b/net/devlink/netlink_gen.c
index 30f01901b5877..17d1edcdb935e 100644
--- a/net/devlink/netlink_gen.c
+++ b/net/devlink/netlink_gen.c
@@ -46,17 +46,26 @@ devlink_attr_param_type_validate(const struct nlattr *attr,
 }
 
 /* Common nested types */
+const struct nla_policy devlink_dl_nested_devlink_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
+	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
+	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
+	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
+	[DEVLINK_ATTR_NETNS_ID] = { .type = NLA_U32, },
+};
+
 const struct nla_policy devlink_dl_parent_dev_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
 	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
 	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
 };
 
-const struct nla_policy devlink_dl_port_function_nl_policy[DEVLINK_PORT_FN_ATTR_CAPS + 1] = {
+const struct nla_policy devlink_dl_port_function_nl_policy[DEVLINK_PORT_FN_ATTR_MAX_IO_EQS + 1] = {
 	[DEVLINK_PORT_FUNCTION_ATTR_HW_ADDR] = { .type = NLA_BINARY, },
 	[DEVLINK_PORT_FN_ATTR_STATE] = NLA_POLICY_MAX(NLA_U8, 1),
 	[DEVLINK_PORT_FN_ATTR_OPSTATE] = NLA_POLICY_MAX(NLA_U8, 1),
 	[DEVLINK_PORT_FN_ATTR_CAPS] = NLA_POLICY_BITFIELD32(15),
+	[DEVLINK_PORT_FN_ATTR_DEVLINK] = NLA_POLICY_NESTED(devlink_dl_nested_devlink_nl_policy),
+	[DEVLINK_PORT_FN_ATTR_MAX_IO_EQS] = { .type = NLA_U32, },
 };
 
 const struct nla_policy devlink_dl_rate_tc_bws_nl_policy[DEVLINK_RATE_TC_ATTR_BW + 1] = {
diff --git a/net/devlink/netlink_gen.h b/net/devlink/netlink_gen.h
index a70e0e4769aa5..75572a9a23f6f 100644
--- a/net/devlink/netlink_gen.h
+++ b/net/devlink/netlink_gen.h
@@ -13,8 +13,9 @@
 #include <uapi/linux/devlink.h>
 
 /* Common nested types */
+extern const struct nla_policy devlink_dl_nested_devlink_nl_policy[DEVLINK_ATTR_INDEX + 1];
 extern const struct nla_policy devlink_dl_parent_dev_nl_policy[DEVLINK_ATTR_INDEX + 1];
-extern const struct nla_policy devlink_dl_port_function_nl_policy[DEVLINK_PORT_FN_ATTR_CAPS + 1];
+extern const struct nla_policy devlink_dl_port_function_nl_policy[DEVLINK_PORT_FN_ATTR_MAX_IO_EQS + 1];
 extern const struct nla_policy devlink_dl_rate_tc_bws_nl_policy[DEVLINK_RATE_TC_ATTR_BW + 1];
 extern const struct nla_policy devlink_dl_selftest_id_nl_policy[DEVLINK_ATTR_SELFTEST_ID_FLASH + 1];
 
-- 
2.53.0

