Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435082;
	b=Eo78bwPakbzsv7vkPcSAvsomTTEA6P6zFnzVYzD31LIfb+DI/g+kharjGbw6oRb0WdV9
	 ImKmJNzniRx19YePAGITfkKPuG5/qKSVC13/ksj6Z732mnNu1UFFDiSndGXmSDbUzkYiW
	 H+1gwEHsOukyZ9oIEdUXhOwL/mtKuEpUgOfrmWaSYwiCPX3wPpJ/i6+qHRM3lAOC1JSBH
	 06VQeUbJ2+SvBcSwA32YxhoZPd801wfwYiAwZzdsosnHUhBeuTdhzX9DaypxRddqW3qGa
	 LY6giw7YlHWQrXQL1QCMhhDpSpJqak3H/ExIy9dtkP2p1K9bXrnbrrmYSVYMvXBQcBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4SG/7h464Sf6tUtFIJWbzq0T1PSRu+kdfSUeb0W5Qr0=;
	b=RTf1Jomb30erD/1VYARssafikg6dkfKztQWM8NUOmhL8Rt6SQi6SlRRcAtt40tlKlX2u
	 6qelKeV+Cq4liGOKL7vCzjCetUnIkhdOBCEsXPqeYyPZsjjlNkuewMuH/LnG1xaHPAJL2
	 si/CkRcuE4IVpcw+/XyivdyEuWcKMCmbKH2floGHEqhkjs0LCx22RStluNVPz0Ejb+9Vp
	 2ye1gc5r0oD8d4jZ84nDbatPsakg6/V2iGUctsBrd4hmn4PZcEoA2pqAPtYpHI4Y4QOIC
	 i0iWBcjra+O0LVlxn1KZEoUtcbfFPpFibQnHTynHb/Oq1dndhk9t0xRuCFC901JvMyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMK2AIfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C104606A327;
	Wed, 16 Dec 2026 15:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMK2AIfy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0E21F00936;
	Wed, 16 Dec 2026 15:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435081;
	bh=4SG/7h464Sf6tUtFIJWbzq0T1PSRu+kdfSUeb0W5Qr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tMK2AIfy2v8rOZHUOURvH2nmcT5D70RhaXBFCG5E7BFBWjt+InpJb9dOhsEtxq8yF
	 Qr5yjSmEGXrM18W8Ae6WevHXrg6KAURdesOMv2H66BMhR/Kdes6g9JgW2h1kzPlIZc
	 jqVh5tOnBW8EPMyekMJkvb21tQx3ayRxq41i56bw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 7.3 0571/1124] dma-buf/dma-fence: Prevent misordering for error checks
Date: Wed, 16 Dec 2026 15:45:12 +0100
Message-ID: <20261216145356.851871973@linuxfoundation.org>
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

commit 878c885830ef004a32e8974c4d1ae14e2ea30c5a upstream.

Many users of dma_fence do things like:

// Thread A
dma_fence_set_error(f, -EINVAL);
dma_fence_signal(f); // <- test_and_set_bit() orders against the above.

// Thread B
if (dma_fence_is_signaled(f)) // <- Does test_bit(), no ordering.
	pr_info("err: %i\n", f->error); // <- Can be loaded first.

There is no memory ordering between reading of the signaled-bit and
reading of the error code. This can result in outdated, wrong error
codes being evaluated by the user. That's a significant bug when we
consider that fences' purpose is to propagate the state of jobs running
on hardware.

dma_fence_get_status() does take the fence lock, presumably to ensure
ordering, but it is broken, too, because the read misordering can simply
happen within the critical section.

It's not entirely clear since when this bug exists, but at least since
dma_fence_get_status() was added, which is why its birth commit is
marked as the Fixes commit here.

Ensure ordering for everyone evaluating the error code centrally by
using test_bit_acquire() in dma_fence_test_signaled_flag().

Cc: stable@vger.kernel.org
Fixes: d6c99f4bf093 ("dma-fence: Wrap querying the fence->status")
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261120111615.2940647-2-phasta@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/dma-fence.h |   15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -487,16 +487,23 @@ const char __rcu *dma_fence_timeline_nam
  * with the fence in any way. The user must, therefore, ensure through other
  * means that fences get signaled eventually.
  *
- * This function uses test_bit(), which is thread-safe. Naturally, this function
- * should be used opportunistically; a fence could get signaled at any moment
- * after the check is done.
+ * Naturally, this function should be used opportunistically; a fence could get
+ * signaled at any moment after the check is done.
+ *
+ * This function provides acquire ordering. This means that all stores
+ * preceding the signaling of a fence are visible in correct order to users of
+ * this function.
  *
  * Return: true if signaled, false otherwise.
  */
 static inline bool
 dma_fence_test_signaled_flag(struct dma_fence *fence)
 {
-	return test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags);
+	/*
+	 * The release counterpart is the test_and_set_bit() in
+	 * dma_fence_signal_timestamp_locked().
+	 */
+	return test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags);
 }
 
 /**


