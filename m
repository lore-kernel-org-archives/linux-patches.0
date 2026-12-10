Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910949;
	b=CytwMsyt0HXlHdYrB1t4SVhWSuqzGJhuEoX2BZIM7nQnbpW5QNBD/VI7QkTIsuuYzU0A
	 06jD0CsNyrggB+rPQZuHNK91U0BmCzoy4Qwk65sbCud40F2+TM49TOcWtYNPtSSl5EnBP
	 fG5GeMEGW908IgFR36J8bJfRn1luOoSBbJ9iRhAbO7sWlPFqAM1MybBTSQl6JgX7TcpB8
	 TpwrWSdvzZiprCGTOZmTq02FKZ2ZI58+IjhaMKp9qTdSTVhkxhiGB6EHcPnXGLZ7EzwXh
	 yqJXxUGuv2WyYbDbuYVY7gdtmdmsuBXwvChjxMsMYc2rfpJGUytiRVBRwVT8ljEAwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCD94M4ccNMAeklsB0m2ubcMhm/SGt/CMUGr07blXK4=;
	b=kSJqDxiop5EVOrpldV42QA5FYjlQgPseLdFKvfvQFMsh7Y3HZpFqBa0MmNCeYjxUDEVC
	 Fdu0vOUdiS75i86gNTOGM3HbjXj1ixTsppCTE0B948gwUvjBybes0FHQS2iZDzHhNO2r8
	 hoIoEMjWSR9iziKrfBN9LJJyWmIP7v3t2+OFC4+HmyFYb8NS8JKBgKCv6AAmJRQVk0KQS
	 U1Os542noMnMMZpRDFpAAyElztK7JX/ul67MZxusLBkcJVJayXcBWuIqQBukg2eKqtj9z
	 Opfw0z1SvY9QigKL081e/U8Frk+iJBDrhhw5ZNOCJ3wjIbULy64jY3GPM6rKtsAdqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s7I6BeAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A54E606A31A;
	Thu, 10 Dec 2026 13:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s7I6BeAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57581F0092B;
	Thu, 10 Dec 2026 13:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910949;
	bh=qCD94M4ccNMAeklsB0m2ubcMhm/SGt/CMUGr07blXK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s7I6BeAt2+b64r7js+9MtRYhJEk4nnBv1SZ1ERHt6HZDK+jYSaNOdvZ+DhzB0DzmJ
	 r9KG5V3a0GIJfg0SHiNLZgvPym3Bg5gNK9JJeo2e2M2oC72+KLnSGKf+9tNz2qnO8E
	 LEwNtup7VLuytsQtgjm79zsMv+ij+VJzU1aMriBY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 295/509] mm: kvmalloc: Bail if called with soft or hard IRQs disabled
Date: Thu, 10 Dec 2026 14:37:22 +0100
Message-ID: <20261210134031.173092162@linuxfoundation.org>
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

From: Herbert Xu <herbert@gondor.apana.org.au>

[ Upstream commit 693c2e04e3f1d4c59af236e1211b7b8cb165a790 ]

The function kvmalloc may call vmalloc under the hood even when
used with GFP_ATOMIC.  However, vmalloc uses naked spin locks so
it must not be called if the caller already holds spin locks that
can be used in hard or soft IRQ context.

Use the heuristic irqs_disabled() || in_softirq() to detect such
callers and prevent them from using vmalloc.

Reported-by: Liam R. Howlett (Google) <liam@infradead.org>
Fixes: c6307674ed82 ("mm: kvmalloc: add non-blocking support for vmalloc")
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/slub.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/slub.c b/mm/slub.c
index b24d66d2a32b6..fe14332dacde3 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7106,6 +7106,14 @@ void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long
 	if (ret || size <= PAGE_SIZE)
 		return ret;
 
+	/*
+	 * vmalloc uses naked spin locks, so it must not be used if
+	 * the caller already holds a spin lock that can be used in
+	 * a soft or hard IRQ.  Use heuristics to detect this.
+	 */
+	if (irqs_disabled() || in_interrupt())
+		return NULL;
+
 	/* Don't even allow crazy sizes */
 	if (unlikely(size > INT_MAX)) {
 		WARN_ON_ONCE(!(flags & __GFP_NOWARN));
-- 
2.53.0



