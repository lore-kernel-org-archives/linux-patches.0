Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915216;
	b=EnrBkYOfFKTk5BMKHPfubpofCy3Dc6KP+EVVwutsEeIULXSIBIrFe5gm+xl7YryQh7Y1
	 hBqLjvSkljm+sH1z+bZKGfjZ6CRCaW/oExEfLAytlnEOH5fTTBTBv9jnjFMy6oiBABbX0
	 VajNAmywRuAQXVj4db82WWQwXc6KRn9Q0OZZIUhPbESAJ2EY5wTl5mg5r0h/8t3Axugm9
	 4co13O7HwnIy2PRgM4+I2GjuQIk/pBqUdsPK37UK27L4WghdkFjde8hJc2HIMuLFwZczk
	 LWsQnRQizgfIWi7zHboQyTMl1gWky4SP86LEi9WEP4OPZMDdrmglHb9mNZXnWgEUGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AVFK0RlNb5aZ+7ngujDSiiqMvfepAIQaxsmVnzQ7gxE=;
	b=46uN/tyQHNzZo13wNKR9DrteCdP6GOV7UD5jZVw0fmC/jKs2j+etSALklDPrzvQog04S
	 n96AuafUp+/mZ+/ApPUR/LKMjUc8YqlEYV3UGcPP3hKgLzlsYVH+2SkbeqjtPVGOECrjH
	 XF8wXTUVyBaV9Zbe86EDCJJbKUtLZNKr7dWNKkzTSVaTupPHSvnJZv++ZmZDq5djnhKcz
	 vQbUQP9AkKk5h7bXEACbdEIyB/5Nv+9/1GAzUWUohHNtwOumMEQqyt8n54TgK8jbhbh4+
	 pSK/nR8ElbBVO9Xowx7xhNR/7Z8pZk43vMqkh5HiEzMhTL3CFhLyb06mfTMr+M8rdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vx0PyM67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F02606A31A;
	Thu, 10 Dec 2026 15:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vx0PyM67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7821F0092B;
	Thu, 10 Dec 2026 15:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915216;
	bh=AVFK0RlNb5aZ+7ngujDSiiqMvfepAIQaxsmVnzQ7gxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vx0PyM67PIXuC113DxcE9pUUygfNfo61mDl8GHNVc8r33zuXCE3inwkQ9iv4j5SAq
	 oGKXfV2y4EfVfrpqXt1Xr+pSR+PYBTZaz9xztKMQZVTE9zKavuVYp//V3iNJlFLEIa
	 RasmMPIgFjSlVFrswKdaZp2SSJG1NN0aeV8CBYUU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 543/592] selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
Date: Thu, 10 Dec 2026 14:40:14 +0100
Message-ID: <20261210134045.957638405@linuxfoundation.org>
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
 
 	ctx = kmalloc(struct_size(ctx, ctx_str, str_len + 1), gfp);


