Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873377;
	b=wViPEQLsmgbklAHy8+ZHOhano02ujF3abImsszOE2q71TxlSy3AZOQkYdVVXK53y67mx
	 LxNTLWQUUUh/vw8finu1CKgHLCKzfSNxIIrgBNiWiC6PalcYhznNoq4wcqv1f/a1k3gIh
	 lDoFWzF7yyA4ufNoRiOca3sRMPOFb+Kzkh0Vmf42n0oo8Qn4/KfpmsIRLNY+O5Uni78UD
	 DCySOq3k+OZMYzoSJZ+r+1YuGDAg4s+E50NsauZb6LBqhelGMiV4waUER/WamtO+IRmoT
	 bgqMtKqgbOLHdurRVdnBaDbDejnr6EjqaXzYi+w9WzhK19XvWWd9IYaZQkuhj2sEj8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HYDhmwysjRn0tfnPQXbqVhkf56PUn/71S0F60cUznCk=;
	b=PB7qssZdsXB9B7ERJ3kU0Ja3EQwwV3U0BAhgDGlN9c/UfQYvGkKEJjvlFsdhz4Uk7RF8
	 tR/q/D8zu5MN3VKutvKION1Rhts8KkjBHgTlYkC4RyCsrfHnTkwC94aKoKJYJsN8ed7gq
	 D9zit/N73Vtve9AGhad928+63KecBZSjdMGsHKdIXLUn4HhxJ6303u43BSAfSw9nuJ915
	 UvmVdDd/1miG4Ow1urfUG914j5znV5VOJJuuCdeJlFIXZZJpAXbLuilAZ/vo4y+nCKt9M
	 9wcQIbBdtvXC4Rl2czFIMzVutOA1IXrY/Eo0XprpKLMtiDSF8nJ1daym3BBvvzJyWhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Di4EvIF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E72606CBA3;
	Mon, 21 Dec 2026 17:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Di4EvIF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75911F000D9;
	Mon, 21 Dec 2026 17:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873377;
	bh=HYDhmwysjRn0tfnPQXbqVhkf56PUn/71S0F60cUznCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Di4EvIF3gHgboBgn5QkUcxsgs0Xv+w7z22/J1pm75afecTPgsa3t0P9kcnRM2Xzn4
	 SWnwCauI8Vw8vgeXfWSWDeHSt3dHBu0yUnJFB5+LQ/zQMCDJLUSrdbIyK9cjoH4CQ9
	 8xj3GR2wMyfHk57LUQUvhJ7EtqffJtgFbtgZwOALeSuytAuQOCnQvvATYA6AFDqZ6v
	 KzybMGH75xbEEOw5bQm+g99yG81l2QqKqPW/GqTSg/dR5Hf0vs8tSRDorInblYyrBD
	 mQWEwi0z0N3pfGyNoqzXOv1xkE7yltGViB/TBJ8vOJzsFefqRBDahCec681z1a+zv5
	 vzsXgAWci+oxA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mac80211: set SP in reg connectivity with any channel
Date: Mon, 21 Dec 2026 11:50:13 -0500
Message-ID: <20261221171316.1184659-98-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit c8189e0929509c743e104de9cec236d2af5fa5e3 ]

The regulatory connectivity element is informational and for
debug, per spec, but that didn't stop some situations/tests
from requiring certain bits to be set, notably the SP bit to
be set if any channel is available for AFC client behaviour,
even if that seems to reduce the utility of the bit.

