Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874967;
	b=4P8LiFS6hExgF5YYcu7hd5sAe+ORIupGZI/ALH/jE/zriPVlBAd+tkF8argLrSTi0c13
	 3JHCANJJ4I15qGa/1VOYi6AaZcG9OKWx3XvGy0uwaubmQ2cDR1/ZPk0CGmDM/URsmuKeK
	 nX25juJVfJu+Rgsm9jw0GVckkquarXD8HkcSyjgCRmh86pfphASEH2MKfGzNWKtIusdEj
	 nII1bAk+j92yr0PYhUC3W4+ytCFxsMdW8+ZjMCgSxiF6iJ2PW95W6EQVDTAYHQ1e/CVZ0
	 noAjKRs8oK/K5bUeVOfjPRptLeZZzG2spVGrNdTth/u7wKYB8KCOs8Az8tjBD/e445g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=3VOYU0E9TBhJOjU3kx0I0I3m+ACDrY8i+2lQkBQKbck=;
	b=m+roIinf1ZKg5r5Kbhm651AJlpKQsne7AXvb55P8VckPjtXfG8WEQwnuQyiZKCXxpj5B
	 5DiZFc6bimwij3aydCue/9DcsSQlOvQ1LLmTNcl61jTFj5Mw8YoUg4hu18uXwLFJNGWBo
	 DS556DGZ+TpKgX/2m2zh/Kplj2vriuaBhilnalGN8sIPH3Z/uHOxq4LK57zsll/l8fsfH
	 UUv79qPMNfdHMMV6DVrz97JAQqCQj3YBzheZARgaCrXCufbIStbO5MgSkqXbFawyZ/81F
	 6HUNNNPfR6RMB+RHAshO9QF4QO9XOFpU2gC5CqX6yyXN72l2rkzHfu7uwLDh2L0cC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8QSuxCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655576169127;
	Mon, 21 Dec 2026 17:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8QSuxCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E151F000E7;
	Mon, 21 Dec 2026 17:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874967;
	bh=3VOYU0E9TBhJOjU3kx0I0I3m+ACDrY8i+2lQkBQKbck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8QSuxCk5waQYIGaSe9mlBIegrsZYzsRprrkB8fQYf0GkwQRdKK+/U5CvtI6lBPyV
	 31OQP05BPhiOOqC0ssdVnZMEPlArxLrD5RHB4KSD4H6+MR3lcdfk3bN4xDj8JciJip
	 V0XJ1YHM8bhoAhbbDecKoUAPpH8ZQhuUN1hnuJJ7UyaePr3sroNou+irlM2eYchdOa
	 2jJ0uq79grSYTEidNMZUWUXSQrZBJnZlKGl3Yj+K1SapCt4Qhj2DTkqLFLjBAVG0OX
	 Awfb4oXhSod5VGOXBVd8F4aY5kv0s9ZFMjk/xClgCdsy+UNcyrgjKDVUN9iI1o7SOt
	 HoWhTc/z40iyQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	gregory.greenman@intel.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: iwlwifi: fw: reject empty UEFI DSM query bitmap
Date: Mon, 21 Dec 2026 12:04:40 -0500
Message-ID: <20261221171316.1184659-965-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>

[ Upstream commit 567d62c9eadb5e4d1a46e02819a807564d9cda11 ]

Some platforms expose a UEFI DSM table with the expected revision
but with an empty QUERY bitmap, which means no DSM function is
advertised as valid.

Signed-off-by: Pagadala Yesu Anjaneyulu <pagadala.yesu.anjaneyulu@intel.com>
Link: https://patch.msgid.link/20260922144819.fe9c61c887e1.I735e6a67f7fb4903ddeca84f0a2ca5cd062ba1df@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# wifi: iwlwifi: fw: reject empty UEFI DSM query bitmap: backport to the
local 7.3.y tree

