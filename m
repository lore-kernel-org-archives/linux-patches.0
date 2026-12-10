Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916479;
	b=S0jhS/lcUyLQ/VSvP2GaHugYUgryAOIYeyfVBCaC3isALKnBKBOXJLQiKyQ4a99YE5Gp
	 Gyof2tcUw2wqjEMhZ6QbyEvCpowIC2220vnfUJssFLsvO5mDANUm+019xpiyGoskTs6ZN
	 bJ9iAOV4LYrqDvkpIIrD7UBUWIQGdIQIwVx9xBvP6WbWG6kfITaBxkxmh8Yjx+72U69H5
	 uPs6CeTG6es3kRhYBN2RcEG0TAAmTwBDPDrmZOVK7Pb7EbQdGOylud7MAu4H88fpibDit
	 C1SXX5wDSHxbACQ6YqQgT4b8FQNxj3YByph+R15Tp5PublLd/RQVi4WdYSA2z293ZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2m4cb8iKRyefSLR6M4ri4i/CZaEL2WkQR6228h60qvI=;
	b=RO0a17kzO2MCynx5JQpEd2txJbwDva2SXK/BSLsuG7oZhSPeDGEmPulzneMJYDWpIKD6
	 t+vz//SIuIgGys+WqQrmAVTV3r55Q3AnZ92kC+4Sp5dXQcDVFPo2A2qPJIMx2HhND6M9W
	 bxS2mnO/Q/nFZwGMd7//Zo5/wP1WZ4YSIaXVyy8/L3M183GhaJLjgQAA75LKYJX+ZJIuy
	 dN/ny/+GeOEmE7d8arYxktfJVAm0BVuR0UWFj9blPeD9DwMYQyVPv/rQdvny0fuEZAsyb
	 zy5F/AIomU94yWfwagIOOvSvDn2uTphp9HjrdVuXPxpl02DfbSk+fHpVe1bT2l66D2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=beN73owV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AA6606A33C;
	Thu, 10 Dec 2026 15:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=beN73owV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D68131F00A2B;
	Thu, 10 Dec 2026 15:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916479;
	bh=2m4cb8iKRyefSLR6M4ri4i/CZaEL2WkQR6228h60qvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=beN73owVwlAadznn9Zo7LXDd9i1HOMthvUDHt9DftXkZ9+Qyw4qz5Iel8aKZo3D0e
	 v4aUyYc58z4PJ/5WEJc6Xu2UPf1zoRaq0LcfJl3r1kFg98CRbtqBzUNGQCGrr4hhtQ
	 QyyzZzIBmlB4squY6XZUXxOfPoPgk3+os+P0xwrQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antonio Quartulli <antonio@mandelbit.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 353/502] tun: complete the zerocopy buffer of packets consumed by XDP
Date: Thu, 10 Dec 2026 14:38:21 +0100
Message-ID: <20261210134032.528132918@linuxfoundation.org>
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

From: Antonio Quartulli <antonio@mandelbit.com>

[ Upstream commit 3896ae4adf5ffc11ffd0f7f42c3923e8dc195e75 ]

When vhost-net passes a zerocopy buffer that tun_get_user() does not use,
because the packet spans too many pages, the packet is copied and the
buffer completed. If the copy goes through build_skb() and native XDP
consumes the packet (DROP, TX or REDIRECT), tun_get_user() returns
without completing it: vhost-net never gets the descriptor back, and
closing the vhost-net device then blocks forever.

Complete it in that case too, as copied.

Reproducer: vhost-net with experimental_zcopytx=1 on a tap device with a
native XDP_DROP program; send one 806-byte packet as 40 descriptors, each
in its own page. The descriptor is never returned and close() of the
vhost-net fd does not return. With the patch it is returned.

Tested in an x86-64 VM with the reproducer and the tun kselftest.

Found by the Sashiko AI review bot, as a pre-existing issue while
reviewing an unrelated tun patch, and confirmed with the reproducer.

Link: https://sashiko.dev/#/bug/linux-f9997fb6-303f-41d6-93e2-60c392b1856f
Fixes: 761876c857cb ("tap: XDP support")
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
Link: https://patch.msgid.link/20261113232843.2338734-1-antonio@mandelbit.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Replaced uarg->ops->complete(NULL, uarg, false) with uarg->callback(NULL, uarg, false). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 541d98231a371..c16402646ebd0 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1846,8 +1846,15 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 		err = PTR_ERR_OR_ZERO(skb);
 		if (err)
 			goto drop;
-		if (!skb)
+		if (!skb) {
+			/* consumed by XDP, after copying */
+			if (msg_control) {
+				struct ubuf_info *uarg = msg_control;
+
+				uarg->callback(NULL, uarg, false);
+			}
 			return total_len;
+		}
 	} else {
 		if (!zerocopy) {
 			copylen = len;
-- 
2.53.0



