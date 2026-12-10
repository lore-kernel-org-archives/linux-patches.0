Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917273;
	b=Vks8i7vHDjg+2dMtV/vSoBZNYsNEgNpw7VrukZ5ZQSbwONdT7XMSYXfJ2h8YSwheeQFP
	 jEgnnVOLFCr7i6nR53ExPohk52gTaEClrzDsuTHjM0jpyxaxj0FqqheMaR0CACCq0n07B
	 DiFXJy71qvUdXQXUdM2IAOw8sU3KnbbhJMTaet/GpSHEhQU7gZlYJKrLcK4BVqGvwG7pn
	 3epcW1sjwnPC9hboJ3enjmzs0LdlKAM2e7NrV7pDF00aRP/FnznMor0NhsXARphuQHLVo
	 E4Mqg6fafQMfdkIIQiOfo5gpjSgxgU2M/HLDyvedWRmQiJxcV2nhaxCL8P6149gGGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X6dsstHUR2Ql3CJOe7FNx/1Ah+awzetTswZmPfBNI3o=;
	b=Fuv3HZwaCp2Y9vMc9bbYbBDObC1UEMdwq/e9KeJ341BKDpz+hgayfOo5sTbXAkTQsTZd
	 KYmcY3sZBSnK/ocMJ2j988k/bAyz/sTQjm+S/JMgjGzZwzzQITMwKPuICE+UePDZWaPVw
	 Z8W1j8EDSC1CXG43gYS5InJPgWSUE7b6MU4AzIUBOD8PLH/IVsQNggH9/Qbb4Wuk/xBZC
	 HOYRjI+U6fbtZxZ0ThHoycb9M/PIsZCjTWiZPHNYn6XcRgwf1WdPrX9f4A/EPLJ5wJwzZ
	 8PEvBEEkitMmUcFtrnZnXWj9QWbcovoIRXMso3zt2dFTXUuTYzL7WzdHqe+MRMm7DfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="BUA+Hs/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0ED606A329;
	Thu, 10 Dec 2026 15:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BUA+Hs/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AAF91F00A06;
	Thu, 10 Dec 2026 15:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917273;
	bh=X6dsstHUR2Ql3CJOe7FNx/1Ah+awzetTswZmPfBNI3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BUA+Hs/LE5Kc4TC3pBPM0PKxcDClh3ct7RlBd8NXfLxVA5LPZUztk0mwswdN4iIRb
	 38Oqln6YxDHiJm6gX/WQBxqAqXbSeJpOLfIH1K6thTZ7s9059l5KjhFDSXkNMpUiPU
	 dcUrS5mLU2ihYmQExr7wSWSWgmzFO6/kJ7bmmujg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 171/443] tipc: require a NUL-terminated media name
Date: Thu, 10 Dec 2026 14:36:14 +0100
Message-ID: <20261210134024.618483860@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit a459df8f58b768e97b3916c2fe1b448c423ed46f ]

TIPC_NLA_MEDIA_NAME is an NLA_STRING, which may lack a NUL terminator,
but tipc_nl_media_get() and __tipc_nl_media_set() pass it to
tipc_media_find(), which compares it with strcmp(). A name without a
terminator at the end of the message makes strcmp() read past the
attribute:

  BUG: KMSAN: uninit-value in strcmp (lib/string.c:267)
   strcmp (lib/string.c:267)
   __tipc_nl_media_set (net/tipc/bearer.c:82 net/tipc/bearer.c:1381)
   tipc_nl_media_set (net/tipc/bearer.c:1426)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
   genl_rcv_msg (net/netlink/genetlink.c:1209)
   netlink_rcv_skb (net/netlink/af_netlink.c:2585)
  Uninit was created at:
   __alloc_skb (net/core/skbuff.c:716)
   netlink_alloc_large_skb (net/netlink/af_netlink.c:1202)
   netlink_sendmsg (net/netlink/af_netlink.c:1896)

Make it an NLA_NUL_STRING bounded by TIPC_MAX_MEDIA_NAME, as the link
and bearer names already are.

Fixes: 46f15c6794fb ("tipc: add media get/dump to new netlink api")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/179553307369.1670514.10258867019821056369@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/netlink.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/tipc/netlink.c b/net/tipc/netlink.c
index 575b6f71c09ec..64c094fa438fb 100644
--- a/net/tipc/netlink.c
+++ b/net/tipc/netlink.c
@@ -137,7 +137,8 @@ const struct nla_policy tipc_nl_bearer_policy[TIPC_NLA_BEARER_MAX + 1]	= {
 
 const struct nla_policy tipc_nl_media_policy[TIPC_NLA_MEDIA_MAX + 1] = {
 	[TIPC_NLA_MEDIA_UNSPEC]		= { .type = NLA_UNSPEC },
-	[TIPC_NLA_MEDIA_NAME]		= { .type = NLA_STRING },
+	[TIPC_NLA_MEDIA_NAME]		= { .type = NLA_NUL_STRING,
+					    .len = TIPC_MAX_MEDIA_NAME },
 	[TIPC_NLA_MEDIA_PROP]		= { .type = NLA_NESTED }
 };
 
-- 
2.53.0



