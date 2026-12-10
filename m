Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911368;
	b=cYZjaLOkxj6o/r1Te/hFcVUcozAXKc7XALdhCIJTELHZaZrrHdp0M3uLaci7jYtSwquu
	 sSDTYq33Og4y/0k7tbkQsXNBL7OIv2+we8X/WhfbYo3Q09Dq+zSaF7awuXWsnKVRUIvVl
	 hoYG4Q6rZdU9YZJlNEz1+QQBGbxAXWbW/KNuJMBcbeGNmDspgoRssQi475fhpLF+b/7gM
	 Xd5W9PpheHzi3Bde2KM1cVKlSh/vER80cz7qIy9xO07zgIHB5yKNHTXmP3sB4C7DORj6E
	 QhV5v2xlqvC92kErnRo26YqcM9z0K5scLRHOwPOt9dr3U6yg79SNiuZgug1yN5zTLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSSctGYNy+OCB414DymrW2r7XGBMHgjYk731wNde4GA=;
	b=g37Ij0UzcsnOFFHn/XBpwvHTIWQmNmqZq7Thz05dViRhAIOv9q3fMawuYEI9YiuXLw+7
	 FPg3W9bt8c8jCg8RNwVG199vebaPFj4y4he58zNkPksbZ4WoUkcuX7RkKuKfHO/CsXAKA
	 c01FVlFZt2V/8LZqxSLB5QaHJtV/P99U0hMacuVq/6uKZ9iHIHaCral1utnQttQolOOZi
	 145vABac3VDZhae8r/cNghi7WuIPjAg9dql3GdzLyo3DUKrt+Q1maSyr2Q1knZz2Zk2co
	 2y+pw13sWbU/QWVA5koIXKSj4yJ6Az8pNGl5/YFJFr4uzXiAvisMIhAyXbL8Np1+xhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xeuYaMoO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200F0606A31A;
	Thu, 10 Dec 2026 14:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xeuYaMoO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9D31F00936;
	Thu, 10 Dec 2026 14:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911368;
	bh=VSSctGYNy+OCB414DymrW2r7XGBMHgjYk731wNde4GA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xeuYaMoOCm03/tApSZeOtEzxhHHf7W+BXnaoOlCT6KmHyroqL3M9vqoI57gfdjc4W
	 O38VBWQ8pi4oMgZh1w2fxTBBbL3gyRXRDvRYNSq1OJXd9jjNKlUoWbrw5CMe4zbOcv
	 +AQPj0FVpiCu9mW99WRKhl4pIN8VJSuOr2HxXzjk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrii Tereshchenko <opensource@andrii.net>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 7.3 440/509] xfrm/compat: pass on the translated length of a socket policy
Date: Thu, 10 Dec 2026 14:39:47 +0100
Message-ID: <20261210134035.010553045@linuxfoundation.org>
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

From: Andrii Tereshchenko <opensource@andrii.net>

commit 1213df0bc5993e479706c5eba5830243d778f164 upstream.

xfrm_user_policy() compiles a 32-bit task's translated socket policy
with the untranslated length, 4 bytes short, so the policy loses its
last template: an ESP-required socket policy then sends in clear
text. Have the translator return the translated length.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 96392ee5a13b ("xfrm/compat: Translate 32-bit user_policy from sockptr")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/xfrm.h     |    2 +-
 net/xfrm/xfrm_compat.c |   18 ++++++++++++++----
 net/xfrm/xfrm_state.c  |    2 +-
 3 files changed, 16 insertions(+), 6 deletions(-)

--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -2341,7 +2341,7 @@ struct xfrm_translator {
 			struct netlink_ext_ack *extack);
 
 	/* Translate 32-bit user_policy from sockptr */
-	int (*xlate_user_policy_sockptr)(u8 **pdata32, int optlen);
+	int (*xlate_user_policy_sockptr)(u8 **pdata32, int *optlen);
 
 	struct module *owner;
 };
--- a/net/xfrm/xfrm_compat.c
+++ b/net/xfrm/xfrm_compat.c
@@ -642,16 +642,25 @@ static struct nlmsghdr *xfrm_user_rcv_ms
 	return h64;
 }
 
-static int xfrm_user_policy_compat(u8 **pdata32, int optlen)
+static int xfrm_user_policy_compat(u8 **pdata32, int *optlen)
 {
 	struct compat_xfrm_userpolicy_info *p = (void *)*pdata32;
 	u8 *src_templates, *dst_templates;
 	u8 *data64;
 
-	if (optlen < sizeof(*p))
+	/* The 64-bit layout only adds tail padding, and the templates
+	 * after it are the same in both layouts.
+	 */
+	BUILD_BUG_ON(sizeof(struct xfrm_userpolicy_info) -
+		     sizeof(struct compat_xfrm_userpolicy_info) != 4);
+	BUILD_BUG_ON(offsetof(struct xfrm_userpolicy_info, share) !=
+		     offsetof(struct compat_xfrm_userpolicy_info, share));
+	BUILD_BUG_ON(__alignof__(struct xfrm_user_tmpl) > 4);
+
+	if (*optlen < sizeof(*p))
 		return -EINVAL;
 
-	data64 = kmalloc_track_caller(optlen + 4, GFP_USER | __GFP_NOWARN);
+	data64 = kmalloc_track_caller(*optlen + 4, GFP_USER | __GFP_NOWARN);
 	if (!data64)
 		return -ENOMEM;
 
@@ -660,10 +669,11 @@ static int xfrm_user_policy_compat(u8 **
 
 	src_templates = *pdata32 + sizeof(*p);
 	dst_templates = data64 + sizeof(*p) + 4;
-	memcpy(dst_templates, src_templates, optlen - sizeof(*p));
+	memcpy(dst_templates, src_templates, *optlen - sizeof(*p));
 
 	kfree(*pdata32);
 	*pdata32 = data64;
+	*optlen += 4;
 	return 0;
 }
 
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -3211,7 +3211,7 @@ int xfrm_user_policy(struct sock *sk, in
 			return -EOPNOTSUPP;
 		}
 
-		err = xtr->xlate_user_policy_sockptr(&data, optlen);
+		err = xtr->xlate_user_policy_sockptr(&data, &optlen);
 		xfrm_put_translator(xtr);
 		if (err) {
 			kfree(data);


