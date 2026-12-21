Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873721;
	b=2RgR3J/POi8rf6UwBx9mk2dgtQqpAk9vuk0PBFYQ7VSOisltLO69klCRJ4fv+OSfHvJF
	 JdKegpTJn2WuqnMjJNalIeufQqWsp8DuxMxo7wiv70vJFjjt9psuBNWeMlSdoPPz/zx+z
	 qWsO5eLhPiLL6AoXjo0tz0IUKWPwCwheu9o9/eCfV6AwIpcKkaQ7P4Afwjb3Eh5CVdQEx
	 NSbayxCkQhAJIH/VIrE9UDTyLWhxyUTu8g8wtc5XPbfmI3VWXHzzEHuO0MnmC+ipNht1f
	 AqT358MbNgMo/yOMkchENj+X6UBc7LkZTO5jXbDYWF415mZuk8Qaco7VaENQyV5hzKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=h31gKrcxoTkr1rP7WMQCOEZjJm6PLviSZan7a583+iA=;
	b=e98aZVgiwcrCh9SKxquThwTDD+U35bsfsjT4IMmaLgXIAiITg0WL3HQLH4VuquXkQnCI
	 mDT8hcuGun43aRCoji1yljO+7opxCKtvPU5W7pLIbGEiDqb/kujITEDb7NqO1ai4qi14x
	 y9JLfKZ+NbBAO7tQdFO2bjsuU2If9CEGZ8dGKkMFmrDFtlYcfQRyzS1d+D97EYU1kjUsH
	 cIFra45ULVz/atDAOlK/gUUlLFM3G24OCAJe8FMqT0QcSsRVvyJm/FhN33SgX4zPs4B2h
	 n5j7UBxpTAC5Xgqw746RjVWnZwgL6dJYfdxp+7QmJrFuCU7kQdw2RvABXt82NC4Jvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk5QJNux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A256060AC570;
	Mon, 21 Dec 2026 17:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk5QJNux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2951F000DA;
	Mon, 21 Dec 2026 17:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873721;
	bh=h31gKrcxoTkr1rP7WMQCOEZjJm6PLviSZan7a583+iA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bk5QJNuxgfPsZ8BHNH7ri89nAU8l4LCBBmntnMZCJluQN6uiErBCMfZ88trueem8m
	 2YdDwscE4uOUpW4rqiBokbnWDypqn4O+dLGHSdTOckeJzMsTdLwgpUJFJ/o+op20iD
	 X9sxpMdjQlrT5287KmOYbMUaH2AtS/C2meDLrLH4W6GIemq/dBuzU89EdE3Rr2dlZs
	 1uosJbeBGh83PNe+2e3+89K32fg1oBGQ4eFeyIhBUoNNH+OJGKmSZxOGzxir+c23Pe
	 43l33dPK1d/086bNMgtCNzY14U5/5sWQ611XlMIjBI1+hcAzHNqbBWH4ZJBxmZSuoy
	 C2yA4p0QOYWTQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] netlink: specs: devlink: drop the stale port dump reply value
Date: Mon, 21 Dec 2026 11:53:20 -0500
Message-ID: <20261221171316.1184659-285-sashal@kernel.org>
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

[ Upstream commit b8ffb7e5b9a1b1ff27b2529b41573d0960df2968 ]

The bug the comment describes was fixed by
commit 61c43780e944 ("devlink: fix port dump cmd type") two years ago.
devlink_nl_port_get_dump_one() fills DEVLINK_CMD_PORT_NEW (7), not
DEVLINK_CMD_NEW (3) now.

Note that this change is likely a noop. _dictify_ops_directional()
picks the "do" section's value when an op has both "do" and "dump".

Link: https://patch.msgid.link/20260915161341.1053476-3-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b8ffb7e5b9a1` to the checked-out **v7.3.6** tree. Its
installable devlink specification explicitly says a port dump returns
command `3`. The local kernel sends `DEVLINK_CMD_PORT_NEW` (`7`), and
the specification already gives `7` as the shared reply ID. The
candidate deletes the contradictory line. Both versions passed schema
validation and produced byte-identical kernel and userspace C sources
and headers. The benefit is accuracy for readers of the published YAML,
with very low regression risk.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `netlink: specs: devlink`, action `drop`.
  The stated intent is to remove an obsolete reply value from the `port-
  get` dump specification.
