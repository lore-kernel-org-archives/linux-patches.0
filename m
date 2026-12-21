Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873406;
	b=0ShKq5Ee0VkgkbLIDpQmiRyRuuTgJqhM47voWk6BKxj9rXr96wRrFXwOK4YZ/NHz/opL
	 4xVE9k1CalVFoz+9Ioi8IEeMUmQpSewHvvOn7p0XwLSEb2XeSXLbOeLzCpU6TeIt5vLLi
	 OzzpCrrYv1uliv6/PIePmIrnnO/Sq2rMSrIwOfLGAeu98hV7I5pRK4N9Q1KdX64f9XjYI
	 h5VGhUoSfGNt6ddo9fZJ5axC3qn4yuyaWj2uwbulJ4JA1G69mZpQgU+7GLpHB7hvlYhHX
	 7XWwOcgUhc7z0+R7IlskI5s/31JewgY4xwUR062vF3PGTI4PMJOEOVwHX8NqHlsb8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=D4ITaGNuUOAYpAipfNrrkqBga0pg2CMM/qdYggbiuVE=;
	b=L3i1XMIT2KkykNKSC9WGk/6OkN2ebHT/X26L8Aha86xsFt+QQMhZiJHX0crn9d37Edvc
	 AdXX0NC64565vVivhIR6WI/HCEMnggvxlF1xC3F5L91yfXVQgDvP51c+tvuBMJldFbS1h
	 9CLcF7U5vBdpmR04a7jfKqhetNqWKaBcEtoPcfmepdpoAFPPInQ06HQAAA/uhz0StxsbA
	 n1DMxZDz69y0EWI6o1aWJZZG3MvVjUT86yXEvdn2VYQKs5HnQ961lwcrIxvsJYdXzdwuR
	 iOHOWbaXcPCJV2+e2Biw6KP8XLIJpmDA7jdDOYKqD+iPy/hmJ3PL2mOBEkqp0xlSTtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQYGpJPD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03098606A6B2;
	Mon, 21 Dec 2026 17:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQYGpJPD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1B91F000DA;
	Mon, 21 Dec 2026 17:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873405;
	bh=D4ITaGNuUOAYpAipfNrrkqBga0pg2CMM/qdYggbiuVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lQYGpJPDTM49Nab3REB392AbPQ7l+Fn+DEogsuxJ2Sn8mzOYSRGRW6lwTf1T4etUM
	 k8MUjd55H7bZjtLG82UatiomLZ9aTqKXoCPaK5wot6CT3DqEzpAcb6oc/xH7B1kFW+
	 wT0dpROV3O4lGFRbWC1QiKg8HgfWGXkTeaYSwktskwm9uNIGOKKbr/BEVQXLHYRm3M
	 l/pTWEBGmBruxXWY7YmuhmDwHzKMP43bnmnCIGFajsVLnYUN0b1EXvbp9v9MSHiUcf
	 XfaPD2RUHopEz2pL74NGNGIeKrb8IrgCtIJ00THH/QUXY1LDpCPhF9XEX1txmkyAxE
	 iclVKZrXyuA4w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mac80211_hwsim: call cfg80211 event with wiphy mutex
Date: Mon, 21 Dec 2026 11:50:27 -0500
Message-ID: <20261221171316.1184659-112-sashal@kernel.org>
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

[ Upstream commit 666a90322677f3444aa64674a5dd57e728414e07 ]

