Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873283;
	b=Iba1oPCmNTgJqdqBX+hfOxxiKwMajlQP19YPA5O0pAOS38/CtvTrhTeJL7ddGBa28H0S
	 TWA25dWEXtCeTtGL9rNnNs37bOGHJy+Qf+fse2+35HQVPF99KOPo0HvSMoVTw2ZXP1vfL
	 AyycZ3y/DTwkKm1tRgxPz8WusFK0np08uNSC8b1EZLCS1J67QMQwm7qpIlJristNIjBJT
	 Roouf+cnFXrO60U39XxdLSiMbQzxFI69BhkKXPW37/gykiYR/gTiOdQaCpHV5Gu/T5oM2
	 ovBFvc3sllzb1KzWEqwAH1q8EAryW64flsr1r7jbvPa9oIE8gSXovrynG6MqNjsHKuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JruWmeb/NPLVVS86c2jwn9vzOCVVOdxGoNMe4M4NHY8=;
	b=nyxWqMDYk6QPJbvhRTUPUq32uIAJ7tVPxGJFcvlLMk9hOrU4NPHNHffni8ZLdc3DdgDV
	 +XCmNAS1oc0dmWDKYwj2kFUuI7oN8SUtN8F6njfHWabwLixdAewOe/2bQooVvRyULaOWO
	 /CndVftcf9D0VOXhNi9DIQDazzQRI05yP+k1QvWP4+iTkl/uJ4Qanvpq3IWMTVOig/gCE
	 txILu5dHC/N3O0TaFJfnbnfoCkubtjNb5ynaqu5/bCg7rqMZh6SgZOWVVXaytzZMidgGN
	 HSNimZGeotrb+6a4yy00Cv8ay1Iq5LqqK0Oib7qprvsE34e24Dq/Ws9W+q0NuxBS3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy79nXVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDB0606A689;
	Mon, 21 Dec 2026 17:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy79nXVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D679E1F000D9;
	Mon, 21 Dec 2026 17:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873282;
	bh=JruWmeb/NPLVVS86c2jwn9vzOCVVOdxGoNMe4M4NHY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oy79nXVFZ30OaedEcjzz6Yl66LBiTReuedbdkI+F3Wu3miCbEm2tN4hUMQ0VRF/bj
	 JgQAN3Q71OAvjvx0v7waw9CpX/qSxDoKgTaUlVupzZB4j6rj9wtwO9lsMQ53H9wJHR
	 jCWCFxIuitT7AC/EIIDKufkynh/UfcKwvZ77K0kHxB4fULkxeqLDr39lcpnmvptIRu
	 86xs7N+sCnPvwHzCYTatBdCc+NtGUUsSxVYEkfMht5ViDm0+dpftJR86M48k+AYivf
	 YtdqB/ZlopyRLysS2MC+UL/A3zWDsg4kYYvanqwNEhVw/jTks3EJtF/VGPYP9xZLRs
	 fgVenybsvnfzA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] netlink: specs: dpll: add clock-quality-level to the device-get reply
Date: Mon, 21 Dec 2026 11:49:21 -0500
Message-ID: <20261221171316.1184659-46-sashal@kernel.org>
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

[ Upstream commit 0274de8b9fdc0d880b041588c9f08eccaadd4ca9 ]

dpll_device_get_one() calls dpll_msg_add_clock_quality_level(), which
puts DPLL_A_CLOCK_QUALITY_LEVEL into every device-get reply, dump entry
and device-*-ntf of a device whose driver implements
clock_quality_level_get() - mlx5 does. The &dev-attrs anchor lists 12
attributes and not this one, so struct dpll_device_get_rsp has no field
for it, dpll_device_get_rsp_parse() drops it and dpll.rst does not
document it.

The attribute itself is correctly declared in the dpll attribute set,
only the reply list was missing an entry. Missing since commit
a1afb959add1 ("dpll: add clock quality level attribute and op").

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Link: https://patch.msgid.link/20260904191023.3869690-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0274de8b9fdc` to the checked-out v7.3.6 tree.** Its DPLL
code already sends clock-quality values, but its generated YNL C parser
silently discards them. I compiled the parser before and after the one-
line change and gave both versions the same replies. The original parser
produced identical results for zero, one, and two quality values. The
corrected parser recovered the exact count and values in every case.
Regenerating the kernel-side files and UAPI header produced byte-
identical output.

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `netlink: specs: dpll` and the action
  is `add`. The subject describes adding `clock-quality-level` to the
  specification of a `device-get` reply.
