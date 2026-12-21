Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874969;
	b=F1KS5OYf75/5kkQknCmuVZm58KH6tVCXLbTNNzhmRTNKDWrBxDUfV6tC1Ns/jOiXsA0r
	 dQGhDEZNc73JQR94WRS1RyI7YK+/m1jQCQf84O0GGjJDN4vSvIPR2L/Hc1otjDTrO587W
	 80Trk2hy8C9J7ItpazK9Kkdvg4Aom6UFSfxhHoQWB3VzkaXK+ylvKNXAWLZGBWmFccJIR
	 7CXOMjZ33emAnJ9x2/mXjYmnTmbWsfWSlAT6FR0ATfNdIfvA+g5q2IO5LJg3UFf7r4vHa
	 sZUAKb6n6pNREjn4WPt45vmlkiOhZLoZmto/XTWJZpWlDGiDP4oEb/UzJ2+K2U/5qxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Vf21fYVCYA1CzfK2VOZQ2GTc3ihgscYMAwKtxRX88qY=;
	b=WhBd8lr6bthFnNUbOktXiQzV7bsPI4XmjJ1wE+JPJCe1y9NaYJP9Ew1Yec92NA1wed7Z
	 46i/YxfQpqZHOsRnxjPR59dP82F9QEfCBXTTBMDDcYkmoUQ+F549u5/T5uHt3OjaZ3ApE
	 TbwGFuuW4t6qirZsTPUxQaX1eVLSYirUveAUp8b1ZROci6Jf6TcTpLZGwdHukozofKC3p
	 T3/zx/IxG50UPj6weRdTlh5Gtfq4ttb45xZ0WyXeWP20Hr1D+DhzSE+I0oQbWRs/bHhKd
	 sZF9fT+3mMzvDcHbvqn+7OyFj99MEW+oaTiodVQeIrm5pgcLjhahuBQu+kbrMzTmV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8HPD9yw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B2E60726FC;
	Mon, 21 Dec 2026 17:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8HPD9yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04C41F00AE8;
	Mon, 21 Dec 2026 17:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874969;
	bh=Vf21fYVCYA1CzfK2VOZQ2GTc3ihgscYMAwKtxRX88qY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y8HPD9ywZMo4jBnwAAp1mNzob4WvDHiF1eNrFwb2GQuDQCbWTOL+TP6AmTuB/UEVJ
	 X6gnbw8tBm2yyLR3YKZpUOwmtV75WE5JmBkFEqtfDlBk8ra8hx+2Yzy8uUCc2pcvK4
	 ot89Cabr8cHou63HOpmcNVL6ASJeWrBDjNXgELFOMT8BDr7GVyodD4EFPwiWejKgG8
	 8aYzwFLHFTh8dxJxxZyjq4XBhV6+KnbQhWavWIMGaGq9g158iboFdvmp+JPbtZPgVg
	 GgdHT07yUDA4V6Uq4XaiCzuHy8/gztiBz2etvHTZQB1fEb4f3i2MtPZtdwjy4wevkp
	 2wMWocjUmL3Xg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: mac80211: fix multi-link UHR association
Date: Mon, 21 Dec 2026 12:04:41 -0500
Message-ID: <20261221171316.1184659-966-sashal@kernel.org>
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

[ Upstream commit 0bfef14586c1d2fa4aff5a4e75a669e0f2bccfcb ]

The maximum connection mode is still set to EHT, and in
particular in multi-link this matters, the second link
and further links are otherwise limited to EHT. Fix that.