**Verdict: YES for this tree (v7.3.6).** The patch fixes a regression
from v7.0, applies cleanly here, and is 6 lines.

The bug: when a laptop's UEFI DSM table has the right revision but an
empty QUERY bitmap, the driver never reads the ACPI DSM values. On those
machines the BIOS settings for 6 GHz, 11be, UNII-4 and similar
regulatory options are silently dropped. Kernels up to v6.19 handled
this case correctly.

## Phase 1: Commit message

- **Step 1.1, subject.** Record: subsystem `wifi: iwlwifi: fw:`, verb
  "reject". It stops the driver from accepting an invalid (empty) UEFI
  DSM table.
- **Step 1.2, tags.** Record: author is Pagadala Yesu Anjaneyulu
  (Intel), committed by Miri Korenblit (iwlwifi maintainer). There is
  one Link: (patch.msgid). There are no Fixes:, Reported-by:, Tested-
  by:, Reviewed-by: or Cc: stable tags.
- **Step 1.3, body.** Record: "Some platforms expose a UEFI DSM table
  with the expected revision but with an empty QUERY bitmap". So real
  platforms ship this table. The message does not spell out the
  consequence; Phase 2 does.
- **Step 1.4, hidden fix?** Record: yes. The function already carries a
  comment saying an invalid UEFI table must fall back to ACPI. This
  patch makes the "empty bitmap" case count as invalid so that fallback
  happens.

## Phase 2: Diff analysis

- **Step 2.1, inventory.** Record: one file, `fw/uefi.c`, +6/-0, all
  inside `iwl_uefi_load_dsm_values()`. It is a single-file surgical
  change.
- **Step 2.2, flow.**
  - Before: with revision OK and QUERY == 0, the function sets
    `dsm_source = UEFI` and `dsm_funcs_valid = BIT(DSM_FUNC_QUERY)`,
    skips every function and returns 0.
  - After: it returns -EINVAL before touching any `fwrt` state.
- **Step 2.3, mechanism.** Record: logic/correctness bug in the cache
  that ACPI and UEFI share.
  - `GET_BIOS_TABLE()` (`fw/regulatory.c:12`) tries UEFI first and falls
    back to `iwl_acpi_get_dsm()` when UEFI returns an error.
  - With the bug, UEFI returns -EINVAL for every func except QUERY. The
    ACPI fallback then sees `dsm_funcs_valid != 0`, treats the cache as
    already loaded, never calls `iwl_acpi_load_dsm_values()`, and
    returns -ENODATA.
  - Result: every OEM DSM setting from ACPI is lost.
- **Step 2.4, quality.** Record: obviously correct. The check sits
  before any state is written, so `dsm_funcs_valid` stays 0 and the ACPI
  load runs. The ACPI path then sets `BIT(QUERY)` itself
  (`fw/acpi.c:241`), so the cache settles after one fallback. Regression
  risk is minimal and limited to machines with an empty UEFI bitmap.

## Phase 3: Git history

- **Step 3.1, blame.** Record: the function body comes from
  `4172db83b0af6` ("wifi: iwlwifi: uefi: cache the DSM functions"),
  which is in v7.0 and not in v6.19. The original UEFI DSM read is
  `fc7214c3c9861` (v6.9).
- **Step 3.2, no Fixes: tag.** Record: I traced the cause myself.
  - `af60fe4b1236d` (acpi: cache the DSM functions, v7.0) and
    `4172db83b0af6` (v7.0) merged the ACPI and UEFI caches into one
    `dsm_funcs_valid` field.
  - In v6.19, `iwl_uefi_get_dsm()` returned -EINVAL per function when
    the bit was missing, and ACPI used its own `acpi_dsm_funcs_valid`.
    So the fallback worked.
  - This is a v7.0 regression, and both v7.0 commits are in this tree.
- **Step 3.3, file history.** Record: no follow-up upstream references
  `567d62c9eadb5`. Later `uefi.c` changes in mainline (GLUI, WRSS/EWSS,
  TLV hardening) are unrelated. The patch is standalone; it was 13/15 in
  an iwlwifi-next batch of independent patches.
