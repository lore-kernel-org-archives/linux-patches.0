Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386447;
	b=w5ySU4YG8W2RvpC2EobIeZvP7A4LuTOzs/ON6YoDhfygSEZIBQ0ETed7orAFaLBxCmp6
	 D1YxCBXo8iUljaWBchLqoXYrRFIvUooscugjpE4YRUp9hLC6hBTcUUloZujfPT/c7JRRn
	 WocQYOiDiFSF2EifhmaoeTSab3exrazqGM2i/ww8wsbzjD7kMUZQMfIOl/Vnqmw0QFr0d
	 pzGjKABithlCkGGZ0cc1kTHVhSptf8GgSc/Q60uYJDnxax6Nkl6TlAdEvojKGH7MtmoZn
	 kPB8gYtA1F5AVPaCqZBqao5sKZVvUF+HeRrx2YKWDTV1HBdprXrKZ4ih5M4UJQkk2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zu2peKrsVPFx2yBEO++h4JnfkItQBPh4joGgtSL77QY=;
	b=Ac2Fr21t8Nw+L31KpRPpzFhcbAv7we33ZlnJZJHmxDLOyznMuJokhWJB8R9EjwHRx6nU
	 /GqXRX5z+AxoEUo5dsSoACFt9Lko3TUthxoWkLK0jfxvRMFSms62KXu0ZQvmNhunfuCVn
	 +/1na7zIJYWt3QQ8u87Eo1QMpGYbwbLLJzF0clsCtQimaottGyd/Q+rxK+0ibgxoWKfcE
	 GzEdIpv9EkDDgMf973X7bYR5kISjkHyCTlgQ+kZk6DcuIC7x6RHt3DLEp4depOwX1fSkv
	 tS+DMFt1EtpUe/OMvmf0gmt4r56bsDA6q+PZm1lLB4NETWggr/QY1noR9fiLlZpUGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FV+QtM1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3D1606A322;
	Fri,  4 Dec 2026 12:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FV+QtM1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789921F000C2;
	Fri,  4 Dec 2026 12:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386446;
	bh=Zu2peKrsVPFx2yBEO++h4JnfkItQBPh4joGgtSL77QY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FV+QtM1l7OjECsDCcckXtGqeyk0XnGu1NQfuSJWWEFvevqgBErJFZqUhYF3QH1ubj
	 7sp2Ade+X6ZxxPempEt4d3BNu1pdIdfkAoB+W9dUyIhNRCCnFraXdKhW3rbzfqFC1n
	 8/629oxIsPvb4fgWIkZrMh3oXvX0g2/Ony5TBwhs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0939/1167] tun: flush uc and mc addresses in TUNSETLINK
Date: Fri,  4 Dec 2026 19:06:06 +0900
Message-ID: <20261204100726.651117005@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index ea808985fbc4b..541d98231a371 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3272,6 +3272,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 			   (unsigned short)arg == ARPHRD_6LOWPAN) {
 			ret = -EINVAL;
 		} else {
+			unsigned char addr_len = tun_get_addr_len(arg);
+
 			ret = call_netdevice_notifiers(NETDEV_PRE_TYPE_CHANGE,
 						       tun->dev);
 			ret = notifier_to_errno(ret);
@@ -3280,8 +3282,13 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



