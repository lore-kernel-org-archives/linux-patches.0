Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912304;
	b=x2R6fqn3GLSpl2LlExXVA23ugE+h8tZISHiTBLB62remuffr2gaBqLsYFLAZnVUWA97X
	 Rol+eIFV5M97aukwydp5NNwDtNDnAZH0siCCaDWsI8CNvYLv0tzSM5Mn1dJ5+oYQvlnm8
	 odfBAVUB++HuFaeSMafHmas95VAEt/N5R37StB0Q504ersfiTo+NVlzA4q5TfF53tkWZP
	 ahGIQnSNslEwXBQ+MWF3u8cIWBIVKIznPDVEKIFRKitjTwyUJPGHcvzO8sR3IfqG759ii
	 BjZmuFhphSidqyqHf9J7WOK/OYdEVcNkMUWn5vlWX7tkeCm0por5SzF1iAyG5oST2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ps6tqOi6iDhcyPVntjj7MrKMzZ992jSHhw++HYdUy0U=;
	b=r6o1qLBloqLdJZSKm5/zK+1S5fGcFQEVE11ZpkylAA+2VxV0u+hLNXXh8LNEy7opJ+fI
	 PhMHbL7xKDb8mgJIjDwNDcBCpixY5RoySz3y5gYUmtHO8koGxIhfDHAztZCn9+xmx8m5C
	 KF6CZ/yPp2W4R/mVXdvbCQHZNpv5JhXgptNdwOdgYYVBxLOF84u92S3JYRIiHw+sZ5fEc
	 brOOonSmlRWP+7uR4kktgjeghSb0GsgryhTR9mgHOCMXOSPfk0lc+VIx6muAbxJmVDe0y
	 bweg1lX2AbnjoO1dWFrVY+bbzjRgw2fWJ45Z1lBdVYarKZZ4XLVxonoB8R16lo1ctkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SChLSm0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4000B606A31A;
	Thu, 10 Dec 2026 14:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SChLSm0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9A51F0092B;
	Thu, 10 Dec 2026 14:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912304;
	bh=ps6tqOi6iDhcyPVntjj7MrKMzZ992jSHhw++HYdUy0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SChLSm0rYr2OLmFI0A3xB+qwexJfOdl9GS1PwINfPAxBikeV5KD5dVeNKkAy/gyVq
	 O71YwX7RgaTGckBJe2elCrfs8dVS6EyA9/giE1jq8iqXwidau8WP48q5LA4nkbb7Y0
	 Tr7rgP2+3V/e3vVf3/VpJBl+X3+cYJFXy0vTAeO4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 265/588] tipc: require a NUL-terminated media name
Date: Thu, 10 Dec 2026 14:35:37 +0100
Message-ID: <20261210134038.914740992@linuxfoundation.org>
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



