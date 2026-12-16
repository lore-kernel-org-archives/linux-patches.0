Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440000;
	b=aXPrPQbMszB/jJa7JSFssl2Vu4H6ll1R6qebtSC6PaZ6dUNLWgdCcKeroTchYtWJuS0M
	 UML7S0mvO39rGM5BCxGm4Orip61o1G/f1r8LtQJqT0chSlp+pgTzQkUTSy5a3zK36NPnC
	 oBjw10MIsGvO/2ahS118yo3837yVwVzHqemNXwcHx1e7xxA/fbkHi7C4DD4qPArlgTpNb
	 7hDuxaLR+Bn3vVmgSdQOPZsP+8a0ok4VCYZIjIuUXt7FJUfzxld8A0kkDBzjpsWsd6xg/
	 l5iLicoTL5Ziu380eSXEsuGXb9UKHcSaQnBVhbcspwKpAYJy1ULMiYVsAfQOeyBaOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tlyON/gKxBrUKcZcxlElrqXC8yJEjROn/em3VLIY+HY=;
	b=PzwHG5x24e0SzOGbp8BASmLndK07vwMhkVim0bjZGblFIgERremb0+BLX8uQ3Q6xhy+a
	 Fa0yJHn21cqwT/noTc54O+VjbRWgle3Db541glY/dZiS1hL+dvq9yHSTTxPUfRJkMjo5I
	 xYugWIIT50kcs1JvrIHKGqRG/86KzQsZylro00zPLqpLYva7IeF/jm/KV9k35tdlwMUBs
	 Ne6UCGF5ItdmLbvEtNzeGaiHHonzvZcynVwxO6HrDk68jcKtGv5BN/UlNciQwsvaQAl87
	 EFvozRzdM2CD5eqoUtDxBka+250kwK1l+ib/Wnk43k/ewP4O/yaQxwK8V/caccAg6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bjQtP1hq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8348A606A320;
	Wed, 16 Dec 2026 16:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bjQtP1hq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D43871F00936;
	Wed, 16 Dec 2026 16:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440000;
	bh=tlyON/gKxBrUKcZcxlElrqXC8yJEjROn/em3VLIY+HY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjQtP1hqAyBqS5k8AICKpmOlJtMcW4Tu27IcXRdmBquce/4QNIzzD7UPth1lez83I
	 mmIGDxRNSoDdeFQzUNrXTG6aVcKS/SVKBP7tziilwiJ63voBjVtABC6ABlRQtA3ChF
	 PaO8kKmw/ao/XBS7lC52OKyGQ9+4WD6im6waYvT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling0805@qq.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 898/986] can: netlink: fix static FD-NON-ISO mode validation
Date: Wed, 16 Dec 2026 15:52:37 +0100
Message-ID: <20261216145350.490109619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhu Ling <zhuling0805@qq.com>

[ Upstream commit 36da93199869c9a04091f2000efa24d5fa18aff8 ]

Controllers with a static CAN_CTRLMODE_FD_NON_ISO mode (M_CAN v3.0.x and
v3.1.x, PEAK pcan_usb_fd with firmware < 2.x) do not require the
'fd-non-iso' option to be provided when CAN FD is not switched on by the
IFLA_CAN_CTRLMODE request.

Since commit 6742ca18cb41 ("can: netlink: add userland error messages")
ctrlstatic_missing is calculated before this exception is applied to
ctrlstatic, which is not evaluated afterwards. As a result every
IFLA_CAN_CTRLMODE request on such controllers that does not contain
'fd-non-iso on' is rejected with -EOPNOTSUPP and "missing required
FD-NON-ISO static control mode", e.g. 'fd off', 'loopback on' or
'one-shot on', regardless of the current CAN FD state.

Apply the exception to ctrlstatic_missing instead.

The exception must only relax the requirement to *provide* the static
FD-NON-ISO mode. It must not allow to *switch off* a static mode: before
the above mentioned commit a request like 'fd-non-iso off' passed the
check and removed the static CAN_CTRLMODE_FD_NON_ISO bit from
priv->ctrlmode. As can_get_static_ctrlmode() derives the static modes
from priv->ctrlmode, this information was lost permanently. Therefore
reject any request that explicitly switches off a static control mode
with a dedicated error message. With this check in place a static mode
can never be cleared by the 'priv->ctrlmode &= ~cm->mask' operation as
every static bit in cm->mask is also set in maskedflags.

The request is rejected independent of the resulting CAN FD state, as
accepting it while CAN FD is switched off would remove the static mode
from priv->ctrlmode as well.

Older kernels without the above mentioned commit do not need this fix.
They can lose the static FD-NON-ISO mode by an explicit 'fd-non-iso off'
too, but this only changes the reported control mode while the hardware
keeps using non-ISO CAN FD.

[Hartkopp: reject switching off static control modes instead of restoring
 them, extend the commit message (Sashiko review)]

Fixes: 6742ca18cb41 ("can: netlink: add userland error messages")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling0805@qq.com>
Link: https://lore.kernel.org/all/tencent_3A964832542399A780E646D6A6246335C409@qq.com/
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261115095746.709371-1-mkl%40pengutronix.de
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-8-f6b84f5257b1@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
[ sashal: Declared and initialized deactivated because the CAN XL changes that introduced it are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/dev/netlink.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -208,7 +208,7 @@ static int can_ctrlmode_changelink(struc
 {
 	struct can_priv *priv = netdev_priv(dev);
 	struct can_ctrlmode *cm;
-	u32 ctrlstatic, maskedflags, notsupp, ctrlstatic_missing;
+	u32 ctrlstatic, maskedflags, deactivated, notsupp, ctrlstatic_missing;
 
 	if (!data[IFLA_CAN_CTRLMODE])
 		return 0;
@@ -220,6 +220,7 @@ static int can_ctrlmode_changelink(struc
 	cm = nla_data(data[IFLA_CAN_CTRLMODE]);
 	ctrlstatic = can_get_static_ctrlmode(priv);
 	maskedflags = cm->flags & cm->mask;
+	deactivated = ~cm->flags & cm->mask;
 	notsupp = maskedflags & ~(priv->ctrlmode_supported | ctrlstatic);
 	ctrlstatic_missing = (maskedflags & ctrlstatic) ^ ctrlstatic;
 
@@ -230,9 +231,17 @@ static int can_ctrlmode_changelink(struc
 		return -EOPNOTSUPP;
 	}
 
+	/* static control modes can not be switched off */
+	if (deactivated & ctrlstatic) {
+		NL_SET_ERR_MSG_FMT(extack,
+				   "static control mode %s can not be switched off",
+				   can_get_ctrlmode_str(deactivated & ctrlstatic));
+		return -EOPNOTSUPP;
+	}
+
 	/* do not check for static fd-non-iso if 'fd' is disabled */
 	if (!(maskedflags & CAN_CTRLMODE_FD))
-		ctrlstatic &= ~CAN_CTRLMODE_FD_NON_ISO;
+		ctrlstatic_missing &= ~CAN_CTRLMODE_FD_NON_ISO;
 
 	if (ctrlstatic_missing) {
 		NL_SET_ERR_MSG_FMT(extack,