Set the bit accordingly by initialising the flags to NO_AFC
and then masking for all enabled channels.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Reviewed-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Link: https://patch.msgid.link/20260930120507.2ba7e2905019.I6d589cf60434ba9d3e007fe4537c8c8e2aeb7415@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `c8189e092950` to the checked-out **Linux
v7.3.6** tree. When one enabled 6 GHz channel permits AFC client
operation and another forbids it, this tree sends an association request
that marks the Standard Power (SP) indication **valid but clear**. The
patch sets SP for that case, as required by the situations and tests the
author describes. It applies cleanly, and testing the local helper
confirmed that only the SP value changes. The recommendation rests on
the incorrect capability advertisement. An access point rejecting a
connection because of it remains unverified. [Local element
writer](/home/sasha/linux-cve/net/mac80211/util.c:2709) · [Original
submission](https://lore.kernel.org/linux-wireless/20260930120507.2ba7e2
905019.I6d589cf60434ba9d3e007fe4537c8c8e2aeb7415@changeid/)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: mac80211`. Verb `set`. Advertise SP
when any enabled 6 GHz channel permits AFC client operation. |
| 1.2 Tags | In order, `Signed-off-by` Johannes Berg
`<johannes.berg@intel.com>`, `Reviewed-by` Emmanuel Grumbach
`<emmanuel.grumbach@intel.com>`, `Signed-off-by` Miri Korenblit
`<miriam.rachel.korenblit@intel.com>`, [`Link` to the submission](https:
//patch.msgid.link/20260930120507.2ba7e2905019.I6d589cf60434ba9d3e007fe4
537c8c8e2aeb7415@changeid), and `Signed-off-by` Johannes Berg
`<johannes.berg@intel.com>`. No `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or stable `Cc` trailers. |
| 1.3 Body | Berg describes the element as informational and reports
that some situations and tests require SP when any channel permits AFC
client behavior. He proposes intersecting channel restrictions. The
message gives no affected version, named test, device, crash trace, or
failed association. |
| 1.4 Hidden fix | This is a correctness fix despite the subject’s
neutral verb. The existing aggregation produces a demonstrably different
capability indication for mixed channel permissions. |

## Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | `net/mac80211/util.c`, **2 insertions and 2
deletions**, entirely inside `ieee80211_put_reg_conn()`. |
| 2.2 Hunks | The first hunk initializes `flags` to
`IEEE80211_CHAN_NO_6GHZ_AFC_CLIENT`. The second changes `\|=` to `&=` in
the enabled-channel loop. Both affect normal association-frame
construction. |
| 2.3 Mechanism | The old OR retains the prohibition if **any** enabled
channel has it. The new AND retains it only if **every** enabled channel
has it. The existing final test sets SP when the prohibition is clear. |
| 2.4 Quality | A compiled test of the original and patched local
helpers passed **4,682 cases**. All **1,912** differing cases had mixed
enabled-channel permissions. Each difference was exactly `0x07` → `0x0f`
in the element’s final byte. A missing band, an empty band, or all
channels disabled produced no element in either version. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `a3262f61d102` introduced both the zero initializer and
the OR. It deliberately aggregated restrictions across the band.
Ancestry places it in **v7.3-rc1**, and it is an ancestor of local
`HEAD`. The earlier `a11ec0dc920b` introduced the element using the
individual channel’s flags. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow. I
inspected the blame-identified commit directly. Its diff shows the
transition from a single channel to the band-wide scan. |
| 3.3 File history | The local file history contains `a3262f61d102` and
subsequent unrelated changes. Comparing the complete helper showed that
local `HEAD` matches the candidate’s upstream parent byte for byte. |
| 3.4 Author | `MAINTAINERS` lists Johannes Berg as the mac80211
maintainer. He authored both the band-wide scan and this correction. The
author-filtered history also shows regular mac80211 contributions.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:15661) |
| 3.5 Prerequisites | The band-wide helper and flag definitions are
present locally. The patch requires no companion change. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID. `-a` found one
revision, **v1**, posted September 30, 2026. Both `b4 -m` and a separate
Lore thread retrieval returned one message. The retrieved thread
contains no reply, objection, revision request, or stable nomination.
[Patch thread](https://lore.kernel.org/linux-wireless/20260930120507.2ba
7e2905019.I6d589cf60434ba9d3e007fe4537c8c8e2aeb7415@changeid/) |
| 4.2 Review | `b4 dig -w` and the message headers identify Miri
Korenblit as sender, Berg as the maintainer addressed, and `linux-
wireless`, Berg’s Intel address, and Emmanuel Grumbach on Cc. Grumbach
supplied the review trailer. |
| 4.3 Bug report | The commit links to the patch submission. The
retrieved material contains the author’s account of the bit requirement.
Independent verification of a particular test failure, affected AP, or
user count was unavailable. |
| 4.4 Series | The matching submission is a standalone, unnumbered
`[PATCH wireless-next]`. The earlier change introducing the scan is a
separate submission. |
| 4.5 Stable discussion | Stable-list subject and identifier searches
found no discussion specific to this SP calculation. A related thread
concerns the four bytes reserved for the element, a separate sizing
issue. |