- **Step 3.4, author.** Record: regular Intel iwlwifi contributor; the
  patch went in through the maintainer, Miri Korenblit.
- **Step 3.5, dependencies.** Record: none. It only uses
  `data->functions[DSM_FUNC_QUERY]`, `IWL_DEBUG_RADIO` and the existing
  `out:` label.

## Phase 4: Mailing list

- **Step 4.1.** Record: `b4 dig` found `[PATCH iwlwifi-next 13/15]` from
  2026-09-22. There was one revision (v1). The saved thread is the cover
  letter plus 15 patches, with no replies, NAKs or stable discussion.
- **Step 4.2.** Record: sent and committed by the iwlwifi maintainer.
- **Step 4.3.** Record: no bug report is linked. The commit message says
  real platforms have this table layout.
- **Step 4.4.** Record: the series is a batch of independent patches;
  nothing else from it is needed.
- **Step 4.5.** Record: a lore search for the subject only found the
  "Networking for 7.4" pull request. There is no stable-list discussion.

## Phase 5: Code semantics

- **Step 5.1.** Record: `iwl_uefi_load_dsm_values()` is the only
  function changed. Its only caller is `iwl_uefi_get_dsm()`, which
  `iwl_bios_get_dsm()` reaches through `GET_BIOS_TABLE`.
- **Step 5.2, callers of `iwl_bios_get_dsm()`.** Record:
  - `mld/regulatory.c` (LARI config): DISABLE_SRD, 11AX, UNII4,
    ACTIVATE_CHANNEL, ENABLE_6E, FORCE_DISABLE_CHANNELS, EDT, 11BE,
    11BN, UNII_9, REGULATORY_CONFIG, QUERY.
  - `mvm/fw.c`: the same set plus INDONESIA_5G2.
  - `fw/regulatory.c:424`: RFI config.
  - mvm and mld debugfs.
- **Step 5.4, reachability.** Record: runs at every firmware load or
  interface bring-up, but only when `uefi_tables_lock_status >
  UEFI_WIFI_GUID_UNLOCKED` and the UEFI DSM variable has the empty-
  bitmap layout.
- **Step 5.5.** Record: the ACPI path already handles an empty QUERY by
  marking the cache valid after its own load. This patch gives UEFI the
  matching "invalid, so fall back" semantics.

## Phase 6: Local tree

- **Step 6.1.** Record: `git describe` gives v7.3.6. The buggy code is
  present, and `iwl_uefi_load_dsm_values()` is byte-identical to the
  upstream parent of `567d62c9eadb5`.
- **Step 6.2.** Record: `git apply --check` of the upstream patch passes
  cleanly.
- **Step 6.3.** Record: no other fix for this is in the tree.

## Phase 7: Subsystem

- **Step 7.1.** Record: iwlwifi, an important driver used on most Intel
  laptops.
- **Step 7.2.** Record: very active; 13 `uefi.c` commits since v7.0.

## Phase 8: Impact and risk

- **Step 8.1, who.** Record: Intel Wi-Fi laptops with a locked UEFI WiFi
  GUID whose firmware exposes the empty-bitmap DSM table.
- **Step 8.2, trigger.** Record: deterministic on those platforms at
  every firmware init. It is not user-triggered.
- **Step 8.3, severity.** Record: MEDIUM to HIGH functional regression,
  not a crash. The DSM values the OEM set in ACPI are ignored, so the
  firmware gets an empty LARI config. That can disable 6 GHz, 11be,
  UNII-4 or SRD settings the BIOS enables for those platforms.
- **Step 8.4, risk/benefit.** Record: 6 lines, an early return before
  any state change. The fixed behavior matches v6.19 and earlier, and
  matches the design comment. Benefit is moderate, risk very low, so the
  ratio is favourable.

