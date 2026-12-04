Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387278;
	b=bIGHwA14fNGdWhjmoJEzPgYJ+1FUgd9aa9LJCZ1YUkCMahVNyN60mFBHAsFadwsPDFhZ
	 n88wvknqj6xa1wgyc42AqhJUkgQgs2B+vpvXF7kleO360fGjIQGK4P7L7sTA0K0SRV6Is
	 6b0tbxaHDReNnE+D/TWKyHinPR0aC0FpgQ7kqI75blOqMrqlwajqfR5MbcP1vnvB5FnIQ
	 poEDK/Ssjf6blv/Z0gtax3QmQsKkNgSLKFiHLjKKOHs0w//mGGEP5+dCNE7Tf67TP+rwI
	 5lMKRRBwmlXePul+0JXoD9fQXDEBmeLKduQ960dvXro9Zx3oq/ci6Bokk7jXdL8AKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVfN+l5ZERPe5NyHF2w78ucm9hLizXoDyAPAgrWl2RE=;
	b=d1jxSQnhsAt2DWzQ6Yi4NXZp18y/T0f2A2quEUyv7zaHfGoYu1SYwlQs2d9dKX0LI0NV
	 HPDvKJkb31J73LCjZ2cV15iATuQSacjKMmsNPAn/jnWQOoxGQQD4yFsQ9kLEbPCAhEUIT
	 YB1apSPEN1dUQ0YIWvdOGKJcMb8T9RvFAPRYyd/00r4tVMOTlDC+bT4SrDzryTf8dC83V
	 H7KKsB2Ky2Nnj9RRcznDZgpKhclRcUzUaLUEoFvjgY7xMzAobZ17SIl+vHUk7/t5Uc9xm
	 3VLYjD01oM7/9lNSrlbnF6N7tiIKtY0i/MJzjk+RaYsiH60PCJPKNAcvCVTGqDwsKuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D3YMKd2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B0A606A322;
	Fri,  4 Dec 2026 12:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D3YMKd2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6463F1F000C2;
	Fri,  4 Dec 2026 12:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387277;
	bh=yVfN+l5ZERPe5NyHF2w78ucm9hLizXoDyAPAgrWl2RE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D3YMKd2xX92pXa4wB33RVki/av8SjgI1Sezh4gYba3+xi9az0EbKjBTq1IdYVdFXt
	 BNmheMjsQlAHWXeObhz8TNsTp05xl55F2FjtNrcMIQuJIRCIjVsyGMOUkgCfwxg8IG
	 uXo8QVg3r1O3AGFSUJPMimuhN1WOItyz5OeVSlCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0177/1059] net: protect negative destination advice with RCU
Date: Fri,  4 Dec 2026 18:55:08 +0900
Message-ID: <20261204100648.845624586@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 4b77d2792c3e482afa108c08f224ea6fa396d80b ]

SO_CNX_ADVICE calls __dst_negative_advice() while holding the socket
lock. Connected UDP sends can still invalidate or replace sk_dst_cache
without that lock. A concurrent sk_dst_check() can drop the final
destination reference and allow an RCU callback to destroy it while
__dst_negative_advice() retains only a borrowed pointer. This can cause
a use-after-free while accessing dst->ops or running the negative_advice
callback.

The writer-side ordering fixed by commit 92f1655aa2b2 ("net: fix
__dst_negative_advice() race") does not protect this reader from an
independent cache replacement.

Hold an RCU read-side critical section across the lookup and callback.
This follows the datagram release callbacks and covers IPv4, IPv6, and
XFRM advice without changing cache-reset or reference-ownership rules.

Fixes: a87cb3e48ee8 ("net: Facility to report route quality of connected sockets")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261104131744.1056562-1-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/sock.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index 13c112bd2d316..c86974137a187 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -2280,10 +2280,13 @@ sk_dst_get(struct sock *sk)
 
 static inline void __dst_negative_advice(struct sock *sk)
 {
-	struct dst_entry *dst = __sk_dst_get(sk);
+	struct dst_entry *dst;
 
+	rcu_read_lock();
+	dst = __sk_dst_get(sk);
 	if (dst && dst->ops->negative_advice)
 		dst->ops->negative_advice(sk, dst);
+	rcu_read_unlock();
 }
 
 static inline void dst_negative_advice(struct sock *sk)
-- 
2.53.0



