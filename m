Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440025;
	b=zEWaeucIcHB3qsmPW6yf0Tljfh7qO7oAB35I8GA7JXawd2SNlOv6vjOZPVAaAfcTm8pV
	 ohbU4F4WnSTjQNwAbpk4qETr/qBjHu3Q/d2cmGot0wQhNcdcUWmD04k3Cm20Dth3dladB
	 E8B/FrVtD6O0nf4BWXanMY+rNf+akyCCdgnvPTbr/Y5JNsbKwlbuUlwpE4E2GveI5owvX
	 TcoYOAEwtSz+XZok5VvfT3dPtTmpHcLrMqnZhgYCjQ0d1/L5kwxZfN1lmjYedn4+1lYjh
	 Gaa+eCTyjK5iircxTTe2XZ3ZXBcpwzJROwa0QLY+FsI98oWMMbugNcMR5Gp78o7iSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6DloaxinKK5tJyBNZnRAtL9HdodFQUA4yJL6tkTY25I=;
	b=01cIOZj+tJ1elKWmXcJXVwJqhxTH6Vk7xfh9OaNwnEcDgwoQodDDXVppRlITyBc7VKNF
	 lpcGyFg4UWB5LN/3t2KZA7VFG1VjdMkZAVPDZle5YmeYPzQBt9fcHs7y5Fq1NMCIPw4kq
	 Zfnv2Iz8tUNlfFPWhYTfmjgIW2GMFCgG3IiLvLcymln0LRs5yiMmN8pyQLHGpmQHMA16J
	 XjK9n3GKqyQ22ATOiWIlcCNQXULsV0MQI35Ge7joKp1vGOmQAYJJYAa3xuYn6S1PJ8HPs
	 uNfN1UoQQLfZmPsWWyOSvmtyh+eYP4+7gMuy1a+URgwufvQVy3by1bMDbUm3RehMnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iL1JuIEE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52B4606A320;
	Wed, 16 Dec 2026 16:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iL1JuIEE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6B91F01568;
	Wed, 16 Dec 2026 16:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440025;
	bh=6DloaxinKK5tJyBNZnRAtL9HdodFQUA4yJL6tkTY25I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iL1JuIEEAkDJJngTikyUWWFWflzYa1rqOEIfpdGdh35p7/360t8ABqt6hol9uHeuH
	 zBimGmUD2zLq+VyR4eBOtc9ydAyFaOMwsB2mqeSIobuiZ0+ndBlXkPFp1IUDDW/6Wo
	 c0NbQPbpWrZhEiSLdLmauunfvt3OJK4xG0VL9wyw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 906/986] dma-buf/dma-fence: Prevent misordering for error checks
Date: Wed, 16 Dec 2026 15:52:45 +0100
Message-ID: <20261216145350.686480974@linuxfoundation.org>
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

[ Upstream commit 878c885830ef004a32e8974c4d1ae14e2ea30c5a ]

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
[ sashal: replaced ten test_bit() calls directly with test_bit_acquire() because dma_fence_test_signaled_flag() is absent ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/dma-buf/dma-fence.c |   16 ++++++++--------
 include/linux/dma-fence.h   |    8 ++++++--
 2 files changed, 14 insertions(+), 10 deletions(-)

--- a/drivers/dma-buf/dma-fence.c
+++ b/drivers/dma-buf/dma-fence.c
@@ -554,7 +554,7 @@ void dma_fence_release(struct kref *kref
 	trace_dma_fence_destroy(fence);
 
 	if (!list_empty(&fence->cb_list) &&
-	    !test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
+	    !test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
 		const char __rcu *timeline;
 		const char __rcu *driver;
 		unsigned long flags;
@@ -611,7 +611,7 @@ static bool __dma_fence_enable_signaling
 	was_set = test_and_set_bit(DMA_FENCE_FLAG_ENABLE_SIGNAL_BIT,
 				   &fence->flags);
 
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return false;
 
 	if (!was_set && fence->ops->enable_signaling) {
@@ -675,7 +675,7 @@ int dma_fence_add_callback(struct dma_fe
 	if (WARN_ON(!fence || !func))
 		return -EINVAL;
 
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
 		INIT_LIST_HEAD(&cb->node);
 		return -ENOENT;
 	}
@@ -792,7 +792,7 @@ dma_fence_default_wait(struct dma_fence
 
 	spin_lock_irqsave(fence->lock, flags);
 
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		goto out;
 
 	if (intr && signal_pending(current)) {
@@ -809,7 +809,7 @@ dma_fence_default_wait(struct dma_fence
 	cb.task = current;
 	list_add(&cb.base.node, &fence->cb_list);
 
-	while (!test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags) && ret > 0) {
+	while (!test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags) && ret > 0) {
 		if (intr)
 			__set_current_state(TASK_INTERRUPTIBLE);
 		else
@@ -841,7 +841,7 @@ dma_fence_test_signaled_any(struct dma_f
 
 	for (i = 0; i < count; ++i) {
 		struct dma_fence *fence = fences[i];
-		if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
+		if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags)) {
 			if (idx)
 				*idx = i;
 			return true;
@@ -1117,7 +1117,7 @@ const char __rcu *dma_fence_driver_name(
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
 			 "RCU protection is required for safe access to returned string");
 
-	if (!test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return fence->ops->get_driver_name(fence);
 	else
 		return "detached-driver";
@@ -1149,7 +1149,7 @@ const char __rcu *dma_fence_timeline_nam
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
 			 "RCU protection is required for safe access to returned string");
 
-	if (!test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return fence->ops->get_timeline_name(fence);
 	else
 		return "signaled-timeline";
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -48,6 +48,10 @@ struct seq_file;
  * atomic ops (bit_*), so taking the spinlock will not be needed most
  * of the time.
  *
+ * Use test_bit_acquire() to check DMA_FENCE_FLAG_SIGNALED_BIT before
+ * reading @error. This pairs with test_and_set_bit() in
+ * dma_fence_signal_timestamp_locked().
+ *
  * DMA_FENCE_FLAG_SIGNALED_BIT - fence is already signaled
  * DMA_FENCE_FLAG_TIMESTAMP_BIT - timestamp recorded for fence signaling
  * DMA_FENCE_FLAG_ENABLE_SIGNAL_BIT - enable_signaling might have been called
@@ -418,7 +422,7 @@ const char __rcu *dma_fence_timeline_nam
 static inline bool
 dma_fence_is_signaled_locked(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {
@@ -448,7 +452,7 @@ dma_fence_is_signaled_locked(struct dma_
 static inline bool
 dma_fence_is_signaled(struct dma_fence *fence)
 {
-	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
+	if (test_bit_acquire(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags))
 		return true;
 
 	if (fence->ops->signaled && fence->ops->signaled(fence)) {