- **1.2 Record:** The complete trailers are `Reviewed-by: Vadim
  Fedorenko <vadim.fedorenko@linux.dev>`, `Link:
  https://patch.msgid.link/20260904191023.3869690-2-kuba@kernel.org`,
  and `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The message
  names the introducing commit in prose. It has no `Reported-by`,
  `Tested-by`, `Acked-by`, `Fixes`, or stable `Cc` trailer.
- **1.3 Record:** The author identifies two symptoms. The generated C
  response has no field for clock quality, and the generated operation
  documentation omits it from the reply lists. The stated cause is that
  `a1afb959add1` defined the attribute and implemented its transmission
  without adding it to `&dev-attrs`. The message gives no release
  number, crash trace, or field report. [Original submission](https://pa
  tch.msgid.link/20260904191023.3869690-2-kuba@kernel.org)
- **1.4 Record:** This is a functional fix despite the verb *add*. The
  missing schema entry determines which values a generated client can
  read. The before-and-after parser test confirmed the consequence.

## Phase 2 — Diff analysis

- **2.1 Record:** `Documentation/netlink/specs/dpll.yaml` changes by
  **+1/−0** in one hunk. No hand-written function changes. [Local reply
  specification](/home/sasha/linux-
  cve/Documentation/netlink/specs/dpll.yaml:627)
- **2.2 Record:** The hunk adds the existing attribute to the shared
  `device-get` reply list, taking it from 12 attributes to 13. The dump
  aliases that list. Device create, delete, and change notifications all
  reference `device-get`. These are normal reporting paths.
- **2.3 Record:** The bug is a mismatch between the Netlink producer and
  its machine-readable specification. The attribute already has a
  repeatable `u32` declaration. Including it in the reply makes the C
  generator emit a value array, a count, parsing code, and corresponding
  cleanup. [Local attribute declaration](/home/sasha/linux-
  cve/Documentation/netlink/specs/dpll.yaml:351)
- **2.4 Record:** The fix is surgical and preserves the optional,
  repeatable semantics. I verified the absent-value case as well as one
  and two values. The compatibility consideration is the changed layout
  of the generated userspace response structure. Consumers using it
  should build against matching generated headers and code.

## Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the quality-level declaration
  to Jiri Pirko’s `a1afb959add1`. The reply anchor predates it in
  `3badff3a25d8`. The introducing diff confirms that it added the
  declaration and encoder but omitted the reply entry. Release-tag
  ancestry places the introduction in **v6.13**, already present at
  v6.13-rc1.
- **3.2 Record:** There is no formal `Fixes` trailer. I followed the
  prose reference instead and verified that `a1afb959add1` is an
  ancestor of local `HEAD`. An intervening fix, `70d99623d5c11`,
  corrected the producer’s bitmap bound so it could report the highest
  quality level. Its diff leaves the reply schema untouched.
- **3.3 Record:** The last 20 changes to the YAML include
  `520ad9e96937e`, which fixed the same kind of omission for `module-
  name` and `clock-id` in `pin-get`. Later device and pin attribute
  changes left this omission in place. The candidate was submitted first
  in a four-patch series.
- **3.4 Record:** `MAINTAINERS` lists Jakub Kicinski as a YNL and
  general networking maintainer. Path-limited author history also shows
  other Netlink specification corrections, including closely timed `fou`
  and `handshake` changes. [YNL maintainers](/home/sasha/linux-
  cve/MAINTAINERS:30079)
- **3.5 Record:** The existing declaration, UAPI identifier, driver
  callback, encoder, and reply anchor supply all prerequisites. Applying
  and testing patch 1 alone succeeded.

## Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search found only v1, dated September 4, 2026. Vadim Fedorenko
  reviewed patch 1. An automated review suggested a machine-readable
  `Fixes` trailer and flagged a separate omission in the hand-written
  driver guide. I found no NAK or explicit human stable nomination in
  the retrieved thread. [Maintainer review](https://lore.kernel.org/netd
  ev/65027d83-47e0-4ed6-828d-24c4ede4e7ab@linux.dev/) · [Automated revie
  w](https://lore.kernel.org/netdev/178885158293.219967.4041020024393917
  089@kernel.org/)
- **4.2 Record:** `b4 dig -w` confirmed delivery to `netdev`, all three
  listed DPLL maintainers, DPLL reviewer Ivan Vecera, and YNL co-
  maintainer Donald Hunter. Fedorenko supplied the review recorded on
  the commit. [DPLL maintainers](/home/sasha/linux-cve/MAINTAINERS:7914)
- **4.3 Record:** The commit link leads to the patch submission. The
  cover letter says the author found the issue during a specification
  audit. I could not establish a separate field report or a count of
  affected users. [Series cover letter](https://lore.kernel.org/netdev/2
  0260904191023.3869690-1-kuba@kernel.org/)
- **4.4 Record:** Patches 2–4 address `pin-set` request attributes,
  `pin-get` dump filtering, and `MAINTAINERS`. None supplies code or
  schema needed by patch 1. [Series contents](https://lore.kernel.org/ne
  tdev/20260904191023.3869690-1-kuba@kernel.org/)
- **4.5 Record:** Searches of the stable archive by exact subject and by
  `clock-quality-level` plus `device-get` returned no match. A control
  search located the separate bitmap fix. I found no stable-specific
  rationale for or against this schema correction.

## Phase 5 — Code semantics

- **5.1 Record:** The YAML changes generated
  `dpll_device_get_rsp_parse()` and the generated single-response, list,
  and notification cleanup functions. The relevant kernel producer is
  `dpll_device_get_one()`. [Kernel producer](/home/sasha/linux-
  cve/drivers/dpll/dpll_netlink.c:788)
- **5.2 Record:** The producer has three direct callers:
  `dpll_nl_device_get_doit()`, `dpll_nl_device_get_dumpit()`, and
  `dpll_device_event_send()`. The event sender serves create, delete,
  and change notifications. On the receiving side, the generated single-
  get, dump, and all three notification handlers use the same response
  parser. [Event sender](/home/sasha/linux-
  cve/drivers/dpll/dpll_netlink.c:830)
- **5.3 Record:** `dpll_device_get_one()` calls
  `dpll_msg_add_clock_quality_level()`. That helper skips an absent
  callback, propagates a callback error, and emits one
  `DPLL_A_CLOCK_QUALITY_LEVEL` per set bit. The mlx5 callback reads
  firmware clock status and sets a bit for a recognized quality level.
  This qualifies the wording “every reply” in the commit message: a
  value is emitted when the callback succeeds and supplies a set bit.
  [Encoder](/home/sasha/linux-cve/drivers/dpll/dpll_netlink.c:268) ·
  [mlx5 callback](/home/sasha/linux-
  cve/drivers/net/ethernet/mellanox/mlx5/core/dpll.c:200)
- **5.4 Record:** A userspace `DPLL_CMD_DEVICE_GET` request reaches the
  single-get or dump handler and then the common producer. Both request
  forms require `CAP_NET_ADMIN`. Notifications also reach userspace
  through the `monitor` multicast group, which has no capability flag.
  [DPLL operation registration](/home/sasha/linux-
  cve/drivers/dpll/dpll_nl.c:103) · [Generic Netlink permission
  check](/home/sasha/linux-cve/net/netlink/genetlink.c:1182) · [Monitor
  group](/home/sasha/linux-cve/drivers/dpll/dpll_nl.c:161)
- **5.5 Record:** `mode-supported` is an existing repeatable `u32` on
  the same reply and uses the same generated count-and-array pattern.
  The earlier `pin-get` correction provides a second local example of a
  reply-list omission affecting generated clients.

## Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The top-level Makefile agrees. The local encoder sends
  the attribute and the local reply list omits it. [Kernel
  version](/home/sasha/linux-cve/Makefile:2) · [Reply
  list](/home/sasha/linux-cve/Documentation/netlink/specs/dpll.yaml:627)
- **6.2 Record:** **Clean apply.** The local YAML blob matches the
  upstream preimage, `cdc8c7b456df8`. `git apply --check` passed.
  Applying the patch to a temporary copy produced the exact upstream
  postimage, `64a45088c0273`. No adjustment is needed.
- **6.3 Record:** Neither the bitmap correction nor the analogous `pin-
  get` correction repairs this reply. Generating and running the
  unpatched v7.3.6 parser confirmed that the omission still has a user-
  visible effect.

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, with a hardware-specific audience. This
  is the DPLL clock-monitoring interface exposed through Generic
  Netlink. The local mlx5 driver supplies a concrete consumer-facing
  path on supported ConnectX hardware. [mlx5 DPLL
  configuration](/home/sasha/linux-
  cve/drivers/net/ethernet/mellanox/mlx5/core/Kconfig:203)
- **7.2 Record:** The subsystem is active. The last 20 local
  `drivers/dpll/` commits include device-driver fixes, reference-pin
  handling changes, and DPLL core work. Blame independently dates this
  specific omission to the original quality-level implementation.

## Phase 8 — Impact and risk

- **8.1 Record:** Affected users are consumers of the generated DPLL C
  bindings that need clock quality from a reporting device, including
  supported mlx5 configurations. Readers of the generated `device-get`
  documentation also see an incomplete reply list.
- **8.2 Record:** The loss is deterministic whenever a message contains
  a quality value and the old generated parser decodes it. Direct get
  and dump require administrative capability. An unprivileged monitor
  can encounter the same omission when it receives a device event. The
  frequency of such events in deployments is unverified.
- **8.3 Record:** **MEDIUM severity.** A management client silently
  loses hardware status that the kernel supplied. In the test, a reply
  carrying two distinct quality values was indistinguishable from a
  reply carrying none, even though the device ID decoded correctly. The
  demonstrated failure is loss of monitoring information.
- **8.4 Record:** **Meaningful benefit for affected users, low backport
  risk.** One schema line restores that information across five message
  forms. The generated kernel operation tables and UAPI header are byte-
  identical before and after. Userspace consumers obtain the fix when
  they regenerate and rebuild their bindings.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the reproduced
  client-visible loss, a concrete hardware producer, maintainer review,
  exact preimage match, successful parser tests, and identical kernel
  output. Weighing against it are the limited affected population and
  the generated C layout change. Live-hardware behavior, deployment
  counts, and any separately reported field incident remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Compiled both parsers and
  tested zero, one, and two valid quality values. |
  | Fixes a real user-visible bug | PASS | The old parser silently
  discarded values present in the reply. |
  | Important issue | PASS | Deterministic loss of device-monitoring
  information, assessed as medium severity. |
  | Small and contained | PASS | One insertion in one YAML reply list. |
  | No new feature or kernel API | PASS | The driver, wire attribute,
  and UAPI identifier already exist. |
  | Applies to the local tree | PASS | Clean apply and exact upstream
  postimage on v7.3.6. |

- **9.3 Record:** The documentation/specification correction exception
  applies. The verified improvement to generated clients also gives the
  change standalone functional value.
- **9.4 Record:** Backport this commit independently to the checked-out
  tree. Its benefit is directly testable, and the other three patches
  are unnecessary for this fix.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master` using a path-limited
