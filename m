Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873459;
	b=nW7tDQH1L6iJ+gzA5XDrp8p/JYG5LZ09RChp2WOW1a7ndkugIyjKIevlYiklcvxEjGEs
	 S8yeMYE+X59jNXjcP4bUQ9OCRe1Cxqqh779XGYGdFDYY0fVrUCyTy7eyOF0R4waG4/eXz
	 AxyHY7d/LbULAs1faf0jgqo0bvdwuM7MA4XdUmQfciqkYOMtxUeFBpCMjUe+bWq37ZWHy
	 pWRvfaQvoohl/6FqwEshcbwL9lezUzxxpEmZJsiAkxi9r/iAGxFsOwzxXQvCLuu6t74hW
	 XsV3BEOr+m3P65YLcBBRpwm5oEI7cfgLZ90N+kOKFX2OoGnGBfcjJbMBder+S3N87DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873459;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=/Fx3EIlJUnFKI9ekXDLOa2Y8Pjdzntex/xgmb9da+gU=;
	b=ITXEaoi+8n9CplQfePGq3ftA02PdBbbYQFgsxhyuIZA2Zdc8E6Xd18OccUNEkBMypLEI
	 H3AAITLWIXWTtPmp7UZNb4cqPKQPwvMJsTqRxbp9d6vt5cBxdLSHGN1/fuBcbQ852vejl
	 +J56fb/dxqP54rzKnufd3QqkqDK8I8bbRFphuYuc2Fl9KduEPD/Pt4uJwU7d+8kbYc5p7
	 0lUXkE416F7kmMLHLOJCkR8JftSILDE2SHBLN+VIg1V+2cAnu+u5FiAk/ZubePwgtCQsC
	 L/SHuhnFyrBgjCISR2g6XewLeRd28+B2GWqVdUBTzdGcVOyeaWJ031P2kXI3Iq9Ux8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQRTWsS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18E6606B98B;
	Mon, 21 Dec 2026 17:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQRTWsS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247B91F000DB;
	Mon, 21 Dec 2026 17:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873459;
	bh=/Fx3EIlJUnFKI9ekXDLOa2Y8Pjdzntex/xgmb9da+gU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AQRTWsS3rDTBoVGPcb8ibyrWudh5WSKj7t/4jksdunQCkSf/KbQp81RJWmbNfExo0
	 T9D5NGUp1u7YIpSw2sDS/OtBxshSuXOuk58xeducDIr85klr0D7n9fqXxn6zE7kwbx
	 F1hlVGgeS0dgKRMP1HeiehvTzcPJHI1I0ZhAN7gUAEhPNYVGWNPI5lZNxtggFfil/W
	 liS0DDQZPylWfuUFSaUMRu6LUhVen7CObFo/aomuZpKub1Y1nKnY39+VMFK2UAAEuK
	 0E6StUZGrWblgwlxnVKX4iSd0+fPf7+OD/rSmx1U6sk1fyOO3CBquj7VPUzyM5k4Kw
	 Qg2uctWzSW6jg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: natsemi: xtsonic: make probe function static
Date: Mon, 21 Dec 2026 11:50:55 -0500
Message-ID: <20261221171316.1184659-140-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit 26a8396802ea06c27c014f6d40eaa5ac4ef99a7a ]

Avoid a build warning by making the probe function static:

drivers/net/ethernet/natsemi/xtsonic.c:200:5: warning: no previous prototype for 'xtsonic_probe' [-Wmissing-prototypes]
  200 | int xtsonic_probe(struct platform_device *pdev)

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261008183013.3223131-1-rdunlap@infradead.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

No xtensa cross-compiler is installed, so I couldn't reproduce the
warning by building. Here is the analysis from the source and history
checks.

## Phase 1: Commit message

**Step 1.1.** Record: [net: natsemi: xtsonic] [make … static] Make
`xtsonic_probe()` static to silence a `-Wmissing-prototypes` warning.

**Step 1.2.** Record: tags are SoB Randy Dunlap (author), Reviewed-by
Björn Töpel, Link to
patch.msgid.link/20261008183013.3223131-1-rdunlap@infradead.org, and SoB
Paolo Abeni (netdev maintainer who applied it). There is no Fixes:,
Reported-by:, Tested-by: or Cc: stable.

