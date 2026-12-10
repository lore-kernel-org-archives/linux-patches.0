Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913533;
	b=TqVJGw905YTI2UtovjkDCXT7OnreLilrhk/WQ63xLhVlXP5F6rXhQ91byEKyXp0EQZJE
	 d7B6pmukSbWlD6cdt1ppFo6dhJtswpWAHat6HTMH1Rj2OsFa2J6N+3F1r2MLViYjDJGux
	 N5zPH1Lm+QWlAnADYAwJLHr2zbzUWMUWS09Jv4qytb/die9/S7vHxp9pOiOR23WdPHvRj
	 n6KAv2p0RBWs0AB5oDaFFR0vWb5Kas3jNxmcD3oCG6eL3lpmEqrezukDCOUtk7q95ZOs0
	 dMCszYmXRL3O7TvzoU2SOASGp64y3c21pnyBCLMZ4LvxWlk31kXwj3yFII33vec0Ozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xdhjCKkpVHq2rt2YP36XTN+j7UEU/qJOVA2J1ZYDsps=;
	b=a/AaHomls/0mOAK7xrq1ChXsDjjlMGgKmmkMFPECSE5tEtmjat4FTk1QJQRP/wTQlQlN
	 4MjSehA3Db4tFYtvNHvwnYrk8OhtjYA4TwBaBtXwKpk1eCxLxu1ixnjae7NayOJ+yybi/
	 aGdhHKZOSXW74YvLCUeCNEO7TQqVTTaMNNF4+nAX7GpOK1DrE+odk7kd6DmJUvGuS++2J
	 zVlLswrdcJcOAflqnmznOyPohI9DoHoTmFRiYkEseaIj6/7ih/alqAo6f75mPieX98KJh
	 CsX4F5RNBhcRdN5GmmJqQt/pzvPMSJM3qVaJsh2E9ytztlVfFQ1AG1ywbomX1FHGh1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JsxMt3dd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DC2606A31D;
	Thu, 10 Dec 2026 14:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JsxMt3dd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A801F0092B;
	Thu, 10 Dec 2026 14:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913533;
	bh=xdhjCKkpVHq2rt2YP36XTN+j7UEU/qJOVA2J1ZYDsps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JsxMt3dduXvwtV4sVK4bzS0YVP6JA1k1UMJZmP25HHGyEnTo/I4l2tBaa7os4Ieo8
	 EVkpqpesIQcT2011PXahleLcGfCDlsDHFBOVjTh8a/I/CblUTQp19gWW4FBb+iZYwK
	 V7lqc0zxMwBq62E4XXGglJ2eY23wqC7kx1Iqr5FQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrii Tereshchenko <opensource@andrii.net>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.18 532/588] xfrm/compat: pass on the translated length of a socket policy
Date: Thu, 10 Dec 2026 14:40:04 +0100
Message-ID: <20261210134045.430708658@linuxfoundation.org>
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
@@ -2277,7 +2277,7 @@ struct xfrm_translator {
 			struct netlink_ext_ack *extack);
 
 	/* Translate 32-bit user_policy from sockptr */
-	int (*xlate_user_policy_sockptr)(u8 **pdata32, int optlen);
+	int (*xlate_user_policy_sockptr)(u8 **pdata32, int *optlen);
 
 	struct module *owner;
 };
--- a/net/xfrm/xfrm_compat.c
+++ b/net/xfrm/xfrm_compat.c
@@ -639,16 +639,25 @@ static struct nlmsghdr *xfrm_user_rcv_ms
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
 
@@ -657,10 +666,11 @@ static int xfrm_user_policy_compat(u8 **
 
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
@@ -3061,7 +3061,7 @@ int xfrm_user_policy(struct sock *sk, in
 			return -EOPNOTSUPP;
 		}
 
-		err = xtr->xlate_user_policy_sockptr(&data, optlen);
+		err = xtr->xlate_user_policy_sockptr(&data, &optlen);
 		xfrm_put_translator(xtr);
 		if (err) {
 			kfree(data);


