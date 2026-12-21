Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873958;
	b=aieK5h4QSol+8KizPfEwAkhsNgY2D+k0CqbDyTb/bXbBDBYWKsCT0Tsgl7E0X6FnWDIO
	 /GLBAxZV7feAMjSdbSXr+AxzYiLDBUhAWx4q8DgelBFEOtjk/6hTImwNxiE4UyuXhkWqx
	 mQMKQ88Ih4z97DGl2287mArNAoJ/FmN58KcRH3t1mzM1rhZ7XLn9s7swR6Q63VoEDWKDc
	 tBFmn9gdfhgwgTGkRCR2n3WWNwsoZLTFc5uJJyEuguxZpLg7cKO19sALN8r6UApdg9JjT
	 sy+/kD3kySjlXF2KycWJEqXIZJFiFfTegvJ+mXQ8FbIL1YWA7PUApexukIZ9dG97W4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873958;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ay2UOm/JQrPk+vIl9SIhP1WqJQsHMXpHuTmY+SoiEqE=;
	b=cqAsg5hkhfUqZNCbrrr53vIeEwTksZm3A5ctjiP+aRSThCHrfAPlqnPDkN4jpZOgkosi
	 UBnEMPfMWvLdNMtRfN8KHMUZf4g2BwYc524TKlpsrhy4iGqr0I1iKtoYfZTX4D8liTwfT
	 tdU36IEz3G4LjHEnm+1wdtTEIdDbjlCbFxDPHjJZFUB3B3LwAcrAWMiABDNhcVgNUDei6
	 lRrOf00nxqEDGp9FwAxPjo7UmnK/ZdxVjjN8VmV0vYoaNZhEVKRlxrykEG9906L6QB1UW
	 tzTOBFV9yULatqwoxyufaK1fFlhswqYjVRCY9jT43vEiUjBXV963BLA8E9YhKwcm0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTJcygxO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CCF608A8E6;
	Mon, 21 Dec 2026 17:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTJcygxO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF261F000DB;
	Mon, 21 Dec 2026 17:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873957;
	bh=ay2UOm/JQrPk+vIl9SIhP1WqJQsHMXpHuTmY+SoiEqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZTJcygxOY+12Su+UGXbu5CS9hFO0UoIc7KWgDCQ3QNXAecE9Mxj+ohn0hHkBOHAid
	 K0yawvp5dzpGzF8huJXtfhXbxuHvzEfPlZvNt2qFiXzd97C6hLcg+l8kJPO1UI3Gu3
	 mHg0O7erLF6IHYG+rx9tImIgXtF5LqOoROzKI+yQNtAZCSXWkslcwpf6rytiJPhwtt
	 ils4Zvz17NKIqy7h6ifM7ANX9bSZPVyFDcrWiZi/EExKXX5GHXHV+sjrphvteHITaD
	 vUqaybIWIRUkul+siM+m9iRRc4L1eJSkVFZrX6KHD77GwAY6DV0xoucHP44hs0T0VG
	 yZUgvqp+23iKg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	Larry.Finger@lwfinger.net,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	b43-dev@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: b43legacy: work around stack frame size warning
Date: Mon, 21 Dec 2026 11:55:22 -0500
Message-ID: <20261221171316.1184659-407-sashal@kernel.org>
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

From: Arnd Bergmann <arnd@arndb.de>

[ Upstream commit f07554557ff2dacb36e05343e54a3323d0e010e6 ]

I came across a rare warning in the b43legacy driver while building
randconfig kernels using clang-21.1.8, with KASAN enabled:

drivers/net/wireless/broadcom/b43legacy/main.c:3250:12: error: stack frame size (1392) exceeds limit (1280) in 'b43legacy_wireless_core_init' [-Werror,-Wframe-larger-than]
 3250 | static int b43legacy_wireless_core_init(struct b43legacy_wldev *dev)
      |            ^

There are no actual large variables on the stack here, just excessive
spills, and the code looks fine otherwise, so this is really an
optimization quirk in the compiler. Marking the prepare_phy_data_for_init()
function as noinline completely avoids the issue, with no function in
this file using more than 200 bytes of stack space, same as without KASAN.

Link: https://pastebin.com/raw/KpV124Ep # .config
Link: https://pastebin.com/CxWfsBN0 # assembler output, truncated
Signed-off-by: Arnd Bergmann <arnd@arndb.de>
Link: https://patch.msgid.link/20260925130749.4191347-1-arnd@kernel.org
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Answer: YES.** This is a build fix for 7.3.6. It applies cleanly,
changes no runtime behaviour, and fixes a `-Wframe-larger-than` build
error with clang-21 and KASAN. Main limitation: the error needs an
uncommon randconfig, so the benefit is small, but the risk is close to
zero.

