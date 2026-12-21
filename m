Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874618;
	b=SV6fYQaeFwQGEotgN5vvJhxNVhnkCDUQd6+rjZxTmnzSVFciyC4g5VCHxs5Bc8ByAnZi
	 cqh4DsJHE9hqYUyO4OQZfInbvLRTvE2MxllDoBpcf5D1rkuAEVDLGvlj/6vlhsDkappxl
	 KjSnAdXQtTlzRhdo5LQHiF7CJIuqjJLf5W9eMEeYQG20FBXgbCfquKBORM3TNo6b7wZfQ
	 rhVL96/a7qjBP2UPAFCxR6exvbpBGeVCzOVOXb3/OEEQcQbYYQMn/T1Qo90yA206aSkjZ
	 32w3S7pLLGYr5soMIQ5oDjYfwss0uxCCM+FyFfM8fQSFySrzLiM/YTCR868VpukY9Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fpChiRCT8OYpPjU+YDVLGC1RKMJOT6NeyOHFXjSshWg=;
	b=RIa+ttPXGB0mVw7V3vSKmXmNtT2rL3xYwAnLMGtWK4E+Iua5ZpgGgJLn7FrQWQEYsDV8
	 7BWptYBfpcimr7e5lx5kPTEnzZp4P1DbwdQrsC/EZSCd+EkN9HtUjfXBP2Ibwbeuq7a4c
	 yOMRAaP5w5HjC6Cz6HOcH/Olu+8ky1hLVq98hSTcJIG3Ior7W2l/XzbRkVbkW7yc4KhFs
	 Fxjff9m2PN/odaA3emcl1FtfR/8Vi1WUbLRTE/OcKam9uJeIdhVZ2kNOdPEMrfWr4iGA7
	 W63ODicw8lvKsEPi8oSq7Nn+Vvl6fAH4f8x9H7rr2Ip8vShFMDZlfozCquvw0q7CJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HngsWbD2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873E4606F9DE;
	Mon, 21 Dec 2026 17:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HngsWbD2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14BA81F000DA;
	Mon, 21 Dec 2026 17:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874618;
	bh=fpChiRCT8OYpPjU+YDVLGC1RKMJOT6NeyOHFXjSshWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HngsWbD2eXoNhC1AiONaXcl86CYuT6JuP/dMk5Uq8Xhn7RTXGB4ctqcI+EDDo8vme
	 h0F1m130avqFMu4niqxkbpaNq8e9yOnsBDkeKyUMmv6luXPxV0RN6cb79rYYxpnQDi
	 nu0X8cqD5EE3hos7eUU9WplcHXQJW/oRg835b7RfXtAbPAS+zrDqZ/h86b/AnD7F/J
	 VGdRLV9lKtxqZ+1eBvshLbUdZmToNjYUTrDGbChGCAbjXIvHE2h0QcB6Zw9E1FmhnQ
	 rjG+c/xo7jTkbRb19PJs24o9Jar2dZPQXUtBA9ZBN+DPoLXVsk7J1hSaLgm7mc4pNf
	 Bga80wPAmXi7Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sander Vanheule <sander@svanheule.net>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jonas Jelonek <jonas@jonasjelonek.de>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: pse-pd: realtek-pse-mcu: add gen1 I2C transport
Date: Mon, 21 Dec 2026 12:01:22 -0500
Message-ID: <20261221171316.1184659-767-sashal@kernel.org>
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

From: Sander Vanheule <sander@svanheule.net>

[ Upstream commit ca4bd46de863970281657004c4c536e05cc6b239 ]

Provide the required data for the gen1 raw I2C binding, which like for
gen2 is simply the gen1 protocol data with the native_i2c flag set.

Signed-off-by: Sander Vanheule <sander@svanheule.net>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Acked-by: Jonas Jelonek <jonas@jonasjelonek.de>
Link: https://patch.msgid.link/20261018161248.376205-3-sander@svanheule.net
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for this tree (v7.3.6). The patch adds a match
entry for a new board to a driver that is already in 7.3, so it falls
under the stable "new device ID" exception. It fixes no bug, but it
applies cleanly, touches only 9 lines, and can't change behaviour for
any existing user.

