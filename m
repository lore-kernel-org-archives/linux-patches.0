Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383496;
	b=meOzSSnOxt4JWBAmzj83xIY4deZNOy+Lkq682Zve++0fRZ76tjJQdMVK72kT1W9lvgdF
	 vvNMCLnvVhzM9DDHVTvPWUGrO0QdHiWY/8ZMn/F9a8UA6dd3fdFJb9UluxGTxUKfaRY1c
	 iqySatqrbIKlefIAn7vk+nk8zkC3SSdvrP17zPiqpQ1My2JDDTSIJ4smwKTEF4pM1e1ew
	 2vr6n+TbbRa8eE9Wu+nBnP+cL7/7DYQ8usFylSxHHBebYwiPgCz9JNAO2zc/2Y8YotkuZ
	 MuCoyRL1kHPtKq4rQNPyQnxsC4Q1cYwW4/yyTi0EH5/HXW5xBIZEvg5E+f7WYkVRCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B21jow10TIcBWlIT20fn4oWj0BTReEpZBueUZHu0aOw=;
	b=D7XattOjwOUEHMkccONDwjniW2GZfgSES2Zko30EnnoA7FkUnsgI858KqcMYu074E38E
	 ds3oEH+/OrniPt56Ty7EdSyWZ9VBnT3KIlAMH9/1tNXzpHX8uIi4zggmWRfWJliFabNyq
	 auQfUih2IZ08miHBMRwLmu7ZYhnWhOOmz+MIgI4CADyTa/SZGMIIfYezmIooVgS10IEpE
	 g1F0XSMHexvcIEp5poV0m6Kj/NLsnqQcSdjSqRkIs7LwFgRSPilJ8Nss7bZySW55yPxBY
	 On39rgfntaEYaoLixzHzjJ5WiWTnyZ5ZaoduMCeqlgAUs9eFhDax/j/7z1YQsTVNXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WkELv7yU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56A5606A322;
	Fri,  4 Dec 2026 11:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WkELv7yU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE891F000CE;
	Fri,  4 Dec 2026 11:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383496;
	bh=B21jow10TIcBWlIT20fn4oWj0BTReEpZBueUZHu0aOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WkELv7yUrKd8GRrdk/pR0AZV/bsnk/tGl2+3FWSNYvau5FN0BkECzpxtkesHh0A1u
	 Pzt0nCI8OrY8iGtDdQsHMvLLQZmScIn+CCUnH5wOQWJlbI/ZcG4V426JNQf+OTUcqM
	 68xpzmzF2jl/rvbsgU4WMjvC2cQJpicKidLIoxhU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 247/555] tun: flush uc and mc addresses in TUNSETLINK
Date: Fri,  4 Dec 2026 19:04:50 +0900
Message-ID: <20261204100618.580145494@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 016fc158e13af..815a0b8319983 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3282,6 +3282,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 			   (unsigned short)arg == ARPHRD_6LOWPAN) {
 			ret = -EINVAL;
 		} else {
+			unsigned char addr_len = tun_get_addr_len(arg);
+
 			ret = call_netdevice_notifiers(NETDEV_PRE_TYPE_CHANGE,
 						       tun->dev);
 			ret = notifier_to_errno(ret);
@@ -3290,8 +3292,13 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



