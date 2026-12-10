Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915639;
	b=2mmakLeWaN+PFxWo5k/Tayp6RkBvBQBnKdpof/LIQS4jkGrcogEvdyjSuzUaP05RZ6bn
	 qR9dJSgl6eCcNTLcnlkoXdLCOPnQN2RR12mJEwlyxiCcfqknrLJJYgfq/ZwK3Q9Efrjrp
	 bouGaYl1ecjpbG3G4KWDH/s9mq+CKpjELrzqS2g8WXIJtcuyW1pOC5hty1fMEr4LpztnL
	 DshDJDI5BqIFmOl3XbM9ZQtgncp7wxiEAT0fQ1S+vrV8rrw1pm9NXaIyCMqgJZXmYPXdm
	 biCDRaLhs9wUoJ/J/91fv1ISht35Fgm0IBv7YPYUD0N0kFauy5hLM1Oe29TmQcOwjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i931bMKqzRdEP/LaTbnMbPvTXmouvAlfPfBh+gjJqo8=;
	b=vrLG/F2S7XiVnVuqm8VXFpRofblWU0cPE+7Cg8hxC/R0GccMvOLsC5LeThEEbVeeidJC
	 ZNQ639vPY8/09tL6iePK4exDowMiX3I5a/lszWIxShsGhuol21MV1NpiS6FnrpwFt+GM1
	 5MeqNeayUlRNL9ErevGxObuchsaRgrNcUC+TeP1C55KlRL13muQzM5U6K+oowJ3mihPO1
	 A7xcYyVjsqktY4jwCJxJFIBG3jbBJSHB8zj97TZhOFcrY7qxOrwSMW9iBeHdP9CZIqMCk
	 /gQh7OLw/ZF9TpuctEA4HkJPrlQwvChlpBDOmwPqsFeqQ5zDdy29PBW4NUZCfRyuo+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oxBXeNNQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B60606A31A;
	Thu, 10 Dec 2026 15:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oxBXeNNQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217AB1F0092B;
	Thu, 10 Dec 2026 15:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915639;
	bh=i931bMKqzRdEP/LaTbnMbPvTXmouvAlfPfBh+gjJqo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oxBXeNNQEeNFFsAycQQneEhPETH044RNVsQvO5RrZFdZ1mU2Yf80Cj1lNdGOejaGI
	 d4fsKPPzRgP8IPuXbqHtc8eW3rz1nhAlAEs+ga/JAx7NW9144wMsTuTP+mHaYtt5u3
	 HyMPJpNBprXwWjTiog7zAEmy2Phi2gh/40HHRjnY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 067/502] ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
Date: Thu, 10 Dec 2026 14:33:35 +0100
Message-ID: <20261210134024.951830353@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 425b1fe50b71628299d33faff28057e7fa4c60c7 ]

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

ipv6_mc_check_exthdrs() stores the offset returned by ipv6_skip_exthdr(),
which depends on the extension headers found in the packet. Should the
value be truncated, ipv6_mc_check_icmpv6() and ipv6_mc_check_mld_msg()
would then validate and parse the MLD message at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and treat such a packet as
broken (-EINVAL).

Fixes: 9afd85c9e455 ("net: Export IGMP/MLD message validation code")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261113124625.4010206-3-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/mcast_snoop.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/mcast_snoop.c b/net/ipv6/mcast_snoop.c
index 04d5fcdfa6e00..7abf79815aa23 100644
--- a/net/ipv6/mcast_snoop.c
+++ b/net/ipv6/mcast_snoop.c
@@ -56,7 +56,8 @@ static int ipv6_mc_check_exthdrs(struct sk_buff *skb)
 	if (nexthdr != IPPROTO_ICMPV6)
 		return -ENOMSG;
 
-	skb_set_transport_header(skb, offset);
+	if (!skb_set_transport_header_careful(skb, offset))
+		return -EINVAL;
 
 	return 0;
 }
-- 
2.53.0



