Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873706;
	b=W8iWvrLyw8HaWQ3H5fInLGSUwpfmuuXHWpe9MgCCNI4xHHcJ4/pUbeJ+9dcCUVXQcCcC
	 dPEXvBncTAs4TjtEo+ULwzvnEMtxzk7yPvKgcgpD/pYE1+VIdh5VzHdV7fkpDJhBUiALz
	 7JagNpFUIKjbIr/eo+eGF1O9YTr6yni6tRwk3VK7UsgTWrd0A2PM3TX+NXiA0QjEHD0ww
	 Lq5wjzci4L3N5ng1HB2z82VkgumDD7/q6pM3yQ7CbgrDOkm9aLnaM5Y3+HMT2IphM+jTm
	 4xh9EU/1moG+nZjIN8wXEtp6f1+25ehMObLnKEHqImWWQx4FfsVOYIlfruaRbu6VJQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8Oh4E9S6lA7//9Qzi+qTdg6KcWwjV2tpprxr8zvF8QY=;
	b=uw7kUyhha6iTWZy3IvbUOa6LcRvB3YqAgtpy7MYq+RKxSesX5XlyFTdZAxyF1gDDuekh
	 zR9Svw7Is5XreYsFVa8ixbZ5dcVpyjsLKPv/7bZSOwf1h7JuN52h6yNcytCUw1kDzIZ9y
	 sKlxfpoyxUW/0NGt9HoHaOMpZXziZl3aISIeAj00C/u/xg4qYnxlRi/i34qYFwb3Q0oBt
	 CGjXrhRNbOf8P9a9B8gAbi7Ui9GZ8bJAwEATLlmhtdKGUvMkHI0S5GC/OtKIGrevdAlpT
	 gjUhvP7k2ynUFDp6rp5g0+A0du14rSj3LBbMbt1NTFJwEu46owp/ylH8D3uZWPsL1Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4CLQZWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F054607EB04;
	Mon, 21 Dec 2026 17:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4CLQZWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086F01F000DD;
	Mon, 21 Dec 2026 17:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873706;
	bh=8Oh4E9S6lA7//9Qzi+qTdg6KcWwjV2tpprxr8zvF8QY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a4CLQZWuffac361Ak5wzCu8hGavfZgc3b5uAt6znbHKah9iBON3RkMc7wNy54cczt
	 40abpNWRYleUjrvW9R/0PT0ivaxwQu+AOdJOQ5/T6Tke5tecvALmfaSeg6o7FTPhB6
	 N+BNteseazief+70ViiYBP4GwieT7sxzNKUoEjwnuNtoexcA8sM2f++c9ysba8IQKt
	 gJYNoNhmSEH93pj4QBM6c6iJbqyWmFOhgZxtahPJNzDUnZfZG32NNqBrGRuobMmvIp
	 EsfcT/eImrU9XQuyQq0xmgfEGYVSxHzxnTZQ8E3RIQuHGkQgQVhZc+KM/7HWVD8fHe
	 i+gNn3IRD4zwQ==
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: cfg80211: fix potential requested_regd leak
Date: Mon, 21 Dec 2026 11:53:11 -0500
Message-ID: <20261221171316.1184659-276-sashal@kernel.org>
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

[ Upstream commit a4190accbf7e05496754004bb701fb3e7d04e57f ]

If a custom regdomain is registered by a driver by
calling regulatory_set_wiphy_regd() (the async one)
before the wiphy is registered, and then registration
fails or it's unregistered before the worker ran, we
leak the regdomain. Free it on wiphy free.

Link: https://patch.msgid.link/20261013151817.9c197c4779d4.I983cf65a625fbc99e13b0a2710167157c34b6cd9@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for v7.3.6. It's a one-line fix for a small memory
leak that has existed since v4.0, it applies cleanly, and it carries
essentially no regression risk. The benefit is low, though: the leak
only happens on a failed registration or in a narrow teardown race.

## Phase 1: Commit message

- **1.1 Subject:** `wifi: cfg80211:`, verb "fix". It frees a pending
  driver regdomain request that would otherwise leak.