- **1.2 Record:** The complete trailer list is `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>` and `Link:
  https://patch.msgid.link/20260915161341.1053476-3-kuba@kernel.org`.
  There are no other trailers. [Original submission](https://patch.msgid
  .link/20260915161341.1053476-3-kuba@kernel.org)
- **1.3 Record:** The body identifies `61c43780e944` as the earlier
  kernel fix and explains that YNL takes the reply ID from `do` when an
  operation supports both `do` and `dump`. It gives an elapsed time of
  two years, but names no affected release and reports no crash,
  reproducer, or failed port dump.
- **1.4 Record:** This is an explicit specification fix. The kernel
  behavior that made the old comment accurate had already changed. I
  found no hidden runtime fix in the candidate.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, zero additions, one deletion. The
  only file is `Documentation/netlink/specs/devlink.yaml`. No function
  changes.
- **2.2 Record:** Before the edit, `port-get.do.reply.value` is `7` and
  `port-get.dump.reply.value` explicitly says `3`. After the edit,
  `do.reply.value` supplies the shared ID. The dump reply retains its
  full attribute list. [Local
  YAML](./Documentation/netlink/specs/devlink.yaml)
- **2.3 Record:** The defect is a contradiction in a machine-readable
  protocol specification. The local directional-ID documentation says
  that `do` and `dump` share IDs and directs authors to put the value in
  `do`. Deleting the override follows that rule. [Directional ID
  rules](/home/sasha/linux-cve/Documentation/userspace-
  api/netlink/genetlink-legacy.rst:138)
- **2.4 Record:** The fix is minimal. I tested the exact deletion
  against the local schema, parser, and generators. All 57 parsed
  message-ID pairs matched before and after, including `port-get`
  request `5`, reply `7`. Both generated C sources and both headers
  matched byte for byte.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the `3` and its comment to
  `7199c86247e9`, which first appeared in v6.6. The line originally
  described the implementation correctly. It became stale when
  `61c43780e944` changed the dump handler from `DEVLINK_CMD_NEW` to
  `DEVLINK_CMD_PORT_NEW`, first present in v6.8-rc6.
- **3.2 Record:** The candidate has no `Fixes:` trailer. I followed the
  body reference instead. `git show` confirmed the one-line runtime
  correction, and `git merge-base --is-ancestor 61c43780e944 HEAD`
  succeeded. The local handler still uses the corrected command. [Dump
  handler](/home/sasha/linux-cve/net/devlink/port.c:628)
- **3.3 Record:** File history shows later changes to nested devlink
  attributes and network namespace IDs. `78a2f5e6c15d` fixed the
  separate port-*creation* reply. None removed the stale port-*dump*
  value.
- **3.4 Record:** `MAINTAINERS` lists Jakub Kicinski for both general
  networking and YAML Netlink. His nearby commits include the devlink
  reload-limit enum correction and other devlink specification work.
  [YNL maintainers](/home/sasha/linux-cve/MAINTAINERS:30079)
- **3.5 Record:** The immediately preceding series patch,
  `6c53effab88d`, changes reload-limit metadata. The candidate applies
  and passes the local checks independently. Its relevant prerequisite
  is the corrected port-dump behavior, which is present in `HEAD`.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the submission by patch ID. The first
  submission was patch 2/8 on September 10, 2026. The matching revision
  was patch 2/9 on September 15. Its revision note says the patch was
  unchanged. The recovered threads contain no objection, review tag, or
  stable nomination directed at this patch. [v1](https://patch.msgid.lin
  k/20260910200312.2665792-3-kuba@kernel.org) · [v2](https://patch.msgid
  .link/20260915161341.1053476-3-kuba@kernel.org)
- **4.2 Record:** `b4 dig -w` and the message headers confirm that
  `netdev`, devlink maintainer Jiri Pirko, and YNL maintainer Donald
  Hunter were among the recipients. The commit records Jakub’s sign-off.
  Recipient status alone does not establish independent review.
- **4.3 Record:** The `Link:` identifies the patch submission. Neither
  submission contains a separate bug report, a reporter count, or an
  example of a client failing on this YAML entry.
