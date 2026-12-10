Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917916;
	b=TkrNwr2eVkpvuS1foKkI1Kwu/odOkVe/Bxu2ZVlrhNY7AS1vz7DEwvQIGig3RyMERKUV
	 mCbL2reOdiVEoe4nKsLhisfa5rPlCGXFfABs6lbuh+LzQPrlHALS8vu51EKkZI2E0q0Xz
	 j546nM1ahQjGVOE7lwV1polQL12iWXjmOCFnbG+oQk4zMmO4C/e4HPdIlwmwqMJlepgQA
	 w89mZooTmnEpufbVYIdbnHbQH7+nud0dsF9JbNtXRDKIp3+FRpcdRhf/tB3BqJ+v2blV2
	 cypggsF9wmOHA4fSvSiJMLqx5PeDeYMWxZluK/BXTDgZX5wyt8vdGrl/chruLiCmkWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8dfxoPhe+20izZooVfJUHoknBaZsegl7jG5xHdqg0Y=;
	b=kXXgeFNP2iCMvrm2zYtvTIDPywTOuHRDYZHOEgtivak8gsZLAPPoF5ggxS9iZ63QxE9t
	 P2YVl4pkGP5WGudJOslwCrp0awmOvZ8z+XrKSexE20c+m2DLheGEJePTRl76R6G7QLpYp
	 /mDnFimRJdnGFtmt24uBRihcBj/5h8+Zq5vaG5v5Zt37AhXJSTfSGgcJjxyG1/jktEevT
	 HrXlnpxSHC7eRuIjc30iC0wW0hiIip4QXo/3csdQJPKyCnyywIdN/IGmkR9doJQc644/J
	 p7VkxEFtx6Ec79iYvOE02sGycdnYVnhVzIHQWhdCd91+jTWx4oZENEe+7G1A2vQObaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RK1HMvix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CC6606A31A;
	Thu, 10 Dec 2026 15:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RK1HMvix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90BC1F0092B;
	Thu, 10 Dec 2026 15:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917916;
	bh=S8dfxoPhe+20izZooVfJUHoknBaZsegl7jG5xHdqg0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RK1HMvixv6xjTav0t/orixIfTNo9Lv06YQgQTGrgES5O0qfEsqO1s9+z0CCIGqEjX
	 3TNb+udqqIAHyKkNtByLxWNJgpnO4p0DJoNzWQKTIN93EUb1arIXsDVYwihf77O59y
	 iYRAw/j+alBbmPSzNzFM0B4wnBRpzNZYIzdxShuw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 360/443] ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
Date: Thu, 10 Dec 2026 14:39:23 +0100
Message-ID: <20261210134029.665832072@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Added an inline 64-bit bounds check before the existing setter because skb_set_transport_header_careful() is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/mcast_snoop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv6/mcast_snoop.c b/net/ipv6/mcast_snoop.c
index 04d5fcdfa6e00..7f6ec81c0b887 100644
--- a/net/ipv6/mcast_snoop.c
+++ b/net/ipv6/mcast_snoop.c
@@ -56,6 +56,8 @@ static int ipv6_mc_check_exthdrs(struct sk_buff *skb)
 	if (nexthdr != IPPROTO_ICMPV6)
 		return -ENOMSG;
 
+	if (unlikely((u64)skb_headroom(skb) + offset >= U16_MAX))
+		return -EINVAL;
 	skb_set_transport_header(skb, offset);
 
 	return 0;
-- 
2.53.0



