Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917483;
	b=VAtT4JFqlcTnpfjwqaJmr4tjarwvgnpHhiwbck+Bfn7EHJxFHxDqAMq4z+wYpAMqVAWy
	 ZAGsTGZJFNPHVIA8K+fVb6+m0mfaaB+5Q+tR/Cz8NJfj9taGBczohHLJILA9o37PHqR7V
	 1MCzuOxIAct4ebts/24uTwajkKOonwOBqLYXuFARYQV6RuLR75mnW50Wts+WoaN4CsQGV
	 xPWFxVcSwh+wf/BxhmXbBwW1IPQ8bJuVoGdP6kKbHzLPADKqWoJkxNgkSqSV17jTwEf5P
	 bKPOp2bop/4rw5NZOVC4uiXWSB0+S1s6oZlW7bRve7c2GPC1dQGUZSyw6RG2/ju1oqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hA5lr9ZzUl6l/BeIeFuWHlLzvfDYf6IV3E9kklTlyFI=;
	b=MYDXYBdamXXaOcpCBM7SAQsTI4YiylpGj+kuXmTP3AC+ibZYw0QH2tPgzqt1gV8OIcWV
	 ielaxePSuyRwsaMtEH+CLPmC8NTfuy22nQ2g2ycm/FdYcUa95O7T1JI71/IFGoUiwTxh5
	 cf3cIirpjJH9skhHwb9Z6J5fHimj8U6LqO62lZUccnn+MenKu8bVAkdRhrhn8KFoepZJR
	 UWbvDIlmznNt+oyuo/075ihuRNJJOP3+Pf9UssxT96HsGPH23+M5gcvd67Lp5fO2xmmXt
	 VH4Fs2P4QIwyf3VVqVnkd9RpiZl/QkKVp5/O3C/m1HOg/HNGC20lil7ESk01NtmLbxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ttbNzYRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18F4606A31A;
	Thu, 10 Dec 2026 15:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ttbNzYRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309541F0092B;
	Thu, 10 Dec 2026 15:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917483;
	bh=hA5lr9ZzUl6l/BeIeFuWHlLzvfDYf6IV3E9kklTlyFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ttbNzYRg2XRZ6BYtwdYFK/fbUjeuniOn2wo784f4GIBMXC7i19T3KLPKIbyHE/grX
	 ZpCFG9bMInen2C8pDiA3NsqJ3wdzwEMa9AGOFfD+AMi5njVGKYvDDb28r50/PIUpWh
	 kab/3dJBAddAfx4yc/WjpXKY4sgzWe3T2pr6MvA8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 229/443] can: dev: can_tdc_fill_info(): dont read automatic TDCV if interface is down
Date: Thu, 10 Dec 2026 14:37:12 +0100
Message-ID: <20261210134026.226764148@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Only ported the two netif_running() checks in netlink.c, since the signature and caller changes upstream don't apply to this tree's CAN layout and do_get_auto_tdcv lives in struct can_priv. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/can/dev/netlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index e07b6e818a490..efc4d38092560 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -390,7 +390,7 @@ static size_t can_tdc_get_size(const struct net_device *dev)
 
 	if (can_tdc_is_enabled(priv)) {
 		if (priv->ctrlmode & CAN_CTRLMODE_TDC_MANUAL ||
-		    priv->do_get_auto_tdcv)
+		    (priv->do_get_auto_tdcv && netif_running(dev)))
 			size += nla_total_size(sizeof(u32));	/* IFLA_CAN_TDCV */
 		size += nla_total_size(sizeof(u32));		/* IFLA_CAN_TDCO */
 		if (priv->tdc_const->tdcf_max)
@@ -476,7 +476,7 @@ static int can_tdc_fill_info(struct sk_buff *skb, const struct net_device *dev)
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



