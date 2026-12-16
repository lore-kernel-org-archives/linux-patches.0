Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443327;
	b=zOendQs8JLe9D9lMhs6BnAJLM2uWtbIv9HXAE5coj/xnShZPHj1Czbdah09fcQQBKuMQ
	 FMSEsx3FoROjngQEXBZ6AZskFyPGw7tqhnfQq654vKR+erjEI3fszfOLVWushbyBl4x/i
	 Ly1OKXNEKK1aNBBNIR0G6FMOFKlXfuv2L/tHBx6Pm5s6td1/EVuqOYlRen4s7a+0PqH07
	 Cpgt38RwWfnHAH6mWAAOIrHBLRbYW/L0SKB9wrupVXqd+DwW9QsAT0UsNbvmOqm+fEtZC
	 yoCcgEG2lYIIBhmDp+J7zIkU7Nj0XjrPeI/GUCQ57H9L3iSncsjbMBIGmE3tBTjJK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lvw/2lAoK73Vp8Z/NNAiwwKAMbG26YztQgyySmgVfUY=;
	b=Ka8qve2qQnN7jdLI0JR+AdBM36xrXL838FdDfiBh6Zz30IdRSuPpttHgzONHo0fpnP0Y
	 OKrFpgS1WTnqqKZTsruNpDGEWgZXhC+TkOcJ/+j3NBAYTf8KpVvqghysOUqtfunOW7HNx
	 pcPJrFymV4sTNL2OiyBDGmOWrzdS0A1BeQwsyl6TPqqoDOVrv6Gth+3AxxC5jncJ+xoCh
	 MVp7f5ucnZ2G31q3OaR1/DK+SLpWa6l5McOWMj7lnY5XCCzV1zxKHFHbdDI6RQ79xXoes
	 10WF2vb7H8h6dNQc1dY+FwlbftNF78AYBK5CV5nHgSpkY0aXSpPms9QNvZzUbroOOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pBXiwnVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23921606A31D;
	Wed, 16 Dec 2026 17:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pBXiwnVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E08E1F00936;
	Wed, 16 Dec 2026 17:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443327;
	bh=lvw/2lAoK73Vp8Z/NNAiwwKAMbG26YztQgyySmgVfUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pBXiwnVFA65sQRf48Zc5tljxJXqmjfhO4pDvijRPg1ABL/BAWV7ynmIEEPJTWrtBh
	 QPw2+Yktt7MlNLZF0dYrN8q4CPfZGuQP97ylqnnxU/g/2FZbJ+hjaOhp6gavdDKite
	 szt4z7s439OKihY8TmYmaTL4LOxOJwUWGmPk/0Rs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 6.6 346/631] dma-buf: dma-fence: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:48:42 +0100
Message-ID: <20261216145303.299274493@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Philipp Stanner <phasta@kernel.org>

commit 22b496b8716a7083d63357014918bd60b2af9121 upstream.

fence timestamps can be written and read without any memory ordering
since, presumably, forever. This can cause real bugs for parties whose
algorithms depend on valid timestamp values.

The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
to be read as true before the union containing the timestamp actually
gets the timestamp set. Thus, a reader could interpret the list-head in
the union as a timestamp value by accident.

So currently, both direct users of dma_fence_timestamp() and parties
that check the flag DMA_FENCE_FLAG_TIMESTAMP_BIT manually rely on UB,
which is especially likely to produce bugs on weakly ordered
architectures.

Fix the problem for now by adding appropriate memory barriers to ensure
ordering.

Cc: stable@vger.kernel.org
Fixes: 76250f2b743b ("dma-buf/fence: Avoid use of uninitialised timestamp")
Reviewed-by: Christian König <christian.koenig@amd.com>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261201091712.716354-3-phasta@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/dma-buf/dma-fence.c |    9 +++++++++
 include/linux/dma-fence.h   |    6 +++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

--- a/drivers/dma-buf/dma-fence.c
+++ b/drivers/dma-buf/dma-fence.c
@@ -380,6 +380,15 @@ int dma_fence_signal_timestamp_locked(st
 	list_replace(&fence->cb_list, &cb_list);
 
 	fence->timestamp = timestamp;
+	/*
+	 * TODO:
+	 * This is a (temporary?) fix to prevent misordering until we can
+	 * completely remove the TIMESTAMP bit.
+	 *
+	 * The counterpart of this barrier is the test_bit_acquire() in
+	 * dma_fence_timestamp().
+	 */
+	smp_mb__before_atomic();
 	set_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &fence->flags);
 	trace_dma_fence_signaled(fence);
 
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -596,7 +596,11 @@ static inline ktime_t dma_fence_timestam
 	if (WARN_ON(!test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)))
 		return ktime_get();
 
-	while (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &fence->flags))
+	/*
+	 * The test_bit_acquire() calls order against the
+	 * smp_mb__before_atomic() in dma_fence_signal_timestamp_locked().
+	 */
+	while (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &fence->flags))
 		cpu_relax();
 
 	return fence->timestamp;


