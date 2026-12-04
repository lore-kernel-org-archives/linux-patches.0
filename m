Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381943;
	b=emp6N/lnY1tmJ4l0HyCih+oFeA1ARRWQ8ZRG0ABeYzRz487vMM4vtUzd7r3p+dEJf0J4
	 NQQGeovLmNMmUbVie9SE7PPsdAZ3yfADkRrAF+Pf+7rTSo5gVGbq6PLrEO1yT49HXFZkJ
	 3oMtJnQj6Q5kGYglld03f/LWvROQLWEcTds6s4C+z8GL9nXHK6IWJD7M7AzFrz1jOVRUu
	 yJOx2U/aqOxZXTV1jCFl3NVUhyQT8nSSPn5R10mrcHJMU4ddhH9vvN4suCD99+jJBgUSE
	 EFVK7ciKfRHC/GYtNIxCeMCyS415D3qnAvddCacegxlPRLFfFNlqfRbAlTEZ77CFWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aMtMy8fW4nVsNG+jkiTA88UiNNHPWJlSq56KH6RI1AY=;
	b=x5IHZw/cR8jNs7fe9lo0yzuIf2rRTtTdZ/05R8iXgIYceh9WflY9IPAYLrM/gojlH8OJ
	 Yf8n6uZE9IRmPBCQZLB4ZZmP87nICJ9geWzAqVACdmbM8uoPu1R5k/j0HQRglUid2K4ic
	 VWbSQNKqYS5J/mmsz6t0cg7j3i7r9AhcL4TmZVgenPshal/LQ8c9LZX0hIjY+KgEOGKMM
	 2+Og7P8DtvSKJAx7vNAD7pzqf1+YwAji0ZhxcSjOD1uIyQGQ6hm8I4Bf9fOzmmtlxkbeB
	 yk1cc003LtP1o9S5CpG4DSACKme5GmU2Y70xE3PpS6gy//Q8pQebhVS5l5jnSeGtvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XwbxspTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D662D606A322;
	Fri,  4 Dec 2026 10:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XwbxspTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529781F000CE;
	Fri,  4 Dec 2026 10:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381943;
	bh=aMtMy8fW4nVsNG+jkiTA88UiNNHPWJlSq56KH6RI1AY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XwbxspTHFfiyeUJFhImQsJ6WbPPpHPr/0uY6Q/h6SQVNYc8NA4iyhboykaQtwh52P
	 zBBzf9pP/PBWnPo5scc6PIoLzPi9vZ48YEdixN9We+efZ1zobWuLI8HJIdfiC5HF8y
	 xpl7liOBTVxl5Kjdv2Zem+/TDq9hJVjQLQ6NmJJI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 241/703] tun: flush uc and mc addresses in TUNSETLINK
Date: Fri,  4 Dec 2026 19:02:20 +0900
Message-ID: <20261204100634.217398270@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 5677cf0e039b3cabf79d5aa10facbdb54aea93c6 ]

TUNSETLINK changes dev->type and dev->addr_len, but leaves
dev->uc and dev->mc untouched.

Entries added with the old addr_len stay in lists and rb-trees
that are now searched and dumped with the new addr_len.

When addr_len grows (eg ARPHRD_NONE -> ARPHRD_IP6GRE), dumps like
/proc/net/dev_mcast and RTM_GETMULTICAST expose bytes of
netdev_hw_addr that were never initialized.

bonding and team already call dev_uc_flush() and dev_mc_flush()
between NETDEV_PRE_TYPE_CHANGE and the type change. Do the same
in tun, but only when addr_len changes: if it does not, existing
entries are still valid and there is no reason to drop them.

Fixes: cca8ea3b05c9 ("net: tun: set tun->dev->addr_len during TUNSETLINK processing")
Link: https://lore.kernel.org/netdev/20261116024056.1274402-1-bsdhenrymartin@gmail.com/
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261118125443.1137177-1-edumazet@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index d0e7252d8d363..4419f7d1f50b7 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3247,6 +3247,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 			   (unsigned short)arg == ARPHRD_6LOWPAN) {
 			ret = -EINVAL;
 		} else {
+			unsigned char addr_len = tun_get_addr_len(arg);
+
 			ret = call_netdevice_notifiers(NETDEV_PRE_TYPE_CHANGE,
 						       tun->dev);
 			ret = notifier_to_errno(ret);
@@ -3255,8 +3257,13 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 					   "Refused to change device type\n");
 				break;
 			}
+			/* Addresses were added with the old dev->addr_len. */
+			if (addr_len != tun->dev->addr_len) {
+				dev_uc_flush(tun->dev);
+				dev_mc_flush(tun->dev);
+			}
 			tun->dev->type = (int) arg;
-			tun->dev->addr_len = tun_get_addr_len(tun->dev->type);
+			tun->dev->addr_len = addr_len;
 			netif_info(tun, drv, tun->dev, "linktype set to %d\n",
 				   tun->dev->type);
 			call_netdevice_notifiers(NETDEV_POST_TYPE_CHANGE,
-- 
2.53.0



