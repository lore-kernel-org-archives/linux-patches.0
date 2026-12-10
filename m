Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912534;
	b=hGgprbDSWLC8aiU74rn3uo5T2TgZEs2SHIyKv5CyiQNBqrp+cJnTXUifHiu0MW8NGip2
	 5tBgEBbai8pDU4pOWouhW1S2p9del8OaSRwy44x1M/g1sz959MJ/3PovQpJBF4aFuY20f
	 K0y6Kjjg3JlhvqpbMt3pa4z+A95KGDv6LcUrY/exA2w3Wz4dygQRhEPRq30VvhoyGFcjW
	 dV0ORAL4DdjauHPj77g0jj6Rz368lIrup+gouNotftQs4RCf9+2UIn9OhwSun6fGvuZ5u
	 qjlJUC6u5N7GvdDCRfuBQLjXjhCsDfPszYSKkK3lnnaUf2KMctXuPQKJtE3P7fcGvDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZcjkyRXbjQOLxqI6xqc5F8dtIEnmKTO6PF8fbeTqllc=;
	b=41WMBe1RIbwDRVXPDes6QMhRm9xNNrGjGLCxDAFnSZnVyVEdg1ce5+ZolIJs9T23bHXx
	 8LaQKO8Z7yW8K5EgNdF1A5SpShRkLwRO5uAVYvkPNfGK/7CIwCAF3gybCjYcwaacnRfQ+
	 pI4iaHNGA/wcT4CNrIAEojPq2baljbvdgpGXQn30rZFebAc7FiGp62LHUjSV/ZIv05OgH
	 oaRNz46YUjV8yAoFB0X8YYq8aFjfZ56UHmkC8k79lMTAbO4KBC7TCQPg5C/Mh2A+Gdagp
	 CNusKyN3i1VoJTlgN5+T2eVPd9eIgY/3U6YEGXzxFuQZe3DrV4sXxWuBkaFO1LKuWcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ak3GgVmX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3548606A32D;
	Thu, 10 Dec 2026 14:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ak3GgVmX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048B61F00A11;
	Thu, 10 Dec 2026 14:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912533;
	bh=ZcjkyRXbjQOLxqI6xqc5F8dtIEnmKTO6PF8fbeTqllc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ak3GgVmXYpBxV9PxInM+2IO/ErCfbBZSMOS8k+ocEz0yGsk5ARoKFvnxSMV43eLVV
	 DtQQAx1/T9KvMXjicghUs7ePJIG0JwqERYjz2WC0Y/gy0c4HlJuiGKbuGXfyISrO5a
	 ao0nU9TG+sM5VF3UmU0xoNWCmTLk6b+E7BrQAEHg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 340/588] net: do not delay zero-copy skbs in skb_attempt_defer_free()
Date: Thu, 10 Dec 2026 14:36:52 +0100
Message-ID: <20261210134040.730194700@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit 0943404b1f3b178e1e54386dadcbf4f2729c7762 ]

After the blamed commit, TCP tx zero copy notifications could be
arbitrarily delayed and cause regressions in applications waiting
for them.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Fixes: e20dfbad8aab ("net: fix napi_consume_skb() with alien skbs")
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20260216193653.627617-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 241dec6f9ab7 ("net: stop defer_count outliving the deferred-free list")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 84fcdeb4294ec..7983ce7454f7a 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7363,6 +7363,10 @@ void skb_attempt_defer_free(struct sk_buff *skb)
 	unsigned int defer_max;
 	bool kick;
 
+	/* zero copy notifications should not be delayed. */
+	if (skb_zcopy(skb))
+		goto nodefer;
+
 	my_cpu = raw_smp_processor_id();
 	if (cpu == my_cpu ||
 	    WARN_ON_ONCE(cpu >= nr_cpu_ids) ||
-- 
2.53.0



