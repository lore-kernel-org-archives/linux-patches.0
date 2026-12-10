Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910961;
	b=23v/6Mfkr5oF+df9rapecqxwbmNN+kG0oiymlyKJOilho3rnp4NHUfu6AvbixYXD4Xgd
	 hLYjZDkxwcFDJDgI/UWlSU8XqlHE9tJ9S9mUw5kOo9UzxPi/6AFEeSOYMq46niSMjVQ+j
	 Anhu+VS/OG1vRnJYIQvuA6+5ZpfKPWLQsINMnj3Ky7Oiw4vAC4f4vhccteFlJZKDvy7oB
	 xMXZ98ezjOGOERrCpcg8O7peVGus79cZQwe/T4N1Ua4Sl7eizvyNpv7usyiT0iVqdbBxr
	 LcNiMMle8Kkbu8Q4r7m9J1hPkEUWlShJmM4UJYL60TjMdCnlWKDR+RAr03xfnWZwNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hzh2ha79TUxvGQs60W47E+OvuHxuuK2QhU12FAUdAeY=;
	b=ZS/vVvQ1AATh3Fd8p7Cej9IxJXr6Wm+z9j6tTPOWJz7dLeJOlEX2kOrl7fg9iPLy83YK
	 t+u+HSzX7uAhc7KEZE8cDghitTdZhCPxm3raPnzjZSawVTEuAKW/iqCyPas1KlUIjGS/V
	 KE7t3cISkZTASF2tdWE9qLleBA5i+VwQzf8oZRkUsbvI2iU3sBhpEOYV3KuOlj4iE/jOX
	 0HFbeNxwoQ5D6TPHbFZr0p05FTBQ6cS6XDGvmStpFzyi66JSroSZ5JjAkZmMsu/5mNKbs
	 PQw0AUbApuVOHTvyfVHQuOSPOC0oRAsfHkKZtwvzk1Sk1nVTtZ7tgaL0LT2YjUffe7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=doNEHBBd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAB2606A31A;
	Thu, 10 Dec 2026 13:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=doNEHBBd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0131F00A1C;
	Thu, 10 Dec 2026 13:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910960;
	bh=hzh2ha79TUxvGQs60W47E+OvuHxuuK2QhU12FAUdAeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=doNEHBBdnlqCuA8lGhxDN9TKBxzfQO9DjbR34SD61CAd7Bwf4Z9T5a0BdoG32EmKh
	 dJKepuOsScyf5baKJHWggvZ7qG0tTaHO7ykqewR+rR5EAOg/cBZuVcMkVZOnbJCX2E
	 r3E+joRzsdoN9muKGnL/OZ6tH0xzBjsecT4WheJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 299/509] tipc: require a NUL-terminated media name
Date: Thu, 10 Dec 2026 14:37:26 +0100
Message-ID: <20261210134031.278996491@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 1307dd1a96134..4a861a7eb3f6e 100644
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



