Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875237;
	b=Zo3hF8ul0kFGnlgUVJLVOVXas1PojeDXcEmXE1LYYKvWkxTS3gdh08X3KOSJVexQsfw7
	 l10OwgYJkVFTWAADve+2DorVWcag5jknf8kiTkKAMO4n7GBvAhC0jwvPnuT3pEocjDIga
	 Z6p55n7Jvqu1aUpG+3/aaE0I39TJ9eRqaQ3XQJTcHiieTt7PgKRSOZVb4pwA5umJt1fv7
	 kE5a9BusOGa+8L40QAC+o7lGaZ0XoDoca5E339/dfpwSw4GO2HdAfhOLUkPymlDWFdCAl
	 hsPkahplcIvDVippzNvrtnwm4FGSj1PVaQEY+o0FvT2+aBhXevZQXMT3AGhOTgIMMPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=8fNuU9oGGffzIQCLqtAQtsPouJkb7YBsw5gqcx2GWNI=;
	b=yy/m9wQACbJIQ8KfPfhJlqiQr/al0PZMZ9tBwMCRyqYbSJiheu003AyydmbIQ9Kf7KU5
	 UfxmM5jRXiaIGTrcybnHsVXFR0u3RZn2AH6vHgVsGoGpgeYLMIC7ZOTVTJ2UwQGTvtmMT
	 1t09aGAIETpGkl9FdfVFGMnkhm6MxJboQ3+HQTgZLeumkBr38PT4OosaoVlIK+8Tb9sYx
	 OHECC123UzrTHjKbNgaaxr/bhFIedknc4ck+d6lqtlS7mov7xtl1mxke/KLoDo6L7/vbz
	 BXvbSopsxUtUd/uLwem3I4TC8ZyeKwFU892qdybESrf8GSoksNNubezjJLrU4YeWljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKJOS1S5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434FD6074D9B;
	Mon, 21 Dec 2026 17:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKJOS1S5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D5601F000D9;
	Mon, 21 Dec 2026 17:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875236;
	bh=8fNuU9oGGffzIQCLqtAQtsPouJkb7YBsw5gqcx2GWNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GKJOS1S5MT/9hkuagyTUa7beORC5hEx2k66rZTiTD7B3aAId7kCPvIOx/d+ALUIXo
	 OANC6UATm/AwKI2O+JVgVrgMJID00Rt+NERYvs6IbC0OpF6gOmD+O1rs0ZSwTnf4W6
	 3x8Ti7si24MKz1nszFp59RlWXhhubf6SXT0GLe10/AZswEVwwbmzT5DG42sqJRAVQT
	 AcXBD6gw0/7Tw9GeA+UTWFHL9RPNbDbomp9I3pvQoAqnHK6Oj4eKjTFubiSiXl3GE5
	 xNPX2DY0YZ4XEtdp+NuUROM7gpAuiEM/J1oaFZzucAwZhNTgn1n3OERyZDrn1aVgC1
	 gsuIg553VYDJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Andrew Lunn <andrew@lunn.ch>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] netlink: specs: ethtool: re-align c33-pse-ext-state
Date: Mon, 21 Dec 2026 12:07:08 -0500
Message-ID: <20261221171316.1184659-1113-sashal@kernel.org>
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

From: Asbjørn Sloth Tønnesen <ast@fiberby.net>

[ Upstream commit fe6a71dc0fbe2c7fea1757b187851737a6a3d118 ]

enum ethtool_c33_pse_ext_state is misaligned with YNL:

- ETHTOOL_C33_PSE_EXT_STATE_OVLD_DETECTED is 6.
- ETHTOOL_C33_PSE_EXT_STATE_PD_DLL_POWER_TYPE is 7 (not in YNL).
- ETHTOOL_C33_PSE_EXT_STATE_POWER_NOT_AVAILABLE is 8, not 7.
- ETHTOOL_C33_PSE_EXT_STATE_SHORT_DETECTED is 9, not 8.