## Phase 5 — Call path and regulatory behavior

| Step | Record: |
|---|---|
| 5.1 Function | `ieee80211_put_reg_conn()` is the sole modified
function. |
| 5.2 Callers | Its single direct caller is
`ieee80211_add_link_elems()`, guarded by `if (link)`. The main
association link supplies that pointer. Per-STA profile construction
passes `NULL`. [Call site](/home/sasha/linux-
cve/net/mac80211/mlme.c:2309) |
| 5.3 Callees | The helper reads the 6 GHz channel flags and calls
`skb_put_u8()` four times to append the element. It does not write
channel flags or select a transmit power. [Element
writer](/home/sasha/linux-cve/net/mac80211/util.c:2721) |
| 5.4 Reachability | `NL80211_CMD_ASSOCIATE` reaches
`cfg80211_mlme_assoc()`, the mac80211 association callback, and
`ieee80211_mgd_assoc()`. Managed-station work proceeds through
`ieee80211_do_assoc()`, `ieee80211_send_assoc()`, and the link-element
builder. This is the ordinary association and reassociation request
path. [Netlink operation](/home/sasha/linux-
cve/net/wireless/nl80211.c:20069) · [Frame
construction](/home/sasha/linux-cve/net/mac80211/mlme.c:2684) |
| 5.5 Similar patterns | The symbol search found one SP-value writer.
Separately, cfg80211 checks the **individual channel’s** AFC restriction
when evaluating an SP access point. That check continues to apply with
this patch. [Per-channel check](/home/sasha/linux-
cve/net/wireless/scan.c:2310) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`; the Makefile
independently reports `7.3.6`. `HEAD` is `1a0388846138`. The OR
aggregation is present at [util.c:2728](/home/sasha/linux-
cve/net/mac80211/util.c:2728). |
| 6.2 Application | `git apply --check --verbose` accepted both hunks
with a 22-line offset and no edits. Applying them to a temporary copy
produced a helper byte-identical to the upstream candidate. |
| 6.3 Related fixes | Local history includes `1373f94148a5`, which fixed
element-size accounting. The current function body and path-limited
history confirm that the SP aggregation still needs correction. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, scoped to managed stations using the
mac80211 wireless stack. `CONFIG_MAC80211` builds the affected code and
depends on `CFG80211`. |
| 7.2 Activity | The last 20 commits touching local `net/mac80211/`
include fixes to beacon allocation, encryption tailroom, station
addressing, and mesh handling. The subsystem is active. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The output changes for mac80211 stations with at
least one enabled 6 GHz channel permitting AFC client operation and
another forbidding it. The association itself can be on another band
because the helper explicitly consults the radio’s 6 GHz band. |
| 8.2 Trigger | Building an association or reassociation request with
that channel mix deterministically produces the difference. The direct
netlink operation requires `CAP_NET_ADMIN` in the relevant namespace.
Deployment frequency is unknown. |
| 8.3 Severity | **LOW operational severity on the available evidence.**
The verified failure is an incorrect, explicitly valid capability
indication in a transmitted management frame. The author reports that
the bit is checked. A connection failure or regulatory violation was not
established. |
| 8.4 Trade-off | **Modest benefit, very low implementation risk.** The
patch corrects the advertised capability for affected stations. Testing
isolated the change to one bit, and source inspection confirmed that
per-channel eligibility is enforced separately. |

## Phase 9 — Stable rules and decision

**9.1 Record:** The evidence for backporting is a reproducible protocol-
output error introduced in this release line, a maintainer-authored and
reviewed correction, a clean application, and a verified one-bit effect.
The limiting evidence is that the element is advisory and the thread
documents no field outage. The affected device population and hardware-
level outcome remain unverified.

**9.2 Record:**

| Criterion | Result | Basis |
|---|---|---|
| Obviously correct and tested | PASS | The AND implements the stated
any-permitted-channel rule. Compiled helper tests verified the emitted
bytes and boundary cases. |
| Fixes a real bug affecting users | PASS | On the normal station
association path, a mixed channel set produces an SP capability false
negative. |
| Important enough for stable | PASS | The regression affects a
capability explicitly marked valid in association requests, and the
author reports consumers that require the corrected value. This is a
narrow protocol compatibility benefit. |
| Small and contained | PASS | Two insertions and two deletions in one
helper. |
| No new feature or API | PASS | Corrects the value of an existing bit
in an existing element. |
| Applies to this tree | PASS | Both hunks apply directly to v7.3.6. |

**9.3 Record:** No device-ID, hardware-specific quirk, device-tree,
build, or documentation exception is needed. The ordinary bug-fix
criterion applies. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:11)

**9.4 Record:** The incorrect advertisement is sufficient to justify the
contained correction in this checkout. The decision does not depend on
inferring a failed connection.

## Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history. Read the full Git message and trailers, then compared them
  with the submitted mail.
- **Phase 2.** Inspected `git show --numstat --patch`, the complete
  helper, and the kernel flag definitions. Compiled both versions
  against a minimal socket-buffer stub and checked complete output bytes
  for a missing band and every list of zero to four channels combining
  disabled, AFC-prohibited, and an unrelated flag. All 4,682 cases
  passed.
- **Phase 3.** Ran line-limited `git blame`, inspected the introducing
  commits, checked release and `HEAD` ancestry with `git merge-base
  --is-ancestor`, and reviewed file-, subject-, and author-limited
  history plus `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the saved mail and independently retrieved the thread with `lei`.
  Direct web fetches failed, HTTP archive searches returned 403, and an
  initial `lei` text-output invocation failed. The retried mbox queries
  succeeded for the thread, related subjects, bug-report terms, and
  stable identifiers. The IEEE search was blocked, so the specification
  characterization is attributed to the author.
