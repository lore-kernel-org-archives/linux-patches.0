Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915213;
	b=hz2gTW0JXSbrQBXmQVzbYUrTYGHW/EXs+I1R5+cHQ1BvmrpsnTbuS74Sx4gfCbaGu3+0
	 egn9QIFgkXIp2skKlYhaDFIjwqbekWvp/RdNUE2dm8Bic6AtXForPX8A9dVvPYQFCL/qu
	 llybiZGLJhy0v36Ba05z3Q1ktAO6B7Tb8r1U4wYIe5WOwE2cYWOUF9JENCJkpUuVb3zn4
	 wZpUfO9DzUmBi1cvEZTY84CBs8RmvW9t/FxPHXNpz0wvF+gEf7M0pmLRuP8uAytWLKEwb
	 eFUKswNKjOxdRBYuednkA/C7i8EBIcRFZQYasvj8nAIYTm/KgUVbVLnOzMHPhZE0rAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HXN2gXQwcB1+xgDmjhhExDqqPpR1MwxT5DZo0xm10HI=;
	b=dqVpsKcYMhQfWRZlmFWve2TdQ+C0w+salmkMdrZ+IqPxPSFUjkrpQ41kUyruRbdUKvTc
	 a+jBK9tGj7xSeIfZZekX8515p33tXvkhaw3cAFufgFWjd+Y6DIrHHjRJDJIG2Kt9ssAWf
	 oyFMsJOtXp7sRPiiQQTxiJhI0yaH4dAR/BiYJAcFxXJJSUX7dqsbWCTos5vEaXHmRjffI
	 u5DcZSoD92oXEeK1BLCAi8ZSs7UFzeXYj4WRmOyuIz9+wN3V03FhGhbHb76p+loKXKxFy
	 iPaTinVbwpCHc8abAEOJbxKJCwTR9yoJzV+EYzL7Dy3aov64zrz7qaXlKZOMtBjR2KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ge+YzJ74;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F89606A338;
	Thu, 10 Dec 2026 15:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ge+YzJ74
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6B01F0092B;
	Thu, 10 Dec 2026 15:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915213;
	bh=HXN2gXQwcB1+xgDmjhhExDqqPpR1MwxT5DZo0xm10HI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ge+YzJ74R1Q6A9MhdE1kMOkCC2++lSIlSe4msV2IAtCTyvn86u+9Q6MLWu7DlBkYT
	 P5OnnPsoUfqs3V39iOFOASgcfS3+1CP6tGeLzbhXP4m6WT5GYzuFDVspTGcVB/fSUf
	 UVi4A8fGJohR+m3AlsMK3ihoNWZ6BZgUfuJTyYlI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrii Tereshchenko <opensource@andrii.net>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.12 542/592] xfrm/compat: pass on the translated length of a socket policy
Date: Thu, 10 Dec 2026 14:40:13 +0100
Message-ID: <20261210134045.934774059@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -2183,7 +2183,7 @@ struct xfrm_translator {
 			struct netlink_ext_ack *extack);
 
 	/* Translate 32-bit user_policy from sockptr */
-	int (*xlate_user_policy_sockptr)(u8 **pdata32, int optlen);
+	int (*xlate_user_policy_sockptr)(u8 **pdata32, int *optlen);
 
 	struct module *owner;
 };
--- a/net/xfrm/xfrm_compat.c
+++ b/net/xfrm/xfrm_compat.c
@@ -633,16 +633,25 @@ static struct nlmsghdr *xfrm_user_rcv_ms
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
 
@@ -651,10 +660,11 @@ static int xfrm_user_policy_compat(u8 **
 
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
@@ -2942,7 +2942,7 @@ int xfrm_user_policy(struct sock *sk, in
 			return -EOPNOTSUPP;
 		}
 
-		err = xtr->xlate_user_policy_sockptr(&data, optlen);
+		err = xtr->xlate_user_policy_sockptr(&data, &optlen);
 		xfrm_put_translator(xtr);
 		if (err) {
 			kfree(data);