## Phase 1: Commit message

**Step 1.1 (subject)**
- Subsystem: `wifi: b43legacy:`
- Verb: "work around"
- Claimed intent: avoid a clang-21/KASAN stack frame size error in
  `b43legacy_wireless_core_init()`.

**Step 1.2 (tags)**
- Signed-off-by: Arnd Bergmann (author).
- Signed-off-by: Johannes Berg (wireless maintainer, applied it).
- Two pastebin `Link:` tags: the `.config` and the assembler output.
- `Link:` to patch.msgid 20260925130749.4191347-1-arnd@kernel.org.
- No Fixes:, Reported-by:, Reviewed-by:, Tested-by: or Cc: stable.

**Step 1.3 (body)**
- Symptom: `error: stack frame size (1392) exceeds limit (1280) in
  'b43legacy_wireless_core_init' [-Werror,-Wframe-larger-than]`.
- Seen with clang-21.1.8 and KASAN in a randconfig build.
- Cause, per the author: no large stack variables; clang inlines the
  helper and spills a lot of registers.
- Effect of the fix, per the author: no function in the file uses more
  than about 200 bytes of stack.

**Step 1.4 (hidden fix?)** No runtime bug is hidden here. It is a plain
build fix.

## Phase 2: Diff analysis

- **Step 2.1:** one file, +2/−1. Only the declaration of
  `prepare_phy_data_for_init()` in `main.c` changes. A single-line
  surgical change.
- **Step 2.2:** `static void` becomes `static noinline_for_stack void`.
  The function body is identical. The only effect is that the compiler
  can no longer inline it into `b43legacy_wireless_core_init()`.
- **Step 2.3:** build fix (an error under `CONFIG_WERROR`, otherwise a
  warning). The 1280 limit is the `FRAME_WARN` default for `!64BIT`, so
  with default settings this hits 32-bit builds only.
- **Step 2.4:** obviously correct. `noinline_for_stack` is the usual
  annotation for this. The function runs once per core init and is not
  hot, so an extra call costs nothing measurable. Regression risk is
  essentially zero.

## Phase 3: Git history

- **Step 3.1:** blame shows `prepare_phy_data_for_init()` dates from
  75388acd0cd827 (Larry Finger, 2007). The code exists in this tree
  unchanged.
- **Step 3.2:** no Fixes: tag. The trigger is compiler behaviour
  (clang-21), not a kernel commit.
- **Step 3.3:** recent changes to the file in this tree are treewide
  `kmalloc_obj` conversions and mac80211 API changes. None touch this
  function. The fix is standalone.
- **Step 3.4:** Arnd Bergmann routinely sends compiler warning and build
  fixes. Sibling fixes of the same kind under `drivers/net/wireless`:
  - 0e7facea6da2b "wifi: iwlegacy: work around excessive stack usage on
    clang/kasan"
  - 2baacfe833460 "wifi: rtlwifi: avoid stack size warning for
    _read_eeprom_info"
- **Step 3.5:** no prerequisites. `noinline_for_stack` already exists in
  this tree and is used, for example, in `brcmfmac/pcie.c:1684`.

## Phase 4: Mailing list

- **Step 4.1:** `b4 dig` found the submission at
  https://patch.msgid.link/20260925130749.4191347-1-arnd@kernel.org.
  Only v1 exists, so the applied version is the only version. The thread
  (fetched with lei) has no replies: no review comments, no NAKs, no
  stable nomination.
- **Step 4.2:** recipients included linux-wireless, b43-dev,
  llvm@lists.linux.dev, Nathan Chancellor, Nick Desaulniers, Bill
  Wendling, Justin Stitt and Kees Cook. Johannes Berg applied it.
- **Step 4.3:** no bug report. Arnd found it in his own randconfig
  builds.
- **Step 4.4:** single patch, not part of a series.
- **Step 4.5:** no stable discussion found in the thread.

## Phase 5: Code semantics

- **Step 5.1:** one function annotated, `prepare_phy_data_for_init()`.
- **Step 5.2:** its only caller is `b43legacy_wireless_core_init()`
  (main.c:3286). That function is called from main.c lines 2620, 3464,
  3575 and 3951 (core init, start, restart and resume paths).
- **Step 5.3:** the helper only fills fields of `dev->phy` with default
  values and calls the `b43legacy_default_*` helpers.
- **Step 5.4:** runtime reachability is irrelevant here. The problem is
  at compile time.