- **1.2 Tags:** one Link: (patch.msgid.link) and the author's Signed-
  off-by (Johannes Berg, the wireless maintainer). There is no Reported-
  by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3 Body:** a driver calls the async `regulatory_set_wiphy_regd()`
  before the wiphy is registered. If registration then fails, or the
  wiphy is unregistered before the regulatory worker runs, the copied
  regdomain stays in `rdev->requested_regd` and leaks. The symptom is a
  memory leak; no version is mentioned.
- **1.4 Hidden fix?** No. It is an explicit leak fix.

## Phase 2: Diff

- **2.1** One file, `net/wireless/core.c`, +1/-0, in
  `cfg80211_dev_free()`. A surgical change.
- **2.2** Before, `cfg80211_dev_free()` freed `wiphy.regd` and `rdev`
  but not `rdev->requested_regd`. After, it also does
  `kfree(rdev->requested_regd)`.
- **2.3** Bug category: a resource leak on the error and teardown path.
  - `__regulatory_set_wiphy_regd()` (`reg.c:4087-4093`) stores a
    `reg_copy_regd()` copy in `rdev->requested_regd`.
  - Only `reg_process_self_managed_hint()` (`reg.c:3203-3206`) consumes
    it. It runs for rdevs on `cfg80211_rdev_list` (reg_todo, or
    `wiphy_regulatory_register()` at `reg.c:4151`).
  - An rdev that is never registered, or was removed from the list
    first, never has the pointer consumed.
- **2.4 Quality:** obviously correct, and `kfree(NULL)` is safe.
  - There is no double-free path. The pointer is only ever replaced (the
    old value is freed) or set to NULL when consumed, both under
    `reg_requests_lock`.
  - There is no concurrency issue either. `wiphy_unregister()` does
    `list_del_rcu()` plus `synchronize_rcu()` under RTNL (`core.c`
    around 1376-1378). `reg_todo` walks the list under RTNL, so nothing
    can reach the rdev when `cfg80211_dev_free()` runs.

## Phase 3: Git history

