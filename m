Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911371;
	b=FWjFr7ryx6SFoRKJqEcjz5gHc/wxzOZgrFf4UwAjvuFMkqj58YTm87l8vuSY5OGs7QsT
	 hgSv2ed2t9MbAW46z1c8oAak1kdXplZyTHQgJULPI3LuQvpHA5qtFzJKQFOikT762bKH6
	 wemiEF37HrZYDnBGUyhI36JoO3Tp0NH1LVOKNHZf6qK4g07PYBfAT/+I9aV5ajSLs1oje
	 tbXsfBAJzoa2UCh2/JGGMgTmM5iRaJwRc7bSprRr93/xHVJwSEf9pLrcrXt9gI7trjUBS
	 bzzKGLkiKNem1w/NAWnjpIfzGeoIkfC+HssKNvtev1dUWXNYNYvK66MqAznscu/VK0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kr5vLTuNKdncm/dhItw6fNSKXFVcjEXna9YRb66geUY=;
	b=m6mEf0niLnnGUET/ZNs2sB5gcIVXFpmMgOtjkfvaGL07TDm20tlx5k1gN+27Hvn7gtDB
	 zo07Q1jTX+o6jbYOFF2DymKeGSPSlR2jguYcldUhx5kIeVfJMo67T1cztN6YXDeTRz65T
	 TBdPwFTmPhtiOkxXfl4ADsiXuIoXR+tHPHauDOPI3cy36W++J7TTqoYr7JFVUG1Dx/SiY
	 E0xeJYo/Zblvg0XbKso+RY9k0u1ycaJ2mntshxLvVBHLNE73SV8pBrQhOZDQQ4AoGxfdD
	 SXklRRG0TO4yD7aHI0tm8SUu4MnCXHj4vaSO4bvtQ0GIUgApmpP5CTCeWDPH7vwdTNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d6YxHUIn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B8C606A31D;
	Thu, 10 Dec 2026 14:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d6YxHUIn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425A01F0092B;
	Thu, 10 Dec 2026 14:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911370;
	bh=kr5vLTuNKdncm/dhItw6fNSKXFVcjEXna9YRb66geUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d6YxHUInLXWO5yxi7w+tUeCB9kFGx3f310mtD2wb/uzEEMzrIyy5I0BusVs+E43Wj
	 WXVe23VyWPl111jqCObAgAGanqMSxgaT5oCP1j59GdastLK0qQDrzPWmdlKHyJWR0E
	 9p/GqfQgBVElFC5N75iYD/CpEAcVyB2obIShK5yE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 441/509] selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
Date: Thu, 10 Dec 2026 14:39:48 +0100
Message-ID: <20261210134035.034853331@linuxfoundation.org>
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

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

commit ccdf17db1bca87a0a8cce47d51a3cb21290b8536 upstream.

Commit 86c8db86af43 ("selinux: fix selinux_xfrm_alloc_user() to set
correct ctx_len") made ctx_len count the terminating NUL. ctx_len is a
__u16 and selinux_xfrm_alloc_user() only rejects str_len >= PAGE_SIZE.
With 64K pages, str_len = 65535 passes, and ctx_len = str_len + 1 wraps
to 0 (kmalloc_flex() stores the same truncated value first).

ctx_str[] is __counted_by(ctx_len), so the following memcpy() of
str_len bytes is checked against a buffer of size 0. With
CONFIG_FORTIFY_SOURCE this ends in __fortify_panic():

  memcpy: detected buffer overflow: 65535 byte write of buffer size 0
  kernel BUG at lib/string_helpers.c:1044!
  ...
   selinux_xfrm_state_alloc+0x18/0x24
   security_xfrm_state_alloc+0x3c/0x6c

The memory written stays inside the allocation (65536 bytes for the
string); without FORTIFY_SOURCE the context is stored with ctx_len 0.

A user context of 65535 bytes can reach this hook through PF_KEY
(af_key.c only limits sadb_x_ctx_len to PAGE_SIZE); the xfrm netlink
path cannot, because there uctx->len (a __u16) includes the header.

Reject a str_len that does not leave room for the NUL in ctx_len.

Found while surveying callers of kmalloc_flex() whose __counted_by()
counter is narrower than the count, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix. Tested on
v7.4-rc2, arm64 with ARM64_64K_PAGES, FORTIFY_SOURCE and SELinux, under
QEMU (GCC 15.2.0), with a KUnit case that passes a 65535-byte context to
security_xfrm_state_alloc(): the unpatched kernel hits the BUG above,
the patched one returns -ENOMEM. The PF_KEY path itself was not
exercised.

Cc: stable@vger.kernel.org
Fixes: 86c8db86af43 ("selinux: fix selinux_xfrm_alloc_user() to set correct ctx_len")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/xfrm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/security/selinux/xfrm.c
+++ b/security/selinux/xfrm.c
@@ -85,7 +85,8 @@ static int selinux_xfrm_alloc_user(struc
 		return -EINVAL;
 
 	str_len = uctx->ctx_len;
-	if (str_len >= PAGE_SIZE)
+	/* ctx->ctx_len below includes the NUL and has to fit its type. */
+	if (str_len >= PAGE_SIZE || str_len >= type_max(ctx->ctx_len))
 		return -ENOMEM;
 
 	ctx = kmalloc_flex(*ctx, ctx_str, str_len + 1, gfp);