## Phase 1: Commit message

- **1.1 Subject:** subsystem `net: pse-pd: realtek-pse-mcu`. The verb is
  "add" (gen1 raw-I2C transport). It reads like a feature, but the
  change only adds a compatible string to an existing driver.
- **1.2 Tags:** Reviewed-by Kory Maincent (PSE framework co-maintainer);
  Acked-by Oleksij Rempel (PSE maintainer) and Jonas Jelonek (driver
  author); Link to 20261018161248.376205-3; SoB Jakub Kicinski. There
  are no Reported-by, Tested-by, Fixes: or Cc: stable tags.
- **1.3 Body:** gen1 MCUs can be wired with raw I2C framing as well as
  SMBus framing. The kernel already has match data for gen2 + raw I2C,
  so this adds the gen1 equivalent. The cover letter says the Ubiquiti
  UniFi Switch Lite 16 PoE uses gen1 over plain I2C, and that "this is
  sufficient to let the existing code talk to the management MCU". So
  without it, that board's PoE controller has no driver.
- **1.4 Hidden fix?** No. This enables hardware; it fixes no defect.

## Phase 2: Diff

- **2.1 Scope:** 3 files, +9/−1.
  - core.c gains a new `rtpse_mcu_gen1_i2c_data` (gen1 dialect,
    `native_i2c = true`) plus its export, and a comment changes from
    singular to plural.
  - i2c.c gains one `of_device_id` entry, `realtek,pse-mcu-gen1-i2c`.
  - The header gains one extern.
- **2.2 Behaviour:** before, a node with this compatible didn't bind.
  After, it binds and `rtpse_mcu_i2c_probe()` selects
  `rtpse_mcu_i2c_native_ops` because `match->native_i2c` is true. That
  ops set and `rtpse_mcu_dialect_gen1` both already exist, so no new
  logic runs. Nodes with the existing compatibles are untouched.
- **2.3 Category:** (h), a new device ID / match-table entry.
- **2.4 Quality:** trivially correct. It mirrors the existing
  `rtpse_mcu_gen2_i2c_data` exactly. Regression risk for current users
  is essentially zero.

## Phase 3: Git history

- **3.1:** the driver arrived in three commits:
  - 44566e614d84a (core)
  - 4c088d9eb32fe (I2C transport)
  - 5cc93d9897496 (UART transport)

  All three are ancestors of HEAD, from the 7.3 cycle (DT binding
368990e9f6c61).
- **3.2:** there is no Fixes: tag, because nothing is fixed.
- **3.3:** this is patch 2/2. Patch 1/2, 9e6df8d57ee55, is a bindings-
  only YAML change adding the compatible and `ubnt,usw-lite-16-poe-pse`.
  It is not a build or runtime dependency. I found no later commits to
  these driver files on master after this one.
- **3.4:** the author, Sander Vanheule, is a regular Realtek Otto
  platform contributor (realtek-otto watchdog fixes etc.). The driver
  author acked the patch.
- **3.5:** every referenced symbol (`rtpse_mcu_dialect_gen1`, the
  `native_i2c` field, the native ops) exists in this tree, so the patch
  stands alone.

## Phase 4: Mailing list

- **4.1:** `b4 dig -a` finds only v1: "[PATCH net-next 0/2] net: pse-pd:
  Plain I2C transport for Realtek Gen1", 2026-10-18. The applied version
  is that v1.
- **4.2:** reviewers and ackers were the PSE maintainers (Rempel,
  Maincent), the driver author (Jelonek), the DT maintainers on patch 1
  (Krzysztof, Rob), and the netdev maintainers. All replies were acks or
  reviews, with no objections.
- **4.3:** not applicable; there was no bug report.
- **4.4:** the series is 2 patches, and only the binding doc is a
  companion.
- **4.5:** the saved thread has no stable nomination and no stable
  discussion.

## Phase 5: Code semantics

- **5.1:** no functions change; the change is data only (match table and
  match data).
