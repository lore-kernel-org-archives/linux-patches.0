Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445214;
	b=kv5RwVw3lPoqaDvjnLe8+fvQxO/oty3ip1dIr/l2HwMjugNXg1uCQ92OM89Z9f1vub+7
	 7VMj6SEU1J09W8IXz7lPbMWAAZ5boYkJibIIkKj79cpVu/ZWouHhMqJr0H9kAu4YEUHDN
	 SgvV0POVHynDM35WQjIGcPF15qe6WPtLunfI7bbzvUSL7EUnZ0zGky8S2/4z87IKkDFF/
	 j0o0AXQHkU31Oop1eHwu0o21rToFtsSiDdih0KyZXa6E3AATesjWMfXY1X8eNjK2//gFP
	 TD/5CGgTjXFRpQvip5XgzMXNFym/Fa8LDXSI5g2hl6plsWfH1VOOiKJNKqSbIK2ylSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GSekDhXKXUIdBhh6RTWTcc9e3wF93uCWEhhv1pbnL6U=;
	b=JdSgCwf5jTK7v+d921jglBVNLTL2vwiRNC4bbIgBQ/GxfM5nmTcekQ7IBhhCEZilLL1+
	 e7e/u9OVAB7mwJ01oKNjCooeANlh5UP1cgAw3OG4IqJ5/sChrlmCJkNTdzGnTN1EKoCIR
	 fMRKcANHaldpNgpWzQqwaxECil9sveFzZBHeihHW53oWt52Q/XZLv7ibUMj80FpBVYHVR
	 kcqUST6ZbnJvclOdTJWzU3z1sCRQJtz1X30b3n9dzYsqTg0Qnfus8Qx5k0xMsJjLkbPAZ
	 CvtjbbNK+ib5CEkpQKi5QyE5oGUHD4UlgLy8e6pj016PhQZXzZRQ7jmJFbWPvlPjaQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wVxTSnR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5557606A31D;
	Wed, 16 Dec 2026 18:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wVxTSnR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FAC1F00936;
	Wed, 16 Dec 2026 18:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445213;
	bh=GSekDhXKXUIdBhh6RTWTcc9e3wF93uCWEhhv1pbnL6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wVxTSnR2c5yNoM2uJUBpBqtQpb92/AqsmY+NzWRrn2ag7hGdfLx3Kh9LM+SYcB/1d
	 WHro6XhzuMGcmqMfuW4a1BeMXNzDclSHuxPFmddVMfnhocuEhnqV0Oh3fZvljOimst
	 Ev4vO/0scomab4Hkw0I7327/5EuEwyqaiiCiYVV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 6.1 381/540] drm/amdgpu: Fix timestamp misordering
Date: Wed, 16 Dec 2026 15:50:38 +0100
Message-ID: <20261216145256.837939847@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -174,11 +174,11 @@ static ktime_t amdgpu_ctx_fence_time(str
 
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


