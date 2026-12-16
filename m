Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438832;
	b=uL8fGtw1yFdgRA8XiwQvS9F026/lCh6uMJz61rGbt7HPFjrbudoGOsUksiifJOyqWF6q
	 WzWHVYPoezQ2dLMZWBMinBjt4Hj5JkFPnF0sPBlTabzi4jmBagh7faJL7NVgTmegF7pSh
	 KdHK2hOCJ0ppovE0kpJ850iXmAJZir9pqAWAxO2U934wxI/cd2uX6AxPHryOHVYSMUQ1O
	 CChugsnz6OMMcafk7RJpB6ICCy3PWIAolM7i04X/6WSDfqaR+/0KbvAX+RKOzn+kFl3rI
	 pSJq3DcG3Vwig4SI0KLKnHwI2uo48jRhjm+p07IRdiU2POdOqhqip3M7h0gt4xepnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w7pkBqzLEqMWBsNrTCehrMtG9ao7AX/XSGSKYwVP1rg=;
	b=MV874q5OLCdgpdfz2LvxOp5bXNjjD3d38IiNV9VPWIr2fhlrjQcyX7JRKxht7YqDE/8G
	 mx611eWBGK9ZuYVlKcNUjmVj9wB0zj27+mWjCgxcJvwEgw70l3m1V3OPOnwWZeRO/SHNC
	 0mZyzl2z9u5q+r18PVpdtFiR65p7ZLAv/HwgKw/sgd3nq0waOLLrAKvnTLrN8n360zKp7
	 /i3NNo6Jza3W4cKKJo9a/DtaiqsyQc11GEq+hXsHNKqZlCRj0UV7Lc/6fSodXYCNOH3G8
	 sIEld9Vu1OebQN50adTqaSQ4M4m6blbyrMcGTAh6U+t6ezOSlyeLETvdrxqZFE/D1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGKEkf8Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBC8606A31D;
	Wed, 16 Dec 2026 16:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGKEkf8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AEA21F01568;
	Wed, 16 Dec 2026 16:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438831;
	bh=w7pkBqzLEqMWBsNrTCehrMtG9ao7AX/XSGSKYwVP1rg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OGKEkf8QU0SY1dh2XmbI/OArpZ3zx+5SA8dhJr8MFKg6d9auSE3hGtKiKqBMsdKka
	 WxjzfFKfwiclvEgoiKKVPHjAYquY4GNORqS4YwM+07aiLTnkhREiRRXdiZo+zwZHHh
	 H85SOkFAy84yXnOKi1Lqxydou1KEl6obXMsOY2bc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 6.18 484/986] dma-buf: dma-fence: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:45:43 +0100
Message-ID: <20261216145340.639650648@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -601,7 +601,11 @@ static inline ktime_t dma_fence_timestam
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


