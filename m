Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916697;
	b=YLpIYizNUCCtw9nG433gkFdC+WQomogmNQgMymoyJkYXakvX7mldeEF3UtsRO+6z8rRs
	 FoLG3m1zOvPSpvSryzAsENsUf3AqqNxmF5AItfO0QqXQpgfbVDKbPNAuE3rFpLVGnsDRF
	 Cwr/+oq4TscAqVPRoDk/2E6abpskdJZEzimhVr2ti7Jtq7bpnmE+3Ru3bU4XfYBZlYISz
	 vWFievUEZx6EGIpvxZG69CrSroixss8L9UaR/m3lf67SIskjQJPTvRwsfEp9mdSTkptOD
	 RF7ht6REuFqgt8ZoDhd7UpaNW03/UYVGsg3yoIbse3GjBw3NeL5p18DWFS6fcYtjAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WZ92M+qgA7fRxiANKl0VhwtXtpuQwVonadnXFOXXKBk=;
	b=vmwLVAFjFrZr+LCaSjfOZdXEylY3CnsQ/qawbT3lQ2wZNoeV7X0QYxcd4O7TtNqox1Vm
	 23xylPsafCjoe187eBblSzhp8Ik6R3gLPNOEdrdFUHWXIxmaFeWQ0IwSsHzdeSPfd8Mhb
	 N/ae1Jy9tN7GkjfRDXnGGbqm68p2fpNCwzsmJ3YwmNwkFo5z5osMrYO4rxCZYBL4EA+57
	 1ge9M21a8LjsgUO/OHghHNvXrkItttd14841Esh76bdpZqqKjy4uJPRQjrgGv4s7Tojbz
	 pTsAADVVDICb/z3wz9zYgFUzBgG3IN7rbxFLPDRO7LiNx4mp8DqGUCXP/8m5xInBmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fmf0yHL+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10FF606A31D;
	Thu, 10 Dec 2026 15:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fmf0yHL+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201921F00936;
	Thu, 10 Dec 2026 15:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916697;
	bh=WZ92M+qgA7fRxiANKl0VhwtXtpuQwVonadnXFOXXKBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fmf0yHL+bCD3jzFcfz9d4N3iM1aZ3GrcAk2kytrU6YZfpKRaV7Yd6ILGOzJK5Bn5K
	 xq9iMnq9KUi8JE9BhweJeXDe9v9wSF9jfijSDRDRtmbl/vgJ/v2Wd3oSPytGVlA+zC
	 8+82pQnK59eszZsku1Ha3WbV+wjVmnnF8aoDuEnM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.6 466/502] selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
Date: Thu, 10 Dec 2026 14:40:14 +0100
Message-ID: <20261210134035.468035026@linuxfoundation.org>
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
@@ -86,7 +86,8 @@ static int selinux_xfrm_alloc_user(struc
 		return -EINVAL;
 
 	str_len = uctx->ctx_len;
-	if (str_len >= PAGE_SIZE)
+	/* ctx->ctx_len below includes the NUL and has to fit its type. */
+	if (str_len >= PAGE_SIZE || str_len >= type_max(ctx->ctx_len))
 		return -ENOMEM;
 
 	ctx = kmalloc(struct_size(ctx, ctx_str, str_len + 1), gfp);


