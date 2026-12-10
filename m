Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916695;
	b=nbTbYpsw+sfkRTcW4j6cbavtKkJjzxn0v39Nr32Sx2Neq7ve+SADRz4AKIKM1GYnPUSz
	 xNz8yZIJs4R3SY060OPoV2RyBK4zVxfkmUG0vKdB9QhoMDkN+GgeaNki7AWGPlEUzcMPb
	 s3YjIRZtD3Xiw5UZgdBF9266CKm0Qz6q4Wj06wUxd7EcLG6cMwU9yr8R1+9VVX4MvJ8Ap
	 IsKJzHDDEeAkICtjLjd62o+v0UQfNwJk5nSSlhUmi6XgLJN1D5s7jgbmgwCWhTTNP9bBk
	 M7AkBAcoY7/b0JmmN0t9D/wJvB66BfIkc9Ki6/Teyyptd6mtuSJCS89OqGyiUVDhJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IKsryQ0gAn3hVMT0yBJw5kv0P/t/tbYWEnjajEji00c=;
	b=v/iAro6r2mVZDXlTl9dMDaZ3hx9ROIm48VNVkKjT5eblA17J6a1lo5GdxUUOoeJze45J
	 /B40UCq2aQRcnsinuFrHfuB82CgjLGbEWJs5AGgIbr713D5kFBv30ISJjmxfP4CSAenwp
	 rWYAZ6Tw0nps4DcShtO0kHseir36zQRU6vFs6NSxfXD/2oWiJrUlp9s+6mTleMQJnV060
	 ajwmblS8X0q2CgyBsKsfKn9wMA5vvC9HYllX8sjcepgv3wgo6fkzqC6c9DH2DWcWd8CVt
	 1QmAK0QMb+iNK9LITy5SfT8JY0Dy8w4c2gU9VlkrXlnbILqMzDp2muGopDUHQUpgIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LffqwUP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031E8606A325;
	Thu, 10 Dec 2026 15:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LffqwUP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502C31F00936;
	Thu, 10 Dec 2026 15:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916694;
	bh=IKsryQ0gAn3hVMT0yBJw5kv0P/t/tbYWEnjajEji00c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LffqwUP/KDfdJak/ZQCWJLOwGtmxhuF+IgzAqi0qxI+yL4XlNpPV65X9ns6ys8qrK
	 qUgNmk8YxXpnnchUiVhRMH2TlEgg6qxKNJ8Rlrm3a1KNh4/m5ihDSDbygmczleL1Mt
	 EJ8ZEGmPlwFueRm8P0qM+p/pahlG6FyyQWXfqNY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrii Tereshchenko <opensource@andrii.net>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.6 465/502] xfrm/compat: pass on the translated length of a socket policy
Date: Thu, 10 Dec 2026 14:40:13 +0100
Message-ID: <20261210134035.442663607@linuxfoundation.org>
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
@@ -2136,7 +2136,7 @@ struct xfrm_translator {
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
@@ -2735,7 +2735,7 @@ int xfrm_user_policy(struct sock *sk, in
 			return -EOPNOTSUPP;
 		}
 
-		err = xtr->xlate_user_policy_sockptr(&data, optlen);
+		err = xtr->xlate_user_policy_sockptr(&data, &optlen);
 		xfrm_put_translator(xtr);
 		if (err) {
 			kfree(data);