**Step 1.3.** Record: the body quotes one compiler warning, `no previous
prototype for 'xtsonic_probe' [-Wmissing-prototypes]` at xtsonic.c:200.
It describes no runtime symptom and names no kernel version.

**Step 1.4.** Record: this is not a hidden runtime fix. It is a build-
warning fix, which is a listed exception category.

## Phase 2: Diff

**Step 2.1.** Record: one file, +1/−1. Only the signature of
`xtsonic_probe()` changes. It is a single-line, single-file change.

**Step 2.2.** Record: before, `xtsonic_probe()` had external linkage and
no prototype in any header. After, it has internal linkage. The
generated code is unchanged; only the symbol visibility differs.

**Step 2.3.** Record: build-warning fix. The function is only referenced
as `.probe = xtsonic_probe` at xtsonic.c:266 in the same file, so
`static` is correct.

**Step 2.4.** Record: obviously correct. A tree-wide `grep` finds no
other reference, so nothing can fail to link. Runtime regression risk is
effectively zero.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` shows the non-static signature at line
200 came from 6980cbe4a6dbb3 (Bill Pemberton, 2012, `__devinit` removal,
v3.8 era). Before that the function dates to 74f2a5f0ef643b (2008). So
it has been non-static for about 14 years.

**Step 3.2.** Record: there is no Fixes: tag. The warning only shows up
in default builds since 0fcb70851fbfe ("Makefile.extrawarn: turn on
missing-prototypes globally", v6.8 merge window), which is in this tree.
`scripts/Makefile.warn:22` has `KBUILD_CFLAGS += -Wmissing-prototypes`.

**Step 3.3.** Record: recent changes to the file are platform remove-
callback conversions and older sonic fixes. Nothing related is pending.
The patch is standalone.

**Step 3.4.** Record: Randy Dunlap regularly fixes build and Kconfig
problems across drivers/net/ethernet; b0f38e15979fa ("natsemi: xtensa:
fix section mismatch warnings") is also his. He is not the driver
maintainer, but the patch went in through the netdev maintainers.

**Step 3.5.** Record: there are no dependencies. Upstream it is
26a8396802ea0 (in next-20261014). `git merge-base --is-ancestor` shows
it is NOT in this tree.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -a` finds a single revision, v1 "[PATCH
net-next] …", dated 2026-10-08. It was sent to net-next, not net, so the
author did not treat it as urgent.

**Step 4.2.** Record: the thread has three messages: the patch, Björn
Töpel's Reviewed-by (no other comments), and the patchwork-bot "applied"
notice. There were no NAKs and no stable request.

**Step 4.3.** Record: there is no bug report; the warning comes from the
author's own build.

**Step 4.4.** Record: this is a standalone single patch, not part of a
series.

**Step 4.5.** Record: `lei q` for xtsonic on the stable list returned 0
hits.

## Phase 5: Code semantics

**Step 5.1.** Record: one function, `xtsonic_probe()`.

**Step 5.2.** Record: its only caller is the platform driver core,
through `.probe` in `xtsonic_driver`.

**Step 5.3.** Record: the callees (`platform_get_resource`,
`alloc_etherdev`, `sonic_probe1`, …) do not change.

**Step 5.4.** Record: no runtime behaviour changes, so reachability does
not apply. The effect is compile-time only.

**Step 5.5.** Record: the sibling drivers already declare their probes
static (`jazz_sonic_probe` at jazzsonic.c:178,
`mac_sonic_platform_probe` at macsonic.c:493). xtsonic is the odd one
out.

## Phase 6: Local tree

**Step 6.1.** Record: the tree is v7.3.6. The non-static `xtsonic_probe`
is at line 200, and `-Wmissing-prototypes` is on by default here, so the
warning is present.

**Step 6.2.** Record: `git apply --check` succeeds; the patch applies
cleanly.

**Step 6.3.** Record: no equivalent fix is in the tree.

## Phase 7: Subsystem

**Step 7.1.** Record: a network driver for the Tensilica XT2000 board
onboard SONIC. PERIPHERAL.

**Step 7.2.** Record: the driver sees very little activity, only tree-
wide API conversions.

## Phase 8: Impact and risk

**Step 8.1.** Record: only builds with `XTENSA_PLATFORM_XT2000=y` (a
non-default choice; the default is ISS) and `XTENSA_XT2000_SONIC`
enabled are affected. That is platform- and config-specific.

