Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389061;
	b=LBdyp64E8kf+aKe0x3ONwmSN8vk1ddOTWhnHeJN17ljeWlAe/Sz5C0IYKk8HX8N/O5Po
	 AwHZgCFKNuXY/VQm5/vokGhELcUNaE7aOj/vQjKLkUbAJOat7mXmIiQ88BqqMZizw/0z2
	 1aFR9LWt0RW6AQnTl1cWRMbJUJ6WKGgkZ59bkh+DPVM8M8tdVzCobY82+QpeMxE7Z6stH
	 2eczP/764uavTPtKChYIa34QWYcZv3Zvz6UZ72QJ1eBRpQAAUzOScnT7bJ/el8rg7rL1i
	 vFK+BAHBMYeDLqHH3SyVdLl2ZHNjiAlroXysmShLPdCAoRbfDoF+sWireldmMX2ix9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hm/cxwsgufwNDCDXPA4aeL01TPB2ZSTPNKxeHZ5BS4c=;
	b=q6TDEW5LwpDH8Gy2hvaAmstoRXhrIWFtkZ5folvJI9se7bhxCneVVk9fL2hSezMNXdEU
	 Bkow2xZQ/IjusPGQS6FE9zttZZpZL1fPq+mMDKyfQJz9xRvNhLxROT2jqYP4rxbXtQ9me
	 004yA38BabR6dLKHLeCKeobTw5fa9WFPBl1zEb+lYeG1EYMFBJaY6nO1hZ+VZzFkdG8t1
	 4qj2tH8SIxr4iG3J0WhYhKCOae+c8kezIz99Y1h4tN2ABt1v9ZTJhRGXWUNtsnz0Fqmg7
	 yy4iFVNrNwCosoVfq/YLEiYxs8304NmD8RwKJWxZU66CkgsKHmNJbYNNgp9Kk7PsWWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uu45MJxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E53C606A33C;
	Fri,  4 Dec 2026 12:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uu45MJxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F441F0093B;
	Fri,  4 Dec 2026 12:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389061;
	bh=hm/cxwsgufwNDCDXPA4aeL01TPB2ZSTPNKxeHZ5BS4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uu45MJxcjX6CDyjGjh8v2FWbhIbJ1iQd4ohy/LL+ODgX6xrcYTXoXU8LuqQttODdN
	 XfsgFLQXT0bNzbq891RbYDLIiS1tnCzPNywnj/hlNMxd6UVkfrTua8Q2PxFMw0V3km
	 MmdGqHA7raQVWhHCk1voSGVP7VHVr4VRcM62WVvw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0853/1059] tun: flush uc and mc addresses in TUNSETLINK
Date: Fri,  4 Dec 2026 19:06:24 +0900
Message-ID: <20261204100706.121830025@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index b03628642c2c2..bf6703191b295 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3255,6 +3255,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 			   (unsigned short)arg == ARPHRD_6LOWPAN) {
 			ret = -EINVAL;
 		} else {
+			unsigned char addr_len = tun_get_addr_len(arg);
+
 			ret = call_netdevice_notifiers(NETDEV_PRE_TYPE_CHANGE,
 						       tun->dev);
 			ret = notifier_to_errno(ret);
@@ -3263,8 +3265,13 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