These functions really require the wiphy mutex (though
they're not yet documented as such), call them with it.

Link: https://patch.msgid.link/20261006120655.34c6cd54cb9d.I4a45533cc3a020c472f7d90f33e854d7a89b2d3a@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `666a90322677` to the checked-out v7.3.6 tree.** The debugfs
writer checks a simulated radio’s background channel and passes that
same channel definition to cfg80211. CAC completion can clear it under
the wiphy mutex. Taking the mutex before the check keeps the channel
valid through event reporting. The patch applies cleanly and the patched
driver object compiles.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `wifi: mac80211_hwsim`. Action `call`. The stated
intent is to hold the wiphy mutex when reporting background radar and
CAC cancellation. |
| 1.2 | Two trailers. `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>` and the `Link` to the [original submission](h
ttps://patch.msgid.link/20261006120655.34c6cd54cb9d.I4a45533cc3a020c472f
7d90f33e854d7a89b2d3a@changeid). |
| 1.3 | Berg says the calls require the mutex and that the requirement
was undocumented. The message gives no affected version, user report,
trace, or observed failure. |
| 1.4 | This is a synchronization fix. Its placement protects both the
driver’s channel check and subsequent use of that channel. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one function, one hunk.
`drivers/net/wireless/virtual/mac80211_hwsim_main.c` gains two lines in
`hwsim_background_cac_write()`, one guard and one blank line. Zero
deletions. |
| 2.2 | Previously, a successful userspace copy led directly to an
unlocked channel check and event dispatch. The guard now acquires the
mutex after the copy and holds it through the check and dispatch. Scope
cleanup releases it on every subsequent return. |
| 2.3 | The driver’s setter assigns or zeroes the whole channel
definition. The old writer could pass its `.chan` check and then supply
an invalid definition to the radar path. The guard serializes those
accesses with the setter. |
| 2.4 | The lock matches the one held by CAC configuration and
completion. The handler runs in process context. Cancellation queues
work whose callback takes the mutex later. The change adds no
synchronous wait for that callback. [Driver handler](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:1122) · [CAC
workers](/home/sasha/linux-cve/net/wireless/mlme.c:1270) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the handler, unlocked check, and both event
calls to Janusz Dziedzic’s `668b233b7a3e`, “wifi: mac80211_hwsim:
background CAC support.” Ancestry places its first mainline release at
v7.1. It is an ancestor of this checkout. |
| 3.2 | There is no `Fixes:` trailer. I checked the introducing commit
identified by blame directly. |
| 3.3 | The candidate was part of a wireless locking series. The
preceding hwsim file change, `81a6e0248d83`, added module ownership to
debugfs operations. It changes context visible in the supplied excerpt
but is unnecessary for this hunk. |
| 3.4 | `MAINTAINERS` lists Johannes Berg for both mac80211 and
cfg80211. His local hwsim history includes `87840d4a3a21`, a fix to
frame delivery during shutdown. [mac80211 entry](/home/sasha/linux-
cve/MAINTAINERS:15661) · [cfg80211 entry](/home/sasha/linux-
cve/MAINTAINERS:112) |
| 3.5 | The local tree already has `f42d22d3f796`, which defines the
wiphy guard. The adjacent DFS locking change `18b54e7928b4` and
documentation change `d35dec0124b7` are absent. Neither is needed to
protect hwsim’s channel definition here. |

## Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the commit by patch ID. The same guard appeared
in v1 08/18, v2 08/18, and v3 09/19. V3 was the latest match. Its cover
letter reports that the series passed internal CI. Across the retrieved
threads, I found no direct review reply, objection, or stable nomination
for this hunk. [V3 patch](https://lore.kernel.org/linux-wireless/2026100
6120655.34c6cd54cb9d.I4a45533cc3a020c472f7d90f33e854d7a89b2d3a@changeid/
) · [V3 cover letter](https://lore.kernel.org/linux-
wireless/20261006100655.2687533-21-johannes@sipsolutions.net/) |
| 4.2 | `b4 dig -w` and the original headers identify Berg as sender,
`linux-wireless@vger.kernel.org` as recipient, and Berg’s Intel address
on Cc. An independent reviewer or tester for this hunk was not
identified. |
| 4.3 | The linked message is the patch submission. The wireless archive
search found no matching hwsim race report. The number of affected users
and the frequency of failure are unknown. |
| 4.4 | V3 patch 8 changes cfg80211 DFS-state locking and patch 10
documents the radar/CAC locking contract. Brian Norris raised a worker
lock-order concern for **mwifiex** on the documentation thread. The
hwsim change acquires the lock in a debugfs write callback. [Review
discussion](https://lore.kernel.org/linux-
wireless/asPuIvquaejUkaLE@google.com/) |
| 4.5 | Stable-list searches for the exact subject and for
`dfs_background_cac` with `race` returned no matches. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `hwsim_background_cac_write()` is the only modified function. |
| 5.2 | Its sole registration is `.write` in `hwsim_background_cac_ops`.
The driver installs those operations on `dfs_background_cac` when the
simulated radio has background radar enabled.
[Registration](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6168) |
| 5.3 | The two branches differ. `cfg80211_background_radar_event()`
immediately uses the supplied channel to update DFS state and notify
userspace. `cfg80211_background_cac_abort()` only queues work in v7.3.6.
Both branches share the driver’s channel check. [Radar
implementation](/home/sasha/linux-cve/net/wireless/mlme.c:1155) · [Abort
implementation](/home/sasha/linux-cve/net/wireless/mlme.c:1303) |
| 5.4 | VFS and debugfs dispatch a userspace write to this handler. On
the other side, cfg80211’s CAC start, stop, and completion paths call
`rdev_set_radar_background()` under the wiphy mutex. mac80211 forwards
that call to the hwsim setter that assigns or clears the same field.
[mac80211 forwarding](/home/sasha/linux-cve/net/mac80211/cfg.c:5812) ·
[hwsim setter](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:4279) |
| 5.5 | The ordinary mac80211 radar worker already asserts that the
wiphy mutex is held before reporting radar. This provides a local
example of the intended calling convention. [Radar
worker](/home/sasha/linux-cve/net/mac80211/util.c:3720) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138`. The
Makefile independently reports 7.3.6. The checked-out handler contains
the unlocked access. |
| 6.2 | `git apply --check --verbose` succeeded with a one-line offset.
No edit was required. I applied the upstream diff to a temporary copy of
the local driver and compiled `mac80211_hwsim_main.o` against the
checkout’s configured kernel headers. |
| 6.3 | The path-limited history and current function body show no
equivalent guard. Earlier background-CAC changes in cfg80211 coexist
with the unlocked driver read. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL.** `MAC80211_HWSIM` is a simulated-radio testing
driver. The patch changes its debugfs handler. [Driver
Kconfig](/home/sasha/linux-cve/drivers/net/wireless/virtual/Kconfig:1) |
| 7.2 | The 20-entry local virtual-wireless history shows active
maintenance, including hwsim fixes for shutdown, PMSR abort handling,
and queue draining. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users testing background radar with
hwsim and debugfs. The checkout’s current `.config` disables hwsim,
although the affected driver is present in the source tree. |
| 8.2 | The failure is timing-dependent. An event write must overlap a
change to the simulated channel. The debugfs file is created with mode
`0200`, and debugfs defaults to root-only access. Ordinary unprivileged
access was not established. |
| 8.3 | **MEDIUM.** An invalidated channel can reach
`WARN_ON(!cfg80211_chandef_valid(chandef))`. If the channel is invalid
during netlink encoding, cfg80211 discards the notification. These are
code-supported consequences. I found no observed crash or evidence of
security impact. [DFS validation](/home/sasha/linux-
cve/net/wireless/chan.c:867) · [Netlink encoding](/home/sasha/linux-
cve/net/wireless/nl80211.c:4607) · [Notification error
path](/home/sasha/linux-cve/net/wireless/nl80211.c:22782) |
| 8.4 | **Benefit exceeds risk.** The fix gives radar tests a consistent
channel for state updates and notification. The added serialization is
confined to a debugfs operation and uses the setter’s existing mutex. |

## Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the verified reader
and writer accessing the same field, the warning and notification
failure paths, and a one-line fix that builds independently on v7.3.6.
The limitations are narrow exposure and the absence of a reported
incident or race-specific runtime test.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The guard covers the check
through dispatch. The patched object compiled locally, and the author
reported series-level CI success. |
| Fixes a real bug affecting users | PASS | The unlocked handler
consumes channel state that CAC completion clears under the mutex. |
| Important issue | PASS | The race can trigger a kernel warning and
suppress the radar notification the test requested. |
| Small and contained | PASS | Two added lines, including whitespace, in
one driver function. |
| No new feature or API | PASS | The only executable addition is mutex
acquisition through an existing guard. |
| Applies to this tree | PASS | Clean applicability check and successful
patched-object build. |

**9.3 Record:** No exception category is needed. This is a driver
synchronization fix.

**9.4 Record:** The local locking defect and the independently
applicable fix justify backporting to v7.3.6.

## Verification

- **Phases 1–2.** Matched the subject in path-limited upstream history.
  `git show` confirmed the author, complete trailers, file count, line
  count, and guard placement. Compared the hunk with the checked-out
  function.
- **Phase 3.** Ran line-limited blame, inspected the introducing and
  adjacent commits, checked ancestry, read `MAINTAINERS`, and examined
  path-limited file and author history. The introducing commit is absent
  from v7.0 and present in v7.1-rc1 and `HEAD`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. The
  combined `-a -w` invocation was rejected, so I ran them separately.
  The web viewer could not fetch lore, and direct page requests returned
  HTTP 403. Lore’s mailbox endpoint succeeded. I inspected the
  20-message v3 thread, the 65-message cross-revision result, the
  related review, and the stable and wireless search results.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection traced VFS/debugfs dispatch, the event callees, the
  setter and its callers, and the sibling radar worker.
- **Phase 6.** Verified the release by tag and Makefile, checked local
  ancestry and relevant history, ran the apply check, and compiled the
  patched translation unit in a temporary directory. The tracked driver
  file remained unchanged. Initial sandbox reads failed from `/tmp`
  inode exhaustion and succeeded on retry.
- **Phases 7–8.** Inspected Kconfig, `.config`, debugfs registration and
  permissions, subsystem history, DFS validation, netlink failure
  handling, and the CAC workers. These support the stated scope,
  severity, and locking assessment.
- **Phase 9.** Checked the local stable rules against those findings.
  **Unverified:** runtime reproduction, race-specific CI coverage, and
  incident frequency. The recommendation relies on the verified code
  paths. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

**YES**

 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 9bd03bb639201..b4d733d22b361 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -1132,6 +1132,8 @@ static ssize_t hwsim_background_cac_write(struct file *file,
 	if (copy_from_user(buf, user_buf, count))
 		return -EFAULT;
 
+	guard(wiphy)(data->hw->wiphy);
+
 	/* Check if background radar channel is configured */
 	if (!data->radar_background_chandef.chan)
 		return -ENOENT;
-- 
2.53.0

