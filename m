Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435215;
	b=n56qi7L//GjiWxNm5HAYvAhpl+IvY4uuxwaHdcqYtRvUiijRvNmtTpdhDIEl5vHTKKV9
	 fkruaawIAPCVQqCWaqHtvUqLXwWyjetohuSqVfLqI2rU4sXXK+RntJJLy59+bLoNJ8kBZ
	 lsz2B2aM2CDCIhEphW7jqGa0EvwhtrEMRTUIixTgN3h0KMNMPegxuDDiUVex4/3lEQoIk
	 MEmC6UAt8YpS57sPHRmwn3UWS9KR7yf97n5P+UfIw0KlpnCvBxQ2LhnDNXlxpILTKjyUo
	 j9m8RKnctvOwhnArTjISdr0gBXWV5qv4kFPUYFLc2ta61YAonRWbQJjZw8T99wh3bNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L9AqP2rSOWaBQRdDB2BM3KzeOb4PSwzwWny8h1jfVrw=;
	b=tPOOdmHuE5XxRcuACasyPklcdJEgglf5Gv8H6sGHr3+o+w5tNbe0A5aiEOLUA5po4+mh
	 I8NIV0jG2UMzZyfX+oF0alsr3dbSWtc0hueuXXqzIIQbXqQ0IjFuaKt+WmMQgZQndsvVA
	 yexAJH04Q5ZytnPZNUNkkT24JIZKLriw+o7p0qv/zVsAoto+De7P02sI+hJbiZZG3HEvK
	 t269aG6DpXCKacmers6PXf+bpjqThTkD747H1tKkTOeeP/vG8adD8lcngmTOrfsvJqVdg
	 J1or8XQHSyv6YrJJXHb8qkoSyo57Tf3xOcQFTm5baHOHnyfoG9nxAF4ow6PEu4oETzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LH/ud44X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE94606A31D;
	Wed, 16 Dec 2026 15:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LH/ud44X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746201F00936;
	Wed, 16 Dec 2026 15:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435215;
	bh=L9AqP2rSOWaBQRdDB2BM3KzeOb4PSwzwWny8h1jfVrw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LH/ud44Xt8otxnUOtpI8TW/JrCt6MJZaVPgIr/uCRfYyPu4A0bjfy4QzkUNGNL1Ie
	 Mcq16oqqcZ+Eelk8GtXfg/K+cRfHSXbJwWAOodFSoVGGkiGHREiXNMtnfn68PgMnyw
	 CqWJIt+MV6OmbhKc3TEoAVo2ZMLRGF7UXwTCgqMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 7.3 0572/1124] dma-buf: dma-fence: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:45:13 +0100
Message-ID: <20261216145356.877015084@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -378,6 +378,15 @@ void dma_fence_signal_timestamp_locked(s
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
 
 	list_for_each_entry_safe(cur, tmp, &cb_list, node) {
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -718,7 +718,11 @@ static inline ktime_t dma_fence_timestam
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