- **5.2–5.4:** `rtpse_mcu_i2c_probe()` is reached only through an OF
  match on the new compatible. It calls `device_get_match_data()`, then
  the `native_i2c` branch, then `rtpse_mcu_register()`. That path is
  identical to the existing gen2-i2c one. Userspace cannot reach it; it
  needs a DT node on that board.
- **5.5:** the same pattern already exists for gen2
  (`rtpse_mcu_gen2_i2c_data`).

## Phase 6: Local tree

- **6.1:** the tree is v7.3.6. All driver files are present and the
  match table has the gen1-smbus, gen2-smbus and gen2-i2c entries.
- **6.2:** `git apply --check` on the upstream patch succeeds
  (APPLY_OK).
- **6.3:** the tree has no gen1-i2c support yet. Neither this tree nor
  master has an in-tree DTS that uses the compatible; it would come from
  downstream (OpenWrt-style) device trees.

## Phase 7: Subsystem

- **7.1:** `drivers/net/pse-pd`, a PoE controller driver for Realtek
  switch SoCs. PERIPHERAL.
- **7.2:** the subsystem is active, and this driver is brand new (7.3).

## Phase 8: Impact and risk

- **8.1 Who is affected:** owners of the Ubiquiti USW-Lite-16-PoE, or
  other gen1-over-raw-I2C boards, running 7.3.y.
- **8.2 Trigger:** only a DT node with the new compatible.
- **8.3 Failure without the patch:** PoE management doesn't work on that
  hardware, because nothing binds. That is a hardware-enablement gap,
  not a crash.
- **8.4 Risk vs benefit:** the benefit is modest (one board family, and
  7.3.y is not an LTS). The risk is essentially zero, since only the new
  compatible reaches the new data. That ratio is the usual one for
  device-ID additions.

## Phase 9: Synthesis

**For backporting:**
- It is a pure ID/match-data addition to a driver already in this tree.
- It reuses existing code paths and is 9 lines.
- The maintainers and the driver author acked it, and the cover letter
  says it is enough to talk to the MCU.
- It applies cleanly.
- It cannot affect existing users.

**Against backporting:**
- It is not a bug fix.
- No in-tree DTS uses the compatible.
- 7.3.y is short-lived, and the audience is small.

**Unresolved:** I could not confirm independent hardware testing beyond
the author's cover-letter statement.

**Stable rules checklist:**
1. Obviously correct: PASS. It mirrors the gen2-i2c data exactly.
2. Fixes a real bug: FAIL as a bug fix; the device-ID exception applies
   instead.
3. Important issue: FAIL; covered by the exception.
4. Small and contained: PASS (+9/−1, one driver).
5. No new features or APIs: PASS. Only a match entry is added; the new
   export is driver-internal.
6. Applies to the local tree: PASS.

**Exception category:** a device ID (OF compatible) addition to an
existing driver. Patch 1/2 (9e6df8d57ee55) is a documentation-only
binding update and is optional.

## Verification
- [Phase 1] Parsed the tags from the commit and from `git show
  ca4bd46de8639`. There is no Reported-by, Tested-by or Fixes:.
- [Phase 2] Read `drivers/net/pse-pd/realtek-pse-mcu-i2c.c`:
  - probe picks the native ops from `match->native_i2c`.
  - the native send/recv ops already exist.
- [Phase 2] Read the `rtpse_mcu_match_data` struct in the header: it has
  `dialect` + `native_i2c` only.
- [Phase 3] `git log` on the driver files: three driver commits
  (44566e614d84a, 4c088d9eb32fe, 5cc93d9897496), all reachable from HEAD
  v7.3.6.
- [Phase 3] `git log master`: companion binding commit 9e6df8d57ee55
  (YAML only); no later driver commits after this one.
- [Phase 3] `git log --author`: author contributes to Realtek Otto code.
- [Phase 4] `b4 dig -a`: v1 only. Saved thread with `b4 dig -m` (11
  messages): cover letter quoted above, acks from Rempel, Jelonek and
  Maincent, DT acks on patch 1, no stable mention, no NAKs.
