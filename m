Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439022;
	b=ued+yVHQLoCe6j8wRREoDF3HMzPLjRrxfjPW+8tqzBpdquN+ZCbJ4h1ojgwjO0xYaVPw
	 FwbSrFMsFHaM6h+F0GqxuFxHegYkRCe5gx4Me98EaYGFQ8f7v5QBYPAJ0t+l4F61ixu9o
	 kwnS7hSLJ4R0FetloNiQ0CPi0drzIampE75XVZhXJCxt6F/a5Hiz8LYF0/gj98VdADH7W
	 YQQCT+F1fKJWg3PRuIsJuH3ex4rcn+QM0oQQctDxTabZ5/g43fy9tQHBKc1n9antJiAIs
	 6OMK7B47TG4dQyEhhu5iCFMG55wcuudHhVew4OSihiknDWDWOhHoBuGqWnw3HMU7gXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=supoBq8d4QgxhjRH3tYALUPcK7NGgRIcQNvl6cYZg9Y=;
	b=TbX+BIH6yQl83zXwyvNYlu44OaEE8stbVm1lURIwMzUUgccBGqaaRwHghyo+jwdPEenw
	 KKC+DFoxUNiZhx7LToup8kg/Qdcc6RTMtVgjQT37Ig7K9lRpuuWtq+w0yIqRWnwGKPPQE
	 U1VEVCvoZbZLLB2tp3HmK1dHWGJwSfIENplYL3gKLwZ85o2CswR0n5/sKhEyDcjN9yilD
	 bCK5TBVdf/PVFPCiCIDckraFMsqRwEV+9m5I61de3YcKBi+M46d0VihspeBczvQy3+HJS
	 ZcgLqWskMEy9ex+bf0/UXvpugIUQERazZSO2EKYQw0VkoTqRbmYV+9paSttEK5TEqfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tSZxKest;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED2A606A321;
	Wed, 16 Dec 2026 16:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tSZxKest
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341AD1F00936;
	Wed, 16 Dec 2026 16:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439022;
	bh=supoBq8d4QgxhjRH3tYALUPcK7NGgRIcQNvl6cYZg9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tSZxKest+qL4wsOZJH7LKYmCeG8SDRohmHeEjV+YNkXBM42PGwytdjfMwVCEgoXMU
	 709UGR1dZNy37fUVUBlkoY+lj+o3j+tPNNelY3MMlRB79dvftpeKf9EElyqD5Dwmuo
	 O6Sml3QiL03nDH8DvERcxETU9UptqZwD/9qiEzC0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 6.18 549/986] drm/amdgpu: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:46:48 +0100
Message-ID: <20261216145342.104089047@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Philipp Stanner <phasta@kernel.org>

commit 676839977bdf84243392fe4b5439952e03e9bc32 upstream.

dma_fence timestamps could so far be written and read without any memory
ordering, a bug that presumably got overlooked because x86 is strongly
ordered.

The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
to be read as true before the union containing the timestamp actually
gets the timestamp set. Thus, amdgpu could interpret the list-head
pointer in the union as a timestamp value by accident.

Fix amdgpu's manual timestamp evaluation with test_bit_acquire().

Cc: stable@vger.kernel.org
Fixes: af0b54167009 ("drm/amdgpu: Convert to common fdinfo format v5")
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261201091712.716354-5-phasta@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -176,11 +176,11 @@ static ktime_t amdgpu_ctx_fence_time(str
 
 	/* When the fence is not even scheduled it can't have spend time */
 	s_fence = to_drm_sched_fence(fence);
-	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
 		return ns_to_ktime(0);
 
 	/* When it is still running account how much already spend */
-	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
 		return ktime_sub(ktime_get(), s_fence->scheduled.timestamp);
 
 	return ktime_sub(s_fence->finished.timestamp,