- **3.1 Blame:** the producer code comes from b0d7aa59592b ("cfg80211:
  allow wiphy specific regdomain management", Dec 2014, v4.0). The
  consumer was reshaped in a05829a7222e (2021). The leak has existed
  since v4.0.
- **3.2** No Fixes: tag. b0d7aa59592b is the real origin and it is in
  this tree.
- **3.3** Recent `core.c` churn is unrelated (NAN, netns, RTNL
  reduction). This is a standalone patch, not part of a series.
- **3.4** The author is the cfg80211/mac80211 maintainer.
- **3.5** No prerequisites. It only uses an existing field.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds a single v1, "[PATCH wireless-next] …",
  dated 2026-10-13. The saved mbox holds just the patch, with no
  replies, NAKs or stable nominations.
- **4.2** `b4 dig -w`: sent to linux-wireless only, by the maintainer,
  and applied by himself.
- **4.3** No bug report and no Reported-by.
- **4.4** It went through wireless-next into net-next. The "Networking
  for 7.4" pull lists it. `git describe --contains` gives
  v7.4-rc1~136^2~117^2.
- **4.5** A `lei` search for "requested_regd" finds only that pull and
  the pr-tracker reply. There is no stable discussion.

## Phase 5: Semantics

- **5.1** Modified function: `cfg80211_dev_free()`. It is called from
  the wiphy device release path (`wiphy_free()` → `put_device()`).
- **5.2 Producers of the leaked object:** async
  `regulatory_set_wiphy_regd()` callers are ath11k, ath12k, iwlwifi
  mvm/mld (chub MCC update notifications), mt7921/mt7925 and qtnfmac.
  - qtnfmac calls it right after `wiphy_register()`, so a teardown
    before reg_work runs hits the leak window.
  - iwlwifi mld handles firmware notifications during op-mode start,
    before `iwl_mld_register_hw()`, so the pre-registration window is
    plausible there. I did not confirm that a chub notification actually
    arrives then.
- **5.3/5.4** The trigger is a driver probe failure after an async regd
  set, or unregister racing the reg_work. It is not reachable on demand
  by an unprivileged user.
- **5.5** It mirrors the existing
  `kfree(rcu_dereference_raw(rdev->wiphy.regd))` cleanup just above it.

## Phase 6: This tree

- **6.1** `git describe` gives v7.3.6. The buggy code is present:
  `requested_regd` at `core.h:62`, and `cfg80211_dev_free()` lacks the
  free.
- **6.2** `git apply --check` succeeds, hunk at offset -16. The context
  is identical.
- **6.3** The commit is not in this tree and there is no other fix for
  this leak.

## Phase 7: Subsystem

- **7.1** `net/wireless` (cfg80211) is IMPORTANT: it is used by every
  Wi-Fi device.
- **7.2** The subsystem is very active, but this code has been unchanged
  since 2014.

## Phase 8: Impact and risk

- **8.1** Affects users of drivers with self-managed regulatory (Intel,
  Qualcomm ath11k/12k, MediaTek mt792x, Quantenna).
- **8.2** Triggers only on a registration failure or a teardown race. It
  is uncommon and not attacker-controllable.
- **8.3** The failure mode is a leak of one regdomain struct (tens to a
  few hundred bytes) per occurrence. Severity is LOW.
- **8.4** Benefit is low and risk is close to zero (one `kfree` on a
  teardown path, ownership verified). Net positive.

## Phase 9: Synthesis

- **For:** a real leak since v4.0 in core cfg80211, fixed with a one-
  line, obviously correct change by the subsystem maintainer. It is in
  mainline v7.4-rc1 and applies cleanly here.
- **Against:** low severity, a rare trigger, no reported user hit, and
  the maintainer queued it for -next rather than the fixes tree.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS.
  3. Important: weak PASS (a memory leak on probe failure or teardown).
  4. Small: PASS (+1).
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** none applies.
- **Decision:** the fix cannot hurt anything and closes a real leak that
  kmemleak would flag on probe failure. That passes the "keep real fixes
  that are net positive" bar.

## Verification

- [Phase 1] `git show a4190accbf7e0`: tags are a Link: and the author's
  Signed-off-by only.
- [Phase 2] Diff is one added `kfree(rdev->requested_regd)` in
  `cfg80211_dev_free()`.
- [Phase 2] Read `reg.c:3192-3228` (consumer) and `reg.c:4061-4095`
  (producer). Grep confirms the field is written and freed only there.
- [Phase 2] Read `wiphy_unregister()`: `list_del_rcu()` plus
  `synchronize_rcu()` under RTNL, and no flush of reg_work. So the
  "unregistered before worker ran" leak is real and the new `kfree`
  cannot race.
- [Phase 2] Read `wiphy_register()`: many early `return -EINVAL` paths
  come before `wiphy_regulatory_register()`, which is the only
  synchronous consumer on registration.
- [Phase 3] `git blame` traces the producer to b0d7aa59592b (2014). `git
  log -S requested_regd -- net/wireless/core.h` shows the same origin.
- [Phase 3] `git log -- net/wireless/core.c`: no prerequisite found.
- [Phase 4] `b4 dig -a`: single v1, to wireless-next. `b4 dig -m`: the
  thread has no replies. `b4 dig -w`: linux-wireless only.
- [Phase 4] `lei q` for requested_regd: only the "Networking for 7.4"
  pull mentions it.
- [Phase 4] `git describe --contains`: v7.4-rc1~136^2~117^2.
- [Phase 5] `git grep regulatory_set_wiphy_regd`: 6 drivers. Read the
  qtnfmac (async set right after `wiphy_register()`), ath11k (after
  `ieee80211_register_hw`) and iwlwifi mld (op-mode start before
  `register_hw`) call sites.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  applies cleanly at offset -16.
- UNVERIFIED: whether any driver actually hits the pre-registration
  async path in practice. I did not confirm that iwlwifi mld gets chub
  MCC notifications during start. No user report exists.

**YES**

 net/wireless/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index 625cb2c2a05a5..ecfcfa7e8697c 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -1445,6 +1445,7 @@ void cfg80211_dev_free(struct cfg80211_registered_device *rdev)
 	 * can just free it here.
 	 */
 	kfree(rcu_dereference_raw(rdev->wiphy.regd));
+	kfree(rdev->requested_regd);
 
 	kfree(rdev);
 }
-- 
2.53.0