- **Step 5.5:** the same clang/KASAN stack-usage workaround pattern has
  been applied to other wireless drivers (the iwlegacy and rtlwifi
  commits above).

## Phase 6: Local tree

- **Step 6.1:** the tree is v7.3.6, and the affected code is present at
  main.c:3210.
- **Step 6.2:** `git apply --check` of the upstream diff succeeds, so it
  applies cleanly.
- **Step 6.3:** no other workaround for this warning is in the tree.

## Phase 7: Subsystem

- **Step 7.1:** a legacy Broadcom wireless driver. Peripheral.
- **Step 7.2:** low activity. The file only receives treewide changes.

## Phase 8: Impact and risk

- **Step 8.1:** affects people building `CONFIG_B43LEGACY` on 32-bit
  with clang-21+ and KASAN. That mainly means randconfig and CI
  builders.
- **Step 8.2:** a build-time trigger only. It becomes a hard failure
  under `CONFIG_WERROR`, which defaults on with `COMPILE_TEST`, or with
  `W=e`.
- **Step 8.3:** the build fails. Severity MEDIUM for affected builders;
  there is no runtime impact.
- **Step 8.4:** benefit is low to moderate: a build fix for a supported
  compiler. Risk is close to zero: one annotation, no logic change. The
  trade is favourable.

## Phase 9: Synthesis

**Evidence for**
- A real build failure with a current, supported clang under `-Werror`.
- Falls in the build-fix exception category.
- A one-token, obviously correct change from an expert in this kind of
  fix, applied by the subsystem maintainer.
- Applies cleanly to 7.3.6.

**Evidence against**
- Only shows up in an uncommon config (32-bit, clang-21, KASAN).
- Nobody else reviewed it.

**Unresolved:** whether the sibling iwlegacy and rtlwifi workarounds
were taken into stable. Not verified, and not relied on for the verdict.

**Step 9.2: stable rules checklist**

| # | Rule | Result |
|---|------|--------|
| 1 | Obviously correct | PASS: annotation only, function body unchanged
|
| 2 | Fixes a real bug | PASS: a real `-Werror` build failure |
| 3 | Important issue | PASS under the build-fix category; no runtime
severity |
| 4 | Small and contained | PASS: 2+/1− |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS: clean apply |

**Step 9.3 (exception category):** build fix.

**Step 9.4 (decision):** YES, for the reasons above.

## Verification

- [Phase 1] Read the commit with `git show` on f07554557ff2d. Confirmed
  the tags listed above and no Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Diff: annotation change only, function body untouched.
- [Phase 2] `lib/Kconfig.debug`: `FRAME_WARN` defaults to 1280 for
  `!64BIT` and 2048 for 64BIT. `init/Kconfig`: `WERROR` defaults to
  `COMPILE_TEST`.
- [Phase 3] `git blame` on main.c:3210-3215: the code is from
  75388acd0cd827 (2007).
- [Phase 3] `git log` on main.c: no related changes in 7.3.6. `git
  describe --contains` places the upstream commit at next-20260928.
- [Phase 3] `git grep noinline_for_stack`: the macro exists and is used
  in `brcmfmac/pcie.c`.
- [Phase 4] `b4 dig -a`: only v1. `b4 dig -w`: recipients as listed. lei
  fetch of the thread: no replies.
- [Phase 5] grep of main.c: one caller of the helper (line 3286);
  `b43legacy_wireless_core_init()` called at lines 2620, 3464, 3575 and
  3951.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream diff succeeds.
- UNVERIFIED: the stack size numbers (1392 bytes, about 200 bytes after
  the fix). I did not reproduce the build; they come from the commit
  message.
- UNVERIFIED: whether the sibling iwlegacy and rtlwifi workarounds went
  to stable.

**YES**

 drivers/net/wireless/broadcom/b43legacy/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/b43legacy/main.c b/drivers/net/wireless/broadcom/b43legacy/main.c
index 6b3e0b2bbca7d..dfff3710dea3d 100644
--- a/drivers/net/wireless/broadcom/b43legacy/main.c
+++ b/drivers/net/wireless/broadcom/b43legacy/main.c
@@ -3207,7 +3207,8 @@ static void b43legacy_wireless_core_exit(struct b43legacy_wldev *dev)
 	ssb_bus_may_powerdown(dev->dev->bus);
 }
 
-static void prepare_phy_data_for_init(struct b43legacy_wldev *dev)
+static noinline_for_stack void
+prepare_phy_data_for_init(struct b43legacy_wldev *dev)
 {
 	struct b43legacy_phy *phy = &dev->phy;
 	int i;
-- 
2.53.0