In commit c8149739af86 ("netlink: specs: Expand the PSE netlink command
with C33 new features") the PD_DLL_POWER_TYPE enum member was skipped,
leading incorrect values for power-not-available and short-detected.

As PD_DLL_POWER_TYPE is not used, then skip it, but set the value for
power-not-available to 8.

CC: Andrew Lunn <andrew@lunn.ch>
CC: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Reviewed-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Asbjørn Sloth Tønnesen <ast@fiberby.net>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20260925213918.204767-6-ast@fiberby.net
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6. It's a one-line, zero-risk fix to
the ethtool netlink spec, though the benefit is small: it only changes
what the in-tree YNL tools print, not anything the kernel itself does.

## What the bug is and who sees it
The real enum in `include/uapi/linux/ethtool.h:778-788` has
`PD_DLL_POWER_TYPE = 7`, `POWER_NOT_AVAILABLE = 8` and `SHORT_DETECTED =
9`. The YAML spec left out `pd-dll-power-type`, so the spec numbers
power-not-available as 7 and short-detected as 8. The fix pins power-
not-available to 8, which also moves short-detected to 9.

The kernel binary and the generated uAPI header don't change. The enum
is marked `header: linux/ethtool.h`, so the generator never writes it
out. The effect is on YNL tooling (`tools/net/ynl`, the C user library,
and anything else built from the spec). `drivers/net/pse-pd/pd692x0.c`
really does report values 8 and 9, so on that hardware the YNL tool:
- prints "short-detected" when the port is actually in power-not-
  available, which could send an admin looking for a short that isn't
  there;
- prints an unknown value for a real short.

I loaded both versions of the spec with the in-tree YNL parser and
confirmed the mapping: before the fix 7 and 8 map to power-not-available
and short-detected; after it, 8 and 9 do. The regular `ethtool` program
uses its own copy of the uAPI header and isn't affected.

## Phase-by-phase record
**Phase 1 – commit message**
- Record: subsystem `netlink: specs: ethtool`; verb "re-align". It's a
  fix even though it isn't called one.
- Record: tags are Reviewed-by Kory Maincent (PSE), Jakub Kicinski and
  Hangbin Liu, Cc to Andrew Lunn and Oleksij Rempel, and a Link. There
  is no Fixes: tag, but the body names c8149739af86 as where the bug
  came from. No Reported-by.
- Record: the body says the spec values for two states are wrong. No
  crash or other symptom is described.

**Phase 2 – the diff**
- Record: one added line (`value: 8`) in
  `Documentation/netlink/specs/ethtool.yaml`.
- Record: before the fix, values 7 and 8 map to power-not-available and
  short-detected. After it, 8 and 9 do, matching the uAPI.
- Record: the bug is wrong values in the machine-readable uAPI
  description. The fix is obviously correct when read against the
  header, and there is no runtime regression risk.

**Phase 3 – git history**
- Record: c8149739af86 (in v6.11-rc1) introduced the bug and is in this
  tree. Blame shows ec362192aa9e07, which only reformatted the YAML.
- Record: upstream is fe6a71dc0fbe2, in v7.4-rc1. It's patch 5/9 of
  "netlink: specs: enum alignment fixes", merged in 62d7b9186cad0.
- Record: it doesn't depend on the other patches in the series. The spec
  file here is byte-identical to the file just before the upstream
  commit.

**Phase 4 – mailing list**
- Record: `b4 dig` found v1 (2026-09-11) and v2 (2026-09-25, the version
  applied). Kory Maincent gave R-b on v1; Hangbin Liu on v2. Jakub gave
  R-b to the whole series.
- Record: the author wrote in every patch: "Targeting net-next, so no
  'Fixes' tag." Nobody nominated it for stable and nobody objected.
  Applied to net-next by Paolo Abeni.

**Phase 5 – code impact**
- Record: `net/ethtool` uses no generated code, and the generated uAPI
  header I produced from the current spec is identical to the in-tree
  `ethtool_netlink_generated.h`. It contains only
  `ETHTOOL_A_C33_PSE_EXT_STATE`, not the enum values.
- Record: YNL looks up enum names from the spec, so a wrong spec value
  gives the wrong name. pd692x0 maps several firmware codes to values 8
  and 9.
- Record: sibling patch 6/9 fixes the same kind of mistake in module-fw-
  flash-status.

**Phase 6 – this tree**
- Record: tree is v7.3.6. The bug is present and the patch passes `git
  apply --check`.

**Phase 7 – subsystem**
- Record: a netlink uAPI spec under Documentation/, used by YNL.
  Peripheral: it matters to PSE (PoE) users running YNL.

**Phase 8 – impact and risk**
- Record: affects users of PD692x0 hardware who query PSE state with
  YNL. Nothing crashes; the state name shown is wrong.
- Record: severity LOW–MEDIUM (a misleading diagnostic). Risk is
  essentially zero.

**Phase 9 – stable checklist**
1. Obviously correct: PASS (checked against the uAPI header).
2. Real bug: PASS (wrong decode, reproduced with the YNL parser).
3. Important: borderline. No crash, corruption or security impact; it
   falls under the "fix incorrect documentation" exception.
4. Small: PASS (one line).
5. No new feature: PASS.
6. Applies: PASS.

**Against backporting:** the kernel binary doesn't change, the author
deliberately sent it to net-next without a Fixes: tag, and nobody
reported it. The only similar no-Fixes spec patch I found in recent
stable trees ("rt-link: missed broadcast-neigh") went in as a
prerequisite for another fix, not on its own, so it isn't a precedent
for picking this one alone.

## Verification
- [Phase 1] Read the full commit and the v2 patch email. Tags are as
  listed; no Fixes or Reported-by.
- [Phase 2] Read the uAPI enum at
  `include/uapi/linux/ethtool.h:778-788`: `ERROR_CONDITION = 1`, so
  `PD_DLL_POWER_TYPE` = 7, `POWER_NOT_AVAILABLE` = 8, `SHORT_DETECTED` =
  9.
- [Phase 2] Loaded both versions of the spec with the in-tree YNL parser
  (`lib.nlspec.SpecFamily`). Before: 7 = power-not-available, 8 = short-
  detected. After: 8 = power-not-available, 9 = short-detected.
- [Phase 3] `git merge-base --is-ancestor c8149739af86 HEAD`: in this
  tree; `git describe --contains` puts it in v6.11-rc1. Blame shows only
  the ec362192aa9e07 reformat.
- [Phase 3] Upstream commit is fe6a71dc0fbe2, an ancestor of v7.4-rc1.
  Series merge 62d7b9186cad0 lists all nine patches.
- [Phase 4] `b4 dig -a`: v1 and v2, applied version is the latest.
  Thread mbox: Hangbin R-b, patchwork-bot "applied to netdev/net-
  next.git". v1 thread via lei: Kory R-b, Jakub R-b for the series. No
  stable nominations or NAKs. The author's note "Targeting net-next, so
  no 'Fixes' tag" is in each patch.
- [Phase 5] Generated the uAPI header from the current spec: identical
  to the in-tree `ethtool_netlink_generated.h`, enum not included.
  `net/ethtool` has no generated sources. No selftests check ext-state
  values.
- [Phase 5] `git grep`: pd692x0.c uses `POWER_NOT_AVAILABLE` (lines 496,
  514, 516, 518) and `SHORT_DETECTED` (line 506). pyynl `_decode_enum`
  looks values up in the spec.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` succeeds.
  Diff of the spec file between the upstream parent and HEAD is empty.
- [Phase 6] `git log v7.3..HEAD -- Documentation/netlink/specs`: two
  devlink spec backports, unrelated, both with Fixes: or Stable-dep-of:
  tags.
- UNVERIFIED: generating the header from the *fixed* spec timed out in
  my scratch location. It doesn't matter: the enum isn't written out
  either way because of `header: linux/ethtool.h`.
- UNVERIFIED: whether any distributions ship the YNL tools or other
  tools that read specs from stable kernels.

**YES**

 Documentation/netlink/specs/ethtool.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/netlink/specs/ethtool.yaml b/Documentation/netlink/specs/ethtool.yaml
index ba34d853a5f5c..6868eb4734784 100644
--- a/Documentation/netlink/specs/ethtool.yaml
+++ b/Documentation/netlink/specs/ethtool.yaml
@@ -90,6 +90,7 @@ definitions:
       -
         name: power-not-available
         doc: Group of power_not_available states
+        value: 8
       -
         name: short-detected
         doc: Group of short_detected states
-- 
2.53.0