search. Read the full commit body and trailers and matched them against
the submission. |
| 2 | Inspected `git show --numstat` and the complete hunk. Parsed both
YAML files, confirmed 12 versus 13 reply attributes, verified the dump
alias, and resolved the three notification references. |
| 3 | Ran line-limited blame, inspected the introducing and intervening
diffs, checked ancestry against `HEAD` and release tags, and read path-
limited file, subsystem, and author histories. Checked author and
reviewer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 12-message thread,
including the maintainer and automated reviews. Direct web fetches were
inaccessible or returned HTTP 403. The b4 archive backend supplied the
thread and stable-list searches. The stable searches returned the
archive’s no-match 404, and the control query found the distinct bitmap
correction. |
| 5 | No semcode tool was available. Searched and read the local
operation registrations, producer, callback, event sender, capability
checks, and generated parser registrations. Compared the sibling `mode-
supported` handling and inspected all three generated cleanup paths. |
| 6 | Checked `git describe HEAD`, the Makefile, blob identities,
ancestry, and `git apply --check`. Applied the diff only in a temporary
copy and verified its hash. Corrected an initial temporary path-strip
error and supplied the kernel-root layout required by the generator. The
checkout’s YAML remained unchanged. |
| 7 | Read the DPLL and mlx5 Kconfig entries and inspected the last 20
commits under `drivers/dpll/`. |
| 8 | Regenerated the userspace header, C source, RST, kernel source and
header, and UAPI header. Compared outputs byte-for-byte. Compiled both
parsers with AddressSanitizer. An initial test message omitted YNL’s
buffer-capacity initialization. After correcting the fixture and
asserting the encoded message lengths, all six parser cases passed with
the results reported above. No live-hardware test was performed. |
| 9 | Read the local stable rules and checked the six criteria against
the diff, application test, generator output, and parser results. The
separate hand-written driver guide still omits the attribute from its
command table, as the reviewer observed. [Driver guide
table](/home/sasha/linux-cve/Documentation/driver-api/dpll.rst:383) |

**YES**

 Documentation/netlink/specs/dpll.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/netlink/specs/dpll.yaml b/Documentation/netlink/specs/dpll.yaml
index cdc8c7b456df8..64a45088c0273 100644
--- a/Documentation/netlink/specs/dpll.yaml
+++ b/Documentation/netlink/specs/dpll.yaml
@@ -632,6 +632,7 @@ operations:
             - mode-supported
             - lock-status
             - lock-status-error
+            - clock-quality-level
             - temp
             - clock-id
             - type
-- 
2.53.0

