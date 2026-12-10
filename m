Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911906;
	b=VPOflq9g95mUz3eqb4n52lThfUGaHKSpR0/Xa9XqMmeCfXKX+3R4lPUZZw7HcSJHU+Qx
	 YmHz9u/Wx1ingpqgsSwK/bQmnSRHUuPnx+xkgOC2uIVFl0hI465gWqu2e/DmGFPRXGkVQ
	 ZUsiXxsCwMDjX0Un03jCwzZ0ai7w5mY64eot9m6Fyx3DBBUM4VORP9NFOfjGEC3m1rPil
	 oCxO4GjQg5TRLe5SyeXsovM3HJltyBKyqSWTxAgdWFtJ74PSUOUTaftqxhbkqyX9we0mW
	 waglL5XMkVi2GPMSwqS3abamEKTep4ud+HIcNk2hmG7v9lK2i3YVAthocjPj/WbaP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0s7PMmitCYUn1SyZ0bBvJTPqEy2hc8vGOo5/9C8pePc=;
	b=qYh3doS+chhVqSICcJOmHbeZspuqCL5xNJJNXth8aOkSgYwm/zS2sntEukZ/FmGPK8PZ
	 Jer82CwS06eYAWN4WJB4HMBoJDAESBBcFBgYcWhKgr2GAcmy42jZ6AzCzWTfHAYrqvPvm
	 bkD0rGNpcf58iy0DJEYEGJ3lEZE8l2QNqiWmLPoOAWz6WWvSQmKm1tbp3BIqXtaQhq6FK
	 OZAK9EOjS8NSNmRpuednbDPEUu1MxZaoPPny4ubzuTRmXCzCMaunGpAfn5RdknDx9Zqqx
	 mFk3MnoqS7W0S6aBhBUt2EELA8bG4ofQJ38er3k8srJFIfv+A52dpKfxYMVKFpOghwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2qJ5uC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC37606A31D;
	Thu, 10 Dec 2026 14:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2qJ5uC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406CC1F0092B;
	Thu, 10 Dec 2026 14:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911905;
	bh=0s7PMmitCYUn1SyZ0bBvJTPqEy2hc8vGOo5/9C8pePc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q2qJ5uC0DOxnAKW9nGgeX+T4MkraTfsmqDZgoyA0xhBK5g2t+2tnGmbes3hnMNdUa
	 w2jLJSOsI88M1+QW0yJVZOyaFj8gmsurbi44Q9GBIwvP5/P6c9RmacuaxsRlvLPoxV
	 m5Fe8GRodv41JVGM/v5rRiZZomCxSF/R8Erl5o04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 125/588] l2tp: reject short IPv6 address attributes
Date: Thu, 10 Dec 2026 14:33:17 +0100
Message-ID: <20261210134035.280542622@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -907,14 +907,8 @@ static const struct nla_policy l2tp_nl_p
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


