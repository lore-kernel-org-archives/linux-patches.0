Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438798;
	b=POJ8Tvaqx8Bx4SQppNcdDyhbrxYpw7+Dy02pw+NsPYwJKqrnkz1uUj6nBmhFXaztK328
	 XI2f7JUUyEvJC3zaYNkR1VInP8+J+kza6EBVxkVdOSii9fS27kki7f1h1GKbWEAOK1rQg
	 L5Y6LKFDF+iAnxWyWgbSwSythdizQP+lBHVKYjNph+Y2y717VB9k8EsIEzVpeTY35keOL
	 YG8xr3NDVNE1jdH69HYvB+rRxTJAouIyvvjvilMi77teYscoRlCn4QEQQM7sWqWbH1Uoh
	 PEMhFWc2y77ci1ErH2g+TipEz4jJyLlnaYJ/aMBEX7ANzRQo5F3TuZE0Fc60viQwxAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JVu/tEMBapSyc2JbMrK/iSx8PPkbvJodQv8T5vStlTg=;
	b=18NTjpVUmhmacVzy4lIELjvPYQANBcHw5E6VEH6VuwSR4gU0bW6xCYHYzd2vv6u0j01U
	 gSSc6/8VXZVIbHzEiEBxzjBjbVmkZTYeGlkJz4weoxso0+fyqb1OP22daNZqsUS+LMd4L
	 s8LraBNoMq0USehWwACg0UVt7ndUrmfLdDf2FY0CLQUTAIgk3Bx3BY37tAeK9HmHNP7pU
	 ziZDk9FTq7rnE66fKakwf485gKlTwbl5SxC+pgy4hH/JxI1jDqvZKjRZHTAa2aojSmuPO
	 fZvF+JoKaGS7qQRRpgB2SHZsjiKUl+OqPRScaneSyQ0V9milUEM7sFQanJ4zA2F7oIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zN56II/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8D2606A326;
	Wed, 16 Dec 2026 16:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zN56II/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17D41F00936;
	Wed, 16 Dec 2026 16:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438798;
	bh=JVu/tEMBapSyc2JbMrK/iSx8PPkbvJodQv8T5vStlTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zN56II/rdhSo4M5mSa3GnBK26iLGI+3VOVNLcnUQrucdYToOKsAunT0a2xE88uCo6
	 lko0MDbDrftCGxTEo1sr0Nr+aG/v+YOzEpmdb128k61TLCDIVOC4c2O1BWBOd+bLx0
	 9ASwAMR6bKp1ZHDCCtqqCJdmUNhosVw/oT6rrCdY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling0805@qq.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 6.18 434/986] can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
Date: Wed, 16 Dec 2026 15:44:53 +0100
Message-ID: <20261216145339.516458644@linuxfoundation.org>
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

commit 0bfb76b7c9274566cbcfe264e376dc18ad405059 upstream.

can_fill_info() emits IFLA_CAN_BITRATE_MAX with nla_put(), which consumes
space for both the attribute header and its aligned payload. However,
can_get_size() accounts for the payload only. The resulting underestimate
can make filling the netlink response fail with -EMSGSIZE when the skb has
no remaining slack.

Use nla_total_size() to account for the complete attribute.

Fixes: 2290aefa2e90 ("can: dev: Add support for limiting configured bitrate")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling0805@qq.com>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Link: https://patch.msgid.link/tencent_D1C873B86B0E92011A264B0E196B911D5308@qq.com
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3924d490-baed-49dc-880a-6fd1163cf08d
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/dev/netlink.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -599,7 +599,7 @@ static size_t can_get_size(const struct
 	if (priv->bitrate_const)				/* IFLA_CAN_BITRATE_CONST */
 		size += nla_total_size(sizeof(*priv->bitrate_const) *
 				       priv->bitrate_const_cnt);
-	size += sizeof(priv->bitrate_max);			/* IFLA_CAN_BITRATE_MAX */
+	size += nla_total_size(sizeof(priv->bitrate_max));	/* IFLA_CAN_BITRATE_MAX */
 	size += can_ctrlmode_ext_get_size();			/* IFLA_CAN_CTRLMODE_EXT */
 
 	size += can_data_bittiming_get_size(dev, &priv->fd,


