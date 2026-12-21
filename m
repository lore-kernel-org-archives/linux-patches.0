Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874323;
	b=02DWL0izH1gsogxyf1jH/3DrFLAHXka+DZRSj4p+zotFcs66Vq8UPoSCxllHXqc0USpb
	 olVlfwSbhIMZQchCEUbrkStX8RhG42kxZWGosjlV7NbgyS0Nc1S5JB90CUr9bBMmUSyWi
	 pLUVps5LyLBSa4jobVzCOqtLtUuLsaXnNv31rCmmPleTWHouRkB0HgUxrhuHtOSKtl2hd
	 azJf0aLOEJhk+3oI5gbYzlHAJV0o9os4YQ8winWgW4QdGva3pxxfmY00zmJJmjY44eSkF
	 fdr1ZrnmxRhG0iYGKfIvHeK+fkp+ROPL53OUQC6kZInPMoD0bvgTf3cujne2ZjsyVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HFXuqtUCSsaeLhg39C9Wz0jj3ievgbvlfYY9m76x5f8=;
	b=tAd7QnCZ/N7GWSFzZNLKPF7wvEUwljOQHUhC9AFUwsIOicrEwZOgdMeJbv2vNXlx5cBW
	 GAX6H5cg08cHHSWY1zaddwQMY7vQBKLuFTMkJmabZFIYPICZ17HniLxxOnMmDHAmwQLsE
	 X2Nk0XRsJo2QyOzRij/apS5phXYh7PUswp7eCeuQIcPjAj8dgW0THXmnfrWz5gh6B0hq+
	 uMVTlFxoyCT4AqRVHLNpUFsQmZX8FROoiGe/3knc74wlbnB7ge4OYC/O+0Il1TOsU2ACT
	 anVhleBADr8/CLZ403SPgZ/GjK2F5sS7yGZfCkL+hzeehmfO3WH3dUlip/tzw5ERJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L69KM1Xr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF156107F19;
	Mon, 21 Dec 2026 17:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L69KM1Xr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B611F000DA;
	Mon, 21 Dec 2026 17:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874323;
	bh=HFXuqtUCSsaeLhg39C9Wz0jj3ievgbvlfYY9m76x5f8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L69KM1XrmMwmJPOGIkoaUj2cViiRNwaYv6BnG8cY3VDFmU/zc+nUn0HmbPIUN1knf
	 1xlW8vXYV8/4TShH9S7C6y+8UTxtNBtPyIk8MMrDJq6XZVOhRWSvVvSx6T9kFy9d70
	 Fqxadup2riSdexZxhPMcswx1vPTvHss88/IDgxV7dyZ1gpb33pl7STQwuAE9vfN824
	 96/zRj6nCAJBM8H8wMSOtj1m0kRGE5wvgaQDyk0UOy+HqVcdakGPMIgbopWYGr5ZAn
	 HZDhLG1iVODLlUxWD11qar/gWSCZtWcGvXD2EJqxeKKEHo8e3VHvKqEJyqwgRs9LZR
	 y4odHCqR7YoVA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jun Yan <jerrysteve1101@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/panel-edp: Add BOE NV140FHD-N43 panel
Date: Mon, 21 Dec 2026 11:58:35 -0500
Message-ID: <20261221171316.1184659-600-sashal@kernel.org>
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

From: Jun Yan <jerrysteve1101@gmail.com>

[ Upstream commit d81e2537f8082cf416e3de7bcf758191e8ef771b ]

Add the BOE NV140FHD-N43 14.0" 1920x1080 eDP panel found in the
Sunniwell Z96A.

raw EDID:

00 ff ff ff ff ff ff 00 09 e5 f4 03 00 00 00 00
13 1c 01 04 a5 1f 11 78 02 3f 62 94 5e 56 94 28
21 4f 58 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 c8 36 80 cc 70 38 14 40 30 20
36 00 35 ae 10 00 00 1a 86 24 80 cc 70 38 14 40
64 64 44 05 35 ad 10 00 00 1a 00 00 00 fe 00 53
54 41 52 52 59 0a 20 20 20 20 20 20 00 00 00 fe
00 4e 56 31 34 30 46 48 44 2d 4e 34 33 0a 00 97

