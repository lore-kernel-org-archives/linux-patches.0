Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380274;
	b=r2UnXnQeX7ELojfUBIefhFDIwN4dzb+GEY6O+BXOTIcbWB83UPh1LaARe2GrlaNigod/
	 nonQU1GCXPLrxD6QLiit4dWC/JsX9p9GmNZ4UjTKZtn3K51KfzHrO1mEb2ezoW45pewoQ
	 CXiCVOO1WahV/JCYACK5RC+WJJKgLa2KeBnERZ36eBdoTw5G5zfYZLJF3I8J4A9zrzYpN
	 ZNvrWyiinfM7vPSakLbMWoyZ9tlra57jmVM/5XK1Sk+WBoIC4kzE+l6V7aJmnEtx/JDt4
	 KLKxjk2I0afeBFYYVed5/LllAV4pNsrBKvy5uQQrmqxzm+LN3zSZSkl9MiSirBHSFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XVy3ZVfyoS6TzX7Y6Yr9VrnAa//w2SDbA1EtIm237hY=;
	b=IbHV1ZUz3dWU5wtTQBflFoTj3JFMnF2jAEn8SUJTZuJwBTVw0JSH1+0H9inxdlLWi13Y
	 4UqLMBC3ODzR4iLm6S8Gq4NplR1rikj4FPPgwyrBIm8XPhGZcWLGQySSM+SeZv4WVvnVY
	 R34XIJsQxh7k9KMbHn11xxU7+gepjx4k/BPfqapJKSbCGaQUM5RlSXjyfGzN4Q3jQ6ZqL
	 gOIlUMnFhDIxaWK199o0AJu2D7H0ckYOfxkCSCfMvc/PpzKzisDmAO+fWb2ruWanDkDUF
	 5KOZw+Zl6D34ikOoshU0rnpBEXkAqS4fZ8GpwJXX+ZJicPwF4OtIHzAP+7xib7QKP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rVaKdVDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E717D606A32D;
	Fri,  4 Dec 2026 10:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rVaKdVDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1681F1F000C2;
	Fri,  4 Dec 2026 10:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380273;
	bh=XVy3ZVfyoS6TzX7Y6Yr9VrnAa//w2SDbA1EtIm237hY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rVaKdVDAvhv/KaQ6EJk9i95J3qbWGwM4m0nDWCYYtybtS5L35/ZpsgNQNMmsve2Eo
	 BfbWoOlEXoP4hfvybS0+CvZnPyqgR/G67pDM3BaWgdcLg6zFvBNDzqsVaJLCpBtqiA
	 v8S7pLMv/+0Yf8TWSvecBkC29DYH9O90K8uWDWck=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 202/742] tun: flush uc and mc addresses in TUNSETLINK
Date: Fri,  4 Dec 2026 19:01:06 +0900
Message-ID: <20261204100640.452096651@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 970788939ac54..8fa495a2787ae 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3383,6 +3383,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 			   (unsigned short)arg == ARPHRD_6LOWPAN) {
 			ret = -EINVAL;
 		} else {
+			unsigned char addr_len = tun_get_addr_len(arg);
+
 			ret = call_netdevice_notifiers(NETDEV_PRE_TYPE_CHANGE,
 						       tun->dev);
 			ret = notifier_to_errno(ret);
@@ -3391,8 +3393,13 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



