Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915880;
	b=x0MdLt3B7Hzaczs3e6dZIyXmR6tAvWiB/gV4VecX/91ZDXwSoq/0pvWpf7R559amtKB+
	 r0Xh2ZaMQTG8i3o6zhgpI2HMrLA0+M3vgb5jur2Hv/IJUsCpgQ8Q+1nd9oiT6uxTuSeKr
	 ow9dh3T6l84vYif5ZAIOBJBLUtnCdSZXmAtUCy35hf4cVYT3WAaUpL51Gq9NngX8npvCV
	 yqos8XRgFdliWTXahnomfARDh9/NhEfJ3Y3zl9dzZjmlW1URoYaHZ0Clorm0eSnVvY9ez
	 cNeHtjWhtCwbGerg4rwLB9duIyuSGeOuGlIXsU6ZX/kIvbtDHgdspZZYxkTV1/p8JcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5XxO/5mJl05JzETXfx9e2UNynlxqtNzF5IUkEHSiso=;
	b=yNFRNZCJKPa3raD7B8wKJYo/Tq+3ufs0CF5+rDQGEdAwPaMdNiTcod3wh2rn4B6WUfi7
	 gF/LHmn296voI/mDsKorO8PXfkBIoTxbUmH5c2hSzton4CgC+hnRN6MkupJHAblnrGMoz
	 MKenq3biKQHNMyc+446EUZMMYEjvdBa0MwFlACnH4e+xxcPWj/OHd7Dqut+Ouzx8QKWmM
	 Z8O6Sbga1vljzco8rXeq8ogh4ekumCMhyV3Vtvboe88uPLmboxlWoHok+LVjbdSck+s1m
	 QCYkGqoCUcVMSUUQIMQUsCWwAeQWAqjgsfOezouSXiAG2N3QSntMVehJaybp0b1QGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T0GmTptH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37559606A329;
	Thu, 10 Dec 2026 15:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T0GmTptH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB961F00936;
	Thu, 10 Dec 2026 15:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915880;
	bh=I5XxO/5mJl05JzETXfx9e2UNynlxqtNzF5IUkEHSiso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T0GmTptH3/RtHkuS8PB9xbFuEtGvbbxfQYwhpR5M53WqtlekLfUmIvr5BPnSRaDIc
	 8rSD+Z/l6aewVNCQwU43OtxDaIfhADfwu2RR7Y6o7BbMso6vHqYG9AnxuvwmTrzaw4
	 YLxC2LL0eqCxXDHtpb21Qx2bXH+ZR12xezuszKZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 147/502] l2tp: reject short IPv6 address attributes
Date: Thu, 10 Dec 2026 14:34:55 +0100
Message-ID: <20261210134027.108855550@linuxfoundation.org>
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

From: Hyunjung Ko <hj351016@gmail.com>

commit 3bf0ed5695638db7e57b0d42768754bf29c3bb4c upstream.

L2TP_ATTR_IP6_SADDR and L2TP_ATTR_IP6_DADDR are NLA_BINARY with .len set
to sizeof(struct in6_addr), which only bounds the attribute from above.
l2tp_tunnel_sock_create() then copies a full in6_addr out of each one,
so a shorter attribute makes it read past the payload. If the attribute
is the last one in the message this picks up whatever lies behind the
skb tail (stale heap data unless init_on_alloc is set), which ends up
in the socket address and can be read back with L2TP_CMD_TUNNEL_GET.

The commands are GENL_UNS_ADMIN_PERM, so this is reachable from a user
namespace.

Require the exact length.

Fixes: f9bac8df908d ("l2tp: netlink api for l2tpv3 ipv6 unmanaged tunnels")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunjung Ko <hj351016@gmail.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261117092157.85513-1-hj351016@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/l2tp/l2tp_netlink.c |   10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

--- a/net/l2tp/l2tp_netlink.c
+++ b/net/l2tp/l2tp_netlink.c
@@ -897,14 +897,8 @@ static const struct nla_policy l2tp_nl_p
 	[L2TP_ATTR_MTU]			= { .type = NLA_U16, },
 	[L2TP_ATTR_MRU]			= { .type = NLA_U16, },
 	[L2TP_ATTR_STATS]		= { .type = NLA_NESTED, },
-	[L2TP_ATTR_IP6_SADDR] = {
-		.type = NLA_BINARY,
-		.len = sizeof(struct in6_addr),
-	},
-	[L2TP_ATTR_IP6_DADDR] = {
-		.type = NLA_BINARY,
-		.len = sizeof(struct in6_addr),
-	},
+	[L2TP_ATTR_IP6_SADDR] = NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[L2TP_ATTR_IP6_DADDR] = NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
 	[L2TP_ATTR_IFNAME] = {
 		.type = NLA_NUL_STRING,
 		.len = IFNAMSIZ - 1,


