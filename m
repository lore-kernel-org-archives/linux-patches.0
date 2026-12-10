Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916246;
	b=bKhnur6YlDl2Uj5FUQPZhASzC9dK6gT8saOBbd5AKgyW4jfx9X3jq+lbGvvxUj54h5o6
	 Vf0l1Yh17L2mqoAomyut8f6lJDIQm234lLh5xWMey8CQl3fKsoi4MFc9PyCFib6vM7Uq6
	 2xQC+LzQgOmEAGN1uDQRL/0vztH5rQZhdpsq7SW7eowuExxa1lenLb2SRDpzkMKVHfo6/
	 sh2zKcSfmnRjsPurATZE4L3+UTTwA/HymonmJlyeb3H2S3uR+3KvYpRGyIpXNHGCLH+XG
	 ixKOUM4WTMQYhDJQm851YG8It2vpg7Z/xMxOAaMEumP/JGwoxnNK244UmL/NwVWCI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9yXaCya1pS7DVEs86JbXm2XyxrFbUj44qV/n5tbi/a0=;
	b=mckBL0othm0FmerOzmNQ0LrtcLME8870KUKO8n94Qwgr7rJosfQHl/Wtu0THsO41js1k
	 kUSnSFeVaPIrbMsYwRIWrK8ONfpdfQHZv4M2NDIv6VsTW/SjrvyjGjAmDVm3gl4Nr+3I7
	 sPmltRrXU1hL2YBJvXqfbtlKceMlQroK7OicqyIQ0ms4BrnNb8i1vIxIzeONJzHuoZK/K
	 ZTydB4r2YKRf/w8gTSX/3x6//MyHzDlEAtdIADxNRlWEN8Us/ZXxEN3U8M5EcynhuPr6T
	 WpbXnVGCA9PMK+SHZBTGaivjXdncdu9KQmPWtTJDR0Vgd8SPbBrTVtknkCdDwHOVduA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Pzi/i1fn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05CA606A31A;
	Thu, 10 Dec 2026 15:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pzi/i1fn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D351F0092B;
	Thu, 10 Dec 2026 15:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916245;
	bh=9yXaCya1pS7DVEs86JbXm2XyxrFbUj44qV/n5tbi/a0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pzi/i1fnSktiAyCPZTatEqCQ5nmOQSg3+JviWLRkeJ7389g2Klos20gQUFSJJdKL1
	 fLiQAHlLxMaYApwOzbc48hVxMglYxdVfX31oJtvdMocQ6l1oNSv/etYEkvHeNmAPn2
	 37skPDmSUNe3m45A1SyF/2c3druMLWfu2htix7UQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 271/502] can: dev: can_tdc_fill_info(): dont read automatic TDCV if interface is down
Date: Thu, 10 Dec 2026 14:36:59 +0100
Message-ID: <20261210134030.376123257@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

[ Upstream commit f5128a76726105f398d7ee70ee523dd4f68d62f4 ]

The automatic TDCV readback calls into the driver via do_get_auto_tdcv().
Some drivers, such as xcan_get_auto_tdcv(), read controller registers
without taking a runtime PM reference, so calling this while the
interface is down can touch registers whose clocks are gated.

Gate do_get_auto_tdcv() on netif_running() in can_tdc_fill_info() and
adjust can_tdc_get_size() and can_data_bittiming_get_size() so that only
the automatic TDCV size is skipped when the interface is down. The other
TDC parameters are still reported, as they are meaningful while the
interface is down.

This is a defensive hardening based on code inspection; the automatic
TDCV path has not been triggered on hardware.

Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Reviewed-by: Vincent Mailhol <mailhol@kernel.org>
Fixes: e8060f08cd69 ("can: netlink: add can_priv::do_get_auto_tdcv() to retrieve tdcv from device")
Link: https://patch.msgid.link/20261027065012.191348-2-chunyuzhiqiang@yinhe.ht
[mkl: fix open parenthesis alignment]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
[ sashal: Reused the dev argument already available in both TDC helpers, avoiding changes to can_data_bittiming_get_size(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/can/dev/netlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index 884313a5cdd31..2b53989e3ceca 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -425,7 +425,7 @@ static size_t can_tdc_get_size(const struct net_device *dev)
 
 	if (can_tdc_is_enabled(priv)) {
 		if (priv->ctrlmode & CAN_CTRLMODE_TDC_MANUAL ||
-		    priv->do_get_auto_tdcv)
+		    (priv->do_get_auto_tdcv && netif_running(dev)))
 			size += nla_total_size(sizeof(u32));	/* IFLA_CAN_TDCV */
 		size += nla_total_size(sizeof(u32));		/* IFLA_CAN_TDCO */
 		if (priv->tdc_const->tdcf_max)
@@ -511,7 +511,7 @@ static int can_tdc_fill_info(struct sk_buff *skb, const struct net_device *dev)
 		if (priv->ctrlmode & CAN_CTRLMODE_TDC_MANUAL) {
 			tdcv = tdc->tdcv;
 			err = 0;
-		} else if (priv->do_get_auto_tdcv) {
+		} else if (priv->do_get_auto_tdcv && netif_running(dev)) {
 			err = priv->do_get_auto_tdcv(dev, &tdcv);
 		}
 		if (!err && nla_put_u32(skb, IFLA_CAN_TDC_TDCV, tdcv))
-- 
2.53.0