## Phase 9: Synthesis

**For backporting:**
- Fixes a regression introduced in v7.0 that is present in this tree.
- Real platforms are affected, per the commit message.
- Tiny, obviously correct, standalone, applies cleanly.
- Merged by the maintainer.
- Restores the pre-7.0 ACPI fallback.

**Against:**
- No crash.
- No user bug report is linked.
- The commit message does not state the user-visible symptom.

**Stable rules checklist:**
1. Obviously correct: PASS.
2. Real bug: PASS (the ACPI fallback is blocked).
3. Important: PASS, borderline (a functional regression in
   regulatory/band enablement).
4. Small: PASS (+6 lines).
5. No new features: PASS.
6. Applies to this tree: PASS (clean).

**Exception category:** close to a platform-firmware quirk workaround.

## Verification

- [Phase 1] Read the commit message (`git show 567d62c9eadb5` in
  ~/linux, which is in origin/master at v7.4-rc5): only SoB and Link
  tags.
- [Phase 2] Read `fw/uefi.c` and `fw/acpi.c` in this tree. Confirmed
  `GET_BIOS_TABLE` falls back to ACPI on error, `iwl_acpi_get_dsm()`
  skips loading when `dsm_funcs_valid != 0`, and the UEFI path sets
  `BIT(QUERY)` even when the bitmap is empty.
- [Phase 3] `git blame` shows the body comes from `4172db83b0af6`, which
  is in v7.0 and not in v6.19. `af60fe4b1236d` (v7.0) is also in this
  tree.
- [Phase 3] `git show v6.19:.../uefi.c` and `acpi.c`: confirmed the old
  UEFI code returned -EINVAL per function and ACPI used a separate
  `acpi_dsm_funcs_valid`, so the fallback worked before 7.0.
- [Phase 3] `git show 4172db83b0af6 -- runtime.h`: the shared
  `dsm_funcs_valid` now covers EFI too.
- [Phase 3] No upstream commit references `567d62c9eadb5`.
- [Phase 4] `b4 dig -c 567d62c9eadb5 -a`: v1 only, 13/15 of the iwlwifi-
  next 2026-09-22 batch. The thread mbox has 16 messages (cover plus 15
  patches) and no replies.
- [Phase 4] `lei q` subject search: the only real hit is the "Networking
  for 7.4" pull request. Three stable release mails also matched the
  query, but grepping them shows they do not mention this commit.
- [Phase 5] `grep iwl_bios_get_dsm(`: callers in mvm/fw.c,
  mld/regulatory.c, fw/regulatory.c and debugfs.
- [Phase 6] `git describe HEAD` gives v7.3.6. The function matches
  upstream's pre-image exactly, and `git apply --check` passed.
- [Phase 6] With CONFIG_ACPI=n, the `iwl_acpi_get_dsm` stub returns
  -ENOENT, so the UEFI table is re-read on each call. That is harmless
  and the same as pre-7.0 behavior.
- UNVERIFIED: which platforms ship this layout, and exactly which
  features users lose (depends on each platform's ACPI DSM contents).
  That the loss reaches users is an inference from the code path; no bug
  report confirms it.

**YES**

 drivers/net/wireless/intel/iwlwifi/fw/uefi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/uefi.c b/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
index bf6a31e6f1499..7c290b526383d 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/uefi.c
@@ -915,6 +915,12 @@ static int iwl_uefi_load_dsm_values(struct iwl_fw_runtime *fwrt)
 				data->revision);
 		goto out;
 	}
+	if (!data->functions[DSM_FUNC_QUERY]) {
+		IWL_DEBUG_RADIO(fwrt,
+				"UEFI DSM query bitmap is empty, revision:%d\n",
+				data->revision);
+		goto out;
+	}
 	fwrt->dsm_revision = data->revision;
 	fwrt->dsm_source = BIOS_SOURCE_UEFI;
 
-- 
2.53.0

