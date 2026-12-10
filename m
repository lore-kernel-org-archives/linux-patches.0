Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917961;
	b=BLRgcrLYCdAA4WgNUa+LWPCDa8X4WGxQjc9VwI7DqJDodn54nxRlPXl/0NoeDLO3eW82
	 rhORlvQxDdKeYlhfaxVS6VeRIs6SxAZ70PMFn2uQXsMAPn3QMRDqhLreQS16dp/NA8CAz
	 WfXOzO6z4GBA4eMhj10mYfjk0Q6vMPHhyXKHCdjJMhnmAM1NmKBhq0e0NDuPEMSRubkFl
	 pqEscjfahdtxkRrM7lgXM2D8frnexNEHHwaA6qkC26WAWKS1Tp5Mq2j46kjdK/9AUO+gF
	 tpvKT7QVIaxYCGvT5XSjJ0J8pgiJmX4IDbCyD8quutPDvVKoJHnE13UmgowhPFbBSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=phoAijHHDYQUrDZ2diey7N8xMfh0cuXgiR0WzqEvCX0=;
	b=ozHoKq21xPe4aKatXP1y9GEh70s8t6xtQO/r4Y9hKfy3aVqHbdwCnbfks8jbTkzGpQYY
	 HeSwD0EXkhkRqjKpE8WwGs2fMxytTwOgKT+r+FtMD1r8yTtqI3PpaIdzM/5iJE6yleXz+
	 jlnS6UMkcFnOpLqOjp3Og7XMNJeQQz7HTlePLZhta46Ra1ZrkShLn5zI/G9QV9zDVvVzw
	 4AEATFn7G/xlGImgNLzj16lLa/gHI3iYvzByb2NIWQ+twn+h+fWg/+m9JLR1muMFVSJSv
	 G1IOn+YCxsjHtZnxfn1mTClBMPgfikOBgcngy2iAhuSFZe7jc83sibLyaY2z+aGPaWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=igHBwCvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2FD606A31D;
	Thu, 10 Dec 2026 15:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=igHBwCvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6911F0092B;
	Thu, 10 Dec 2026 15:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917960;
	bh=phoAijHHDYQUrDZ2diey7N8xMfh0cuXgiR0WzqEvCX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=igHBwCvxD8VORFg53KGkxImd/5QFikMjqd9tlW2yxBQP9p0sUAdn2uh2nq7Y6peyr
	 MgYa2mQB7n4e/DyMFGPlX8ibPZV88WPz98ozu/tsNU7VxDFfNOMh5jYKgdsIuziMr8
	 0C3dqCMtxKgJ5B/+cHf+UKHhigDJPxJYGCflU9+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrii Tereshchenko <opensource@andrii.net>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.1 415/443] xfrm/compat: pass on the translated length of a socket policy
Date: Thu, 10 Dec 2026 14:40:18 +0100
Message-ID: <20261210134031.102921528@linuxfoundation.org>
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
@@ -2066,7 +2066,7 @@ struct xfrm_translator {
 			struct netlink_ext_ack *extack);
 
 	/* Translate 32-bit user_policy from sockptr */
-	int (*xlate_user_policy_sockptr)(u8 **pdata32, int optlen);
+	int (*xlate_user_policy_sockptr)(u8 **pdata32, int *optlen);
 
 	struct module *owner;
 };
--- a/net/xfrm/xfrm_compat.c
+++ b/net/xfrm/xfrm_compat.c
@@ -626,16 +626,25 @@ static struct nlmsghdr *xfrm_user_rcv_ms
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
 
@@ -644,10 +653,11 @@ static int xfrm_user_policy_compat(u8 **
 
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
@@ -2545,7 +2545,7 @@ int xfrm_user_policy(struct sock *sk, in
 			return -EOPNOTSUPP;
 		}
 
-		err = xtr->xlate_user_policy_sockptr(&data, optlen);
+		err = xtr->xlate_user_policy_sockptr(&data, &optlen);
 		xfrm_put_translator(xtr);
 		if (err) {
 			kfree(data);