- **4.4 Record:** The v2 cover letter groups nine devlink changes. The
  neighboring patches address reload limits, nested attributes, policy
  generation, and validation. The isolated application and generator
  tests establish that this deletion can stand alone. [Series cover lett
  er](https://patch.msgid.link/20260915161341.1053476-1-kuba@kernel.org)
- **4.5 Record:** The locally indexed stable mail had zero exact-subject
  matches for this candidate and two February 2024 postings for the
  earlier runtime fix. Direct stable-archive searches returned HTTP 403,
  so wider stable discussion remains unverified. [Earlier runtime-fix po
  sting](https://lore.kernel.org/stable/20240227131634.663948444@linuxfo
  undation.org/)

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The relevant
  existing functions are `SpecFamily._dictify_ops_directional()` for
  interpreting the YAML and `devlink_nl_port_get_dump_one()` for
  constructing the reply.
- **5.2 Record:** `SpecFamily.resolve()` selects the directional parser
  for this specification. On the kernel side, the `DEVLINK_CMD_PORT_GET`
  dump entry selects `devlink_nl_port_get_dumpit()`, which passes
  `devlink_nl_port_get_dump_one()` to `devlink_nl_dumpit()`. [Parser
  dispatch](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/nlspec.py:630)
  · [Kernel operation table](/home/sasha/linux-
  cve/net/devlink/netlink_gen.c:730)
- **5.3 Record:** The parser reads `do.reply.value` and passes the
  resulting ID to `new_operation()`. The dump handler passes
  `DEVLINK_CMD_PORT_NEW` to `devlink_nl_port_fill()`, which passes that
  command to `genlmsg_put()` for the message header. The UAPI enum gives
  `DEVLINK_CMD_NEW` value `3` and `DEVLINK_CMD_PORT_NEW` value `7`.
  [Parser](/home/sasha/linux-cve/tools/net/ynl/pyynl/lib/nlspec.py:570)
  · [Header construction](/home/sasha/linux-cve/net/devlink/port.c:497)
  · [UAPI enum](/home/sasha/linux-cve/include/uapi/linux/devlink.h:26)
- **5.4 Record:** A userspace Generic Netlink port-dump request can
  reach this handler. The dump operation carries `GENL_CMD_CAP_DUMP`
  with no administrative-permission flag. For each returned port, the
  existing handler supplies command `7`. [Permission checks and
  dispatch](/home/sasha/linux-cve/net/netlink/genetlink.c:1177)
- **5.5 Record:** The single-port `doit` handler also supplies
  `DEVLINK_CMD_PORT_NEW`. The neighboring `rate-get` and `linecard-get`
  YAML operations share reply definitions across `do` and `dump`. The
  obsolete “port dump returns” comment occurs once in the devlink
  specification. [Single-port reply](/home/sasha/linux-
  cve/net/devlink/port.c:607) · [Sibling
  specification](/home/sasha/linux-
  cve/Documentation/netlink/specs/devlink.yaml:2347)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`, consistent with the Makefile. This checkout contains
  both the stale YAML line and the runtime correction that makes it
  wrong. [Local stale entry](/home/sasha/linux-
  cve/Documentation/netlink/specs/devlink.yaml:1441)
- **6.2 Record:** `git apply --check --verbose` succeeded. The hunk
  located its context with a 37-line offset and required no edits. I
  applied the patch to a temporary copy of the `HEAD` specification for
  testing.
- **6.3 Record:** The local history contains the runtime fix and the
  separate port-creation fix. Inspection of `HEAD` confirms that the
  specification still explicitly advertises dump reply `3`.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** under the requested classification. This
  is the devlink networking management interface. The affected artifact
  is also distributed separately from the kernel binary: YNL’s `install-
  specs` target installs the raw YAML files. [Installation
  rule](/home/sasha/linux-cve/tools/net/ynl/generated/Makefile:77)
- **7.2 Record:** The local 20-commit `net/devlink/` history shows
  active development, including port attributes, rate management, and
  reference-leak fixes. Blame and release ancestry establish the age of
  this specific discrepancy.

### Phase 8 — Impact and risk

- **8.1 Record:** The directly affected audience is people reading the
  source or installed devlink YAML to determine the reply command.
  Kernel port enumeration itself is specific to `CONFIG_NET_DEVLINK` and
  visible devlink ports. [Build selection](/home/sasha/linux-
  cve/net/Makefile:26)
- **8.2 Record:** The discrepancy is visible whenever someone consults
  the raw `port-get.dump.reply` declaration. It requires no race,
  unusual state, or privilege to read. Although the dump operation is
  available without an administrative flag, the local kernel and tested
  YNL code already agree on `7`.
- **8.3 Record:** **LOW severity.** The verified failure is incorrect
  protocol information in the distributed YAML. I found no concrete
  third-party client failure. Generated reference text also matched
  before and after once source-line annotations were excluded.
- **8.4 Record:** **Modest benefit, very low risk.** The patch removes a
  specific, demonstrably false command ID from a published interface
  description. The exact backport passed validation without changing the
  command map or generated C code.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting is the local spec/kernel
  contradiction, the documented shared-ID rule, clean application, and
  identical generated code. The limiting consideration is impact: the
  bundled parser already handles the operation correctly. Third-party
  failures, the number of affected readers, and exhaustive stable-list
  history remain unverified and do not drive the decision.
- **9.2 Record:** Stable criteria applied to this checkout:

  | Criterion | Result | Evidence |
  |---|---|---|
  | 1. Obviously correct and tested | PASS | Matches the kernel and
  directional-ID rule. Both schema and generation tests passed. |
  | 2. Fixes a real user-facing bug | PASS | The installable raw
  specification explicitly gives the wrong wire command. |
  | 3. Fixes an important runtime issue | FAIL | Low-severity
  documentation defect. No runtime failure established. |
  | 4. Small and contained | PASS | One deleted line in one YAML file. |
  | 5. No new feature or API | PASS | The wire command, attributes, and
  generated interfaces are preserved. |
  | 6. Applies to this tree | PASS | Exact patch applied to the v7.3.6
  specification without adjustment. |

- **9.3 Record:** The requested **documentation correction** exception
  applies. The checkout’s stable rules also distinguish changes with a
  user benefit from trivial edits. Correcting an explicit protocol
  number gives readers a concrete benefit. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)
- **9.4 Record:** Include the one-line correction in this tree. The
  stale declaration is present, the kernel behavior supporting its
  removal is present, and the patch works independently.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited history and read the
full commit with `git show`. Confirmed author, body, reference, and both
trailers. |
| 2 | Inspected the complete hunk and `--numstat`. Confirmed `+0/−1`,
retained reply attributes, and the shared-ID rule in the local
documentation. |
| 3 | Blamed the affected lines in `HEAD` and the candidate parent.
Inspected both historical commits, checked release-tag and `HEAD`
ancestry, and ran path-limited file, subject, and author histories.
Checked maintainer roles against `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, and retrieved v1 with `b4
mbox`. The installed `b4` requires separate `-a` and `-w` invocations.
Read the 15-message v1 and 21-message v2 mailboxes, including headers,
revision notes, cover letter, and replies. Some `b4` lookups returned
503, but both mailboxes were recovered. Direct archive requests returned
403, including a retry outside the sandbox. A web search returned no
results. A separate subject search of the local stable-mail index found
the two earlier runtime-fix postings. |
| 5 | Semcode was unavailable. Traced parser dispatch, operation
registration, permission checks, dump callbacks, message-header
construction, and enum values directly in source. Compared sibling
handlers and specifications. |
| 6 | Checked `git describe HEAD`, the Makefile version, target-file
history, and the actual YAML in `HEAD`. Ran `git apply --check`, applied
the exact diff to a temporary copy, and verified the checkout’s target
file remained untouched. |
| 7 | Read the devlink build selection, YNL installation rule,
maintainer entries, and the 20 most recent local subsystem commits. |
| 8 | Validated both specifications with the local `SpecFamily`.
Compared all 57 message-ID pairs, kernel and userspace generated `.c`
and `.h` files, and generated RST. The only RST differences were 126
source-line annotations shifting by one. No live hardware dump or third-
party client test was performed. |
| 9 | Checked the local stable rules against the verified scope,
applicability, and user benefit, and applied the documentation exception
specified in the request. |

**YES**

 Documentation/netlink/specs/devlink.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 7a7b6208c78ff..d61b6bf14a9c5 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -1459,7 +1459,6 @@ operations:
         request:
           attributes: *dev-id-attrs
         reply:
-          value: 3  # due to a bug, port dump returns DEVLINK_CMD_NEW
           attributes: *port-id-attrs
 
     -
-- 
2.53.0