**Step 8.2.** Record: the trigger is compiling the driver. The warning
appears on every such build. It becomes a build failure when
`CONFIG_WERROR=y`, which defaults on with `COMPILE_TEST`, for example in
xtensa randconfig builds.

**Step 8.3.** Record: the failure mode is a compiler warning, or a build
error under WERROR. There is no runtime impact. Severity is LOW to
MEDIUM.

**Step 8.4.** Record: the benefit is small (a cleaner, `-Werror`-safe
build for one niche configuration). The risk is essentially zero (one
token, `static`, on a file-local function). Benefit clearly outweighs
risk.

## Phase 9: Synthesis

**Step 9.1.**
- **For:**
  - It fixes a warning that is on by default in this tree and turns into
    a build error under `CONFIG_WERROR`.
  - It is a one-line, obviously correct change, reviewed and applied by
    the netdev maintainers.
  - It applies cleanly.
  - It matches the style of the sibling drivers.
- **Against:**
  - It is a niche config on one xtensa board.
  - The warning is not a runtime bug.
  - The author sent it to net-next.
- **Unresolved:** I did not reproduce the warning or the WERROR failure
  because there is no xtensa toolchain on this host.

**Step 9.2.**
1. Obviously correct: PASS. The only reference is in the same file.
2. Real bug: PASS (narrowly). It is a build warning in this tree's
   default warning set and a build error under WERROR.
3. Important: FAIL on its own (it is not a crash or corruption), but it
   falls under the build-fix exception.
4. Small: PASS, +1/−1.
5. No new features: PASS.
6. Applies: PASS (clean apply).

**Step 9.3.** Record: build fix (compiler warning, and a `-Werror` build
break) exception.

**Step 9.4.** This is a zero-risk build fix for a warning that
`-Wmissing-prototypes` triggers by default in 7.3.y. Its only cost is
one more patch in the queue, and stable routinely takes this class of
fix once the warning is default-on in the tree.

## Verification
- [Phase 1] Parsed the tags: Reviewed-by Björn Töpel; SoB Paolo Abeni;
  no Fixes:, Reported-by: or Cc: stable.
- [Phase 2] The diff changes only line 200. `grep -rn xtsonic_probe`
  finds only the definition (line 200) and the `.probe` initializer
  (line 266).
- [Phase 3] `git blame`: line 200 is from 6980cbe4a6dbb3 (2012); the
  function is from 74f2a5f0ef643b (2008).
- [Phase 3] `git describe --contains 0fcb70851fbfe` shows missing-
  prototypes went global for v6.8; `scripts/Makefile.warn:22` in this
  tree enables it.
- [Phase 3] Upstream commit 26a8396802ea0 (next-20261014~109^2~5) is not
  an ancestor of HEAD.
- [Phase 4] `b4 dig -a`: one revision, `[PATCH net-next]`. The thread
  mbox has three messages, none mentioning stable.
- [Phase 4] `lei q` on the stable list for xtsonic: 0 results.
- [Phase 5] Sibling probes in jazzsonic.c and macsonic.c are already
  static.
- [Phase 6] `git describe HEAD` gives v7.3.6; `git apply --check` of the
  upstream patch succeeds.
- [Phase 7/8] Kconfig: `XTENSA_XT2000_SONIC` depends on
  `XTENSA_PLATFORM_XT2000`, a non-default choice (the default is
  `XTENSA_PLATFORM_ISS`). `init/Kconfig`: `WERROR` defaults to
  `COMPILE_TEST`.
- UNVERIFIED: I did not build to reproduce the warning or the WERROR
  failure (no xtensa cross toolchain under ~/crosstool).

**YES**

 drivers/net/ethernet/natsemi/xtsonic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/natsemi/xtsonic.c b/drivers/net/ethernet/natsemi/xtsonic.c
index c01a4cb5dc0f6..ca229c688a711 100644
--- a/drivers/net/ethernet/natsemi/xtsonic.c
+++ b/drivers/net/ethernet/natsemi/xtsonic.c
@@ -197,7 +197,7 @@ static int sonic_probe1(struct net_device *dev)
  * Actually probing is superfluous but we're paranoid.
  */
 
-int xtsonic_probe(struct platform_device *pdev)
+static int xtsonic_probe(struct platform_device *pdev)
 {
 	struct net_device *dev;
 	struct sonic_local *lp;
-- 
2.53.0