- **Phase 5.** Semcode was unavailable. Used `git grep` and source
  inspection to trace the netlink callback, station work, frame builder,
  element writer, and cfg80211 per-channel eligibility check.
- **Phase 6.** Checked `git describe`, Makefile version fields, `HEAD`,
  file status, scoped history, clean patch application, and complete
  helper identity before and after applying the patch to a temporary
  copy.
- **Phase 7.** Read mac80211 Kconfig and Makefile entries and the latest
  20 local subsystem commits.
- **Phase 8.** Checked the association-link guard, association and
  reassociation subtypes, transmission call, netlink permission check,
  and per-channel flag handling. No hardware or end-to-end association
  test was performed.
- **Phase 9.** Compared the verified scope, behavior, review, testing,
  and applicability with the checked-out stable rules. The local
  checkout was not modified.

**YES**

 net/mac80211/util.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index 6b9349a4ec6d6..5f384cd9b9994 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -2735,13 +2735,13 @@ int ieee80211_put_he_cap(struct sk_buff *skb,
 void ieee80211_put_reg_conn(struct ieee80211_sub_if_data *sdata,
 			    struct sk_buff *skb)
 {
+	u32 flags = IEEE80211_CHAN_NO_6GHZ_AFC_CLIENT;
 	struct ieee80211_local *local = sdata->local;
 	u8 reg_conn = IEEE80211_REG_CONN_LPI_VALID |
 		      IEEE80211_REG_CONN_LPI_VALUE |
 		      IEEE80211_REG_CONN_SP_VALID;
 	struct ieee80211_supported_band *sband;
 	bool available_channels = false;
-	u32 flags = 0;
 	int i;
 
 	sband = local->hw.wiphy->bands[NL80211_BAND_6GHZ];
@@ -2751,7 +2751,7 @@ void ieee80211_put_reg_conn(struct ieee80211_sub_if_data *sdata,
 	for (i = 0; i < sband->n_channels; i++) {
 		if (sband->channels[i].flags & IEEE80211_CHAN_DISABLED)
 			continue;
-		flags |= sband->channels[i].flags;
+		flags &= sband->channels[i].flags;
 		available_channels = true;
 	}
 
-- 
2.53.0