- [Phase 6] `git describe HEAD`: v7.3.6. The local binding YAML lists no
  gen1-i2c compatible.
- [Phase 6] `git grep` in arch/ (HEAD and master): no DTS uses `usw-
  lite-16` or `pse-mcu-gen1-i2c`.
- [Phase 6] `git format-patch -1 | git apply --check`: clean (APPLY_OK).
- UNVERIFIED: hardware testing beyond the author's cover-letter claim;
  how many users run 7.3.y on this board.

The change is a trivial compatible-string addition to an existing
driver, which qualifies under the device-ID exception with essentially
no regression risk.

**YES**

 drivers/net/pse-pd/realtek-pse-mcu-core.c | 8 +++++++-
 drivers/net/pse-pd/realtek-pse-mcu-i2c.c  | 1 +
 drivers/net/pse-pd/realtek-pse-mcu.h      | 1 +
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pse-pd/realtek-pse-mcu-core.c b/drivers/net/pse-pd/realtek-pse-mcu-core.c
index e64f13ea6e4e3..c70b09ca20122 100644
--- a/drivers/net/pse-pd/realtek-pse-mcu-core.c
+++ b/drivers/net/pse-pd/realtek-pse-mcu-core.c
@@ -986,7 +986,13 @@ const struct rtpse_mcu_match_data rtpse_mcu_gen2_data = {
 };
 EXPORT_SYMBOL_GPL(rtpse_mcu_gen2_data);
 
-/* Same dialect as gen2, but the MCU expects raw-I2C framing. */
+/* Same dialects as above, but the MCU expects raw-I2C framing. */
+const struct rtpse_mcu_match_data rtpse_mcu_gen1_i2c_data = {
+	.dialect = &rtpse_mcu_dialect_gen1,
+	.native_i2c = true,
+};
+EXPORT_SYMBOL_GPL(rtpse_mcu_gen1_i2c_data);
+
 const struct rtpse_mcu_match_data rtpse_mcu_gen2_i2c_data = {
 	.dialect = &rtpse_mcu_dialect_gen2,
 	.native_i2c = true,
diff --git a/drivers/net/pse-pd/realtek-pse-mcu-i2c.c b/drivers/net/pse-pd/realtek-pse-mcu-i2c.c
index b6769ac1d4707..bbded772eddfc 100644
--- a/drivers/net/pse-pd/realtek-pse-mcu-i2c.c
+++ b/drivers/net/pse-pd/realtek-pse-mcu-i2c.c
@@ -128,6 +128,7 @@ static int rtpse_mcu_i2c_probe(struct i2c_client *client)
 
 static const struct of_device_id rtpse_mcu_i2c_of_match[] = {
 	{ .compatible = "realtek,pse-mcu-gen1-smbus", .data = &rtpse_mcu_gen1_data },
+	{ .compatible = "realtek,pse-mcu-gen1-i2c", .data = &rtpse_mcu_gen1_i2c_data },
 	{ .compatible = "realtek,pse-mcu-gen2-smbus", .data = &rtpse_mcu_gen2_data },
 	{ .compatible = "realtek,pse-mcu-gen2-i2c", .data = &rtpse_mcu_gen2_i2c_data },
 	{ /* sentinel */ }
diff --git a/drivers/net/pse-pd/realtek-pse-mcu.h b/drivers/net/pse-pd/realtek-pse-mcu.h
index d75e91669b8fc..5e31dd0993dd2 100644
--- a/drivers/net/pse-pd/realtek-pse-mcu.h
+++ b/drivers/net/pse-pd/realtek-pse-mcu.h
@@ -88,6 +88,7 @@ struct rtpse_mcu_ctrl {
 int rtpse_mcu_register(struct rtpse_mcu_ctrl *pse);
 
 extern const struct rtpse_mcu_match_data rtpse_mcu_gen1_data;
+extern const struct rtpse_mcu_match_data rtpse_mcu_gen1_i2c_data;
 extern const struct rtpse_mcu_match_data rtpse_mcu_gen2_data;
 extern const struct rtpse_mcu_match_data rtpse_mcu_gen2_i2c_data;
 
-- 
2.53.0