Link: https://patch.msgid.link/20260916120708.8ddea0cea883.I72e7fc58d65aca620a05a07b759755e5896f068f@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0bfef14586c1` to the checked-out Linux v7.3.6 tree.** This
tree supports UHR, but mac80211 initializes secondary links with EHT as
their maximum mode. Even when a station supports UHR, the association
code takes the lower of those two values and omits UHR from the
secondary link’s association profile. The one-line fix applies cleanly,
compiles, and preserves the calculated mode and bandwidth limits for
less-capable stations. [Local initializer](/home/sasha/linux-
cve/net/mac80211/util.c:49) · [Mode calculation](/home/sasha/linux-
cve/net/mac80211/mlme.c:6752) · [Association profile](/home/sasha/linux-
cve/net/mac80211/mlme.c:2340)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: mac80211`, action `fix`. The stated
  intent is to allow UHR on the second and subsequent links of a multi-
  link association.
- **1.2 Record:** The complete trailers are `Signed-off-by: Johannes
  Berg <johannes.berg@intel.com>` and `Link:` to the [original submissio
  n](https://patch.msgid.link/20260916120708.8ddea0cea883.I72e7fc58d65ac
  a620a05a07b759755e5896f068f@changeid).
- **1.3 Record:** The author identifies a stale EHT maximum and
  describes a link-mode downgrade. The message gives no affected
  release, crash trace, or separate user report. [Upstream commit](https
  ://kernel.googlesource.com/pub/scm/linux/kernel/git/iwlwifi/iwlwifi-
  next/%2B/0bfef14586c1d2fa4aff5a4e75a669e0f2bccfcb)
- **1.4 Record:** This is an explicit functional fix. The local
  association code confirms the symptom described in the message.

### Phase 2 — Diff

- **2.1 Record:** One file, `net/mac80211/util.c`, with one insertion
  and one deletion. The sole hunk changes the file-scope constant
  `ieee80211_conn_settings_unlimited`. No function body changes.
- **2.2 Record:** The `.mode` initializer changes from
  `IEEE80211_CONN_MODE_EHT` to `IEEE80211_CONN_MODE_HIGHEST`, which
  resolves to `IEEE80211_CONN_MODE_UHR` in v7.3.6. The bandwidth ceiling
  stays at 320 MHz. [Local mode definitions](/home/sasha/linux-
  cve/net/mac80211/ieee80211_i.h:393)
- **2.3 Record:** This is a logic error in normal association. Only the
  association link can reuse matching authentication settings. Other
  requested links start from the shared initializer. Taking the minimum
  of EHT and UHR therefore caps those links at EHT. [Link
  initialization](/home/sasha/linux-cve/net/mac80211/mlme.c:10469) ·
  [Minimum calculation](/home/sasha/linux-cve/net/mac80211/mlme.c:6752)
- **2.4 Record:** The fix corrects the starting ceiling. The station-
  capability check, explicit UHR-disable flag, AP checks, and regulatory
  downgrade still govern the result. The association-frame builder
  already budgets space for the UHR capability element per link. These
  checks support a low regression-risk assessment. [Station
  checks](/home/sasha/linux-cve/net/mac80211/mlme.c:6705) · [AP
  checks](/home/sasha/linux-cve/net/mac80211/mlme.c:404) · [Regulatory
  check](/home/sasha/linux-cve/net/mac80211/mlme.c:1367) · [Frame
  sizing](/home/sasha/linux-cve/net/mac80211/mlme.c:2574)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the EHT initializer to `310c8387c638`
  (“wifi: mac80211: clean up connection process”), first present in
  v6.9. It became incorrect in v7.0, when `a1085114715e` (“wifi:
  mac80211: add initial UHR support”) introduced UHR station connections
  and defined `HIGHEST` as UHR. Both commits are ancestors of local
  `HEAD`.
- **3.2 Record:** There is no `Fixes:` trailer to follow. Inspection of
  the introducing commits independently established when the stale
  ceiling became observable.
- **3.3 Record:** Recent `util.c` history includes UHR capability-field
  ordering and channel-handling changes. The local initializer still
  contains the original EHT value. The candidate has standalone value.
- **3.4 Record:** Johannes Berg is the listed mac80211 maintainer. His
  nearby changes include `8f076d9407f3`, concerning 20 MHz-only station
  advertising, and `c5c853aa6dcb`, concerning an HT/HE mismatch.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:15661)
- **3.5 Record:** The candidate uses only the existing mode definition
  and initializer. The UHR implementation is present locally, and the
  patched translation unit builds without either neighboring change as
  an additional prerequisite.

### Phase 4 — Mailing lists and testing

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. Its
  revision search found one v1 dated September 16, 2026. The retrieved
  thread contained one message, with no reviewer objection, requested
  change, or stable nomination. [Original
  thread](https://lore.kernel.org/linux-wireless/20260916120708.8ddea0ce
  a883.I72e7fc58d65aca620a05a07b759755e5896f068f@changeid/)
- **4.2 Record:** `b4 dig -w` and the message headers identify Johannes
  Berg as sender, `linux-wireless@vger.kernel.org` as recipient, and
  Berg’s Intel address on Cc. The thread records no independent
  reviewer. [Archived message](https://lore-kernel.gnuweeb.org/linux-wir
  eless/20260916120708.8ddea0cea883.I72e7fc58d65aca620a05a07b759755e5896
  f068f@changeid/)
- **4.3 Record:** The commit link leads to the patch. An archive search
  for the reported symptom returned only that submission. The separate
  syzbot CI record shows passing patched KASAN build, boot, and fuzz
  jobs. It supplies no UHR association result or affected-user count.
  [CI results](https://ci.syzbot.org/series/188fad7d-6a91-4950-aa49-
  5eb0c0fd2c5e)
- **4.4 Record:** The archive and CI both identify a one-patch
  submission. No companion patch was identified.
- **4.5 Record:** Stable-archive mirror searches for the subject and for
  the EHT-limit symptom returned no matches. No stable-specific
  rationale was found or used in the decision.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The modified symbol is a constant. The decisive
  consumers are `ieee80211_mgd_assoc()` and
  `ieee80211_determine_our_sta_mode_assoc()`.
- **5.2 Record:** Direct references occur in managed association, multi-
  link reconfiguration, mesh channel switching, and the HE/EHT
  capability writers. Managed association also uses the default on its
  single-link path when there are no matching authentication settings.
  [Managed association](/home/sasha/linux-cve/net/mac80211/mlme.c:10521)
  · [Reconfiguration](/home/sasha/linux-cve/net/mac80211/mlme.c:11454) ·
  [Mesh](/home/sasha/linux-cve/net/mac80211/mesh.c:1287)
- **5.3 Record:** The initializer has no callees. Its association
  consumer calculates the local station mode and clamps it. Later,
  `ieee80211_assoc_add_ml_elem()` builds each secondary link’s profile
  through `ieee80211_add_link_elems()`, which calls
  `ieee80211_put_uhr_cap()` only for a link whose mode reaches UHR. This
  is the concrete effect on the outgoing request. [Profile
  construction](/home/sasha/linux-cve/net/mac80211/mlme.c:2505) · [UHR
  emission](/home/sasha/linux-cve/net/mac80211/mlme.c:2340)
- **5.4 Record:** The userspace path is `NL80211_CMD_ASSOCIATE` →
  `nl80211_associate()` → `cfg80211_mlme_assoc()` → `rdev_assoc()` →
  `ieee80211_assoc()` → `ieee80211_mgd_assoc()`. Direct use requires
  `CAP_NET_ADMIN` in the user namespace owning the network namespace.
  [Command registration](/home/sasha/linux-
  cve/net/wireless/nl80211.c:20069) · [Driver
  callback](/home/sasha/linux-cve/net/mac80211/cfg.c:3614) · [Permission
  check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186)
- **5.5 Record:** The unrestricted element parser already uses
  `IEEE80211_CONN_MODE_HIGHEST`. The HE/EHT writers use the default for
  bandwidth adjustment, and the mesh channel-switch parser’s mode
  thresholds top out at EHT. Multi-link reconfiguration recalculates its
  station mode directly. [Parser default](/home/sasha/linux-
  cve/net/mac80211/ieee80211_i.h:2542) · [Bandwidth
  adjustment](/home/sasha/linux-cve/net/mac80211/util.c:2601) · [Mesh
  channel validation](/home/sasha/linux-
  cve/net/mac80211/spectmgmt.c:206)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile confirms 7.3.6. Both the stale EHT
  initializer and the UHR-capable association path exist in this
  checkout. [Makefile](/home/sasha/linux-cve/Makefile:2) ·
  [Initializer](/home/sasha/linux-cve/net/mac80211/util.c:49)
- **6.2 Record:** The exact upstream diff passed `git apply --check
  --index`. Kbuild compiled a patched copy of local `util.c` against the
  checkout’s configured headers. No backport adjustment was required.
- **6.3 Record:** The local file history and current source show no
  equivalent correction. The EHT ceiling remains effective at `HEAD`.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** mac80211 is the shared, hardware-
  independent wireless stack. This defect affects its managed-station
  association path on UHR-capable links. [Kconfig](/home/sasha/linux-
  cve/net/mac80211/Kconfig:2)
- **7.2 Record:** The last 20 local mac80211 commits show active
  maintenance, including multi-link addressing, beacon handling, and
  transmit fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is stations using mac80211
  with UHR-capable hardware and a compatible AP. The checkout contains
  UHR capability support in both iwlwifi and mac80211_hwsim.
  [iwlwifi](/home/sasha/linux-
  cve/drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c:709) ·
  [mac80211_hwsim](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:4631)
- **8.2 Record:** The trigger is an otherwise UHR-capable association
  link initialized from the shared default, as occurs for secondary
  links. The clamp is deterministic. Field frequency is unverified.
- **8.3 Record:** **MEDIUM.** The secondary link loses a supported
  operating mode and its UHR capability advertisement. The evidence
  establishes a protocol functionality loss. It does not establish a
  crash, data loss, or failure of the entire association.
- **8.4 Record:** The benefit is restoring UHR negotiation for every
  affected secondary link. Risk is low given the one-line change,
  retained capability checks, clean build, and focused mode test. The
  benefit outweighs the risk for v7.3.6.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a deterministic
  user-visible defect, both prerequisites in local history, a
  maintainer-authored standalone correction, passing CI, and a clean
  local build. The limits are the narrow affected population and lack of
  a verified over-the-air result or field report.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The initializer now matches
  the local maximum. A focused test covered all 35 mode/bandwidth
  combinations. Patched build, boot, and fuzz CI passed. |
  | Fixes a real user-affecting bug | PASS | The old clamp suppresses
  UHR in secondary-link association profiles. |
  | Fixes an important issue | PASS | Deterministic loss of a supported
  wireless operating mode, with medium severity. |
  | Small and contained | PASS | One initializer line in one file. |
  | No new feature or API | PASS | UHR negotiation and its capability
  checks already exist in this checkout. |
  | Applies to the local tree | PASS | Exact diff passed the apply check
  and the patched translation unit compiled. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  functional bug fix.
- **9.4 Record:** The evidence supports backporting the upstream change
  as written to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited `origin/master` history.
Compared the commit message and trailers with the submission. |
| 2 | `git show --numstat` and the full hunk confirmed `+1/−1`. Read the
local enum, initializer, station/AP/regulatory checks, and per-link
frame-size calculation. |
| 3 | Blamed the initializer, mode definition, and secondary-link
assignment. Read `310c8387c638` and `a1085114715e`. Release-tag ancestry
checks placed the initializer in v6.9 and the UHR mismatch in v7.0. Both
introducing commits passed `git merge-base --is-ancestor` against
`HEAD`. Inspected path-limited file and author histories and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`; read the retrieved thread
and CI results. Direct lore web requests returned HTTP 403, and a broad
author/date query timed out. The archive mirror and narrower subject,
author, and symptom queries supplied the results reported above. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and direct source reads
identified the constant’s consumers, traced the netlink callback and
permission check, and verified the per-link UHR emission condition. |
| 6 | Checked `HEAD`, the Makefile, recent file history, and the exact
diff against the index. Built the patched `util.o` in a temporary
directory. The reviewed source files matched `HEAD` afterward. |
| 7 | Read mac80211 Kconfig and the last 20 local subsystem commits. |
| 8 | Read the iwlwifi and hwsim UHR capability tables. Compiled and ran
an isolated check using the local enums, both initializers, and the
actual two `min_t` expressions. All seven station modes × five bandwidth
limits passed. Only a calculated UHR mode changed result, from EHT to
UHR. The initial harness compile used the host’s default C dialect;
rerunning with the kernel’s GNU11 dialect passed. |
| 9 | Compared the verified defect, scope, tests, and apply result
against the checkout’s stable rules. Over-the-air behavior, deployment
frequency, and affected-user count remain unverified. |

**YES**

 net/mac80211/util.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index 671e2715f710b..6b9349a4ec6d6 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -47,7 +47,7 @@ struct ieee80211_hw *wiphy_to_ieee80211_hw(struct wiphy *wiphy)
 EXPORT_SYMBOL(wiphy_to_ieee80211_hw);
 
 const struct ieee80211_conn_settings ieee80211_conn_settings_unlimited = {
-	.mode = IEEE80211_CONN_MODE_EHT,
+	.mode = IEEE80211_CONN_MODE_HIGHEST,
 	.bw_limit = IEEE80211_CONN_BW_LIMIT_320,
 };
 
-- 
2.53.0