Timings are a bit of a guess based on other similar panels.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
[dianders: Added note about timings being a guess]
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20261011164417.151770-1-jerrysteve1101@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: YES.** This adds one panel ID to the table of an existing
driver, applies cleanly to 7.3.6 and can't affect any other hardware.

## Phase 1: Commit message
- **1.1** Subsystem `drm/panel-edp`. Verb "Add". It adds an ID-table
  entry for the BOE NV140FHD-N43 panel (14", 1920x1080) used in the
  Sunniwell Z96A.
- **1.2** Tags: Signed-off-by Jun Yan (author). Reviewed-by and Signed-
  off-by Douglas Anderson, the panel-edp maintainer, who applied it.
  Link:
  patch.msgid.link/20261011164417.151770-1-jerrysteve1101@gmail.com.
  There are no Reported-by, Tested-by, Fixes or Cc: stable tags.
- **1.3** The body gives the raw EDID. It decodes to vendor BOE (`09
  e5`), product 0x03f4 and name "NV140FHD-N43". The author notes the
  timings are a guess based on similar panels.
- **1.4** It is not a disguised fix in the usual sense. It belongs to
  the "new device ID for an existing driver" exception class. See the
  user-visible effect in Phase 5.

## Phase 2: Diff
- **2.1** One file, `drivers/gpu/drm/panel/panel-edp.c`, +1/-0, in the
  `edp_panels[]` table only.
- **2.2** Before: an eDP panel reporting BOE 0x03f4 is unknown. After:
  it matches and uses `delay_200_500_e50`.
- **2.3** Category (h): a hardware ID-table entry.
- **2.4** The change is obviously correct. The entry only matches BOE
  0x03f4, which has no other entry in this tree. It uses an existing
  delay struct and adds no code path.

## Phase 3: Git history
- **3.1** `delay_200_500_e50` dates from 5540cf8f3e8dac (2021) and is
  present here at line 1787. The detection and table machinery has been
  in place for years.
- **3.2** There is no Fixes: tag, so nothing to follow.
- **3.3** The upstream commit d81e2537f8082 is in v7.4-rc1 (via drm-
  next-2026-10-21). Between this tree and its parent, only other panel-
  ID additions touched the file (Sharp LQ138P1JX61, BOE NV140FHM-T0A,
  CSOT MNE007QB1-1, and others). None is a prerequisite.
- **3.4** The author is an occasional contributor. The reviewer and
  committer is the subsystem maintainer.
- **3.5** No dependencies.

## Phase 4: Mailing list
- **4.1** `b4 dig` found one revision (v1) of a single standalone patch.
  The applied version is the latest.
- **4.2** Doug Anderson questioned the low product ID (0x03f4) and the
  "STARRY" string in the EDID. He asked where the timings came from and
  said none of this was necessarily blocking.
  - The author said there is no datasheet. They used the NV140FHM-N43
    sheet and found the same EDID in the third-party linuxhw/EDID
    database (BOE03F4).
  - Doug corrected the author's reading of the enable delay to 50 ms.
    That matches the committed entry (`delay_200_500_e50`).
  - No NAKs.
- **4.3** No bug report is linked. The linuxhw entry suggests the panel
  appears in more than one machine (UNVERIFIED beyond the author's
  statement).
- **4.4** Standalone, not part of a series.
- **4.5** No stable-specific discussion found.

## Phase 5: Code semantics
- **5.1–5.3** No function is modified. The table is read by
  `find_edp_panel()`, which `panel_edp_probe()` calls at line 820 after
  reading the EDID base block.
- **5.4** When no entry matches (lines 829–833), the driver:
  - fires a `WARN_ON` splat;
  - logs "Unknown panel %s %#06x, using conservative timings";
  - falls back to conservative timings (2000 ms unprepare, 200 ms
    enable).

  So on this hardware today, every boot produces a WARN backtrace and a
slower panel power sequence. With `panic_on_warn` set, the WARN means a
panic.
- **5.5** The same pattern applies to every other ID entry in this
  table.

## Phase 6: This tree
- **6.1** The tree is v7.3.6. The driver, the BOE section,
  `delay_200_500_e50` and the WARN_ON fallback are all present. There is
  no existing 0x03f4 entry.
- **6.2** `git apply --check` of the upstream patch on this tree
  succeeds.
- **6.3** No equivalent entry is already present.

## Phase 7: Subsystem
- **7.1** DRM panel driver, peripheral. It affects only devices with
  this exact panel.
- **7.2** The file is very active, mostly with ID additions. Such
  additions are a routine stable category.

## Phase 8: Impact and risk
- **8.1** Affects users of this specific panel only (Sunniwell Z96A and
  any other device with BOE 0x03f4).
- **8.2** Triggered on every boot or probe on that hardware. It is not
  user-triggerable on other systems.
- **8.3** Without the entry: a WARN splat on every probe (a panic under
  `panic_on_warn`) and non-optimal, slower power timings. MEDIUM
  severity.
- **8.4** The benefit is moderate for affected users. The risk is close
  to zero: one table row, matched only by this panel ID. Timings are
  guesses, but they were reviewed and the author says they work on the
  hardware.

## Phase 9: Synthesis
**For:** it is a device ID added to an existing driver, which is an
explicit stable exception. It is one line, maintainer-reviewed, removes
a WARN splat on real hardware and applies cleanly.

**Against:** the timings come from a datasheet for a similar panel, not
this one. There is no DT for the Sunniwell Z96A in this tree or in
mainline, so its users presumably carry their own DT (UNVERIFIED).

**Stable rules checklist:**
1. Obviously correct: PASS (one table row, reviewed by the maintainer).
2. Real issue: PASS (unknown-panel WARN and fallback timings on real
   hardware).
3. Importance: PASS under the device-ID exception.
4. Small: PASS (+1 line).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (`git apply --check` succeeds).

**Exception category:** device ID or quirk addition to an existing
driver.

## Verification
- [Phase 1] Read the upstream commit d81e2537f8082 with `git show`. Tags
  are as listed. Decoded the EDID vendor/product as BOE 0x03f4.
- [Phase 2] The diff is +1 line in `edp_panels[]` only (`git show
  --stat`).
- [Phase 3] `git blame`: `delay_200_500_e50` came from 5540cf8f3e8dac
  (2021). `git describe --contains` puts the commit in drm-
  next-2026-10-21, and `merge-base --is-ancestor` confirms it is in
  v7.4-rc1. Intermediate commits in the file are only unrelated panel
  additions.
- [Phase 4] `b4 dig -c` found the thread. `b4 dig -a` shows only v1. I
  read the mbox: Doug's questions, the author's datasheet and linuxhw
  answer, and Doug's correction of enable to 50 ms, which matches the
  commit.
- [Phase 5] Read `panel_edp_probe()` lines 800–845: an unmatched ID
  gives `WARN_ON` plus conservative timings.
  `panel_edp_set_conservative_timings()` uses 2000 ms unprepare and 200
  ms enable.
- [Phase 6] `git describe HEAD` is v7.3.6. `grep` finds no existing
  0x03f4 entry. `git apply --check` gives APPLY_OK.
- [Phase 7] `git grep z96a` finds no in-tree DT for the board, here or
  in origin/master.
- UNVERIFIED: how many shipping devices use this panel beyond the
  author's board and the one linuxhw EDID entry.

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index e850fa0741470..b9fe9a3c10fea 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2004,6 +2004,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0xd497, &delay_200_500_e50, "B120XAN01.0"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0xf390, &delay_200_500_e50, "B140XTN07.7"),
 
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x03f4, &delay_200_500_e50, "NV140FHD-N43"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0607, &delay_200_500_e200, "Unknown"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0608, &delay_200_500_e50, "NT116WHM-N11"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0609, &delay_200_500_e50_po2e200, "NT116WHM-N21 V4.1"),
-- 
2.53.0

