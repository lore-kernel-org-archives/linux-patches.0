Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917013;
	b=VkMXOSQJX4lesi7N8PUn8DTUZBGNYzIlsekt0SeyR1kAEEiRW9gvJtjXmkSoxTjnWsDU
	 xYpciTM4tpHMwnpd1lGclqW5It2nH+uqXr40bARrchN4wRRBGkWGRMvNaahnOnigpkS3o
	 rTuYfgLXlNCeyDnEpomkku9tKtici8asQmAq8+pLwHj6KJUU7lt23yADA8zFjEZ3Z8IS8
	 oyi5gDsSQRsn5mMK2HtfrgtYpVTdR7WZolz5NikMYDN+hz4sjyyzhSVHgmU9PT0+0Iodf
	 +5QzAExR7sd4bGaqLCDyEFM2UHO0fKGnUtcC8JkSg/ty5ji9uuibgCQC324SQ05hoJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n4Xwtc1XOUtQN1tNB5COLxxjMmeIRL0KAld/AL16x6Y=;
	b=qEo3AHv1PAHgwIqUfvPdyYuhs8mEnDAh2++23lThsz+x/kcb/u3mCbBCeVOKYVVCcFHs
	 +Jdi/xZfLVbbnwZaDG0t1E1BzxzsQcwjU099jlDYeZwEZxVhbBZ5RTO/wzQkzgqaLR+Ha
	 0MLC24grqMdbtOKvjv+/17UeLCD+dWGKexARbSKf+R2tPeuDbFDaoYtUHRpJPm5lfW7ja
	 1F1URySHcvRtonjzTm28ylyby4LBtHHrQVhb6lkiXNzapDCh2e76bMrI0uUMbzloI5OJ6
	 pew2bGcVBP4gIsq2U5T2VxY0V2sjnTdB88lMrQ63k3t+cgQaVMmIGZ6DjbKYniGPZ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QvfmdOxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF56606A31D;
	Thu, 10 Dec 2026 15:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QvfmdOxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A08381F0092B;
	Thu, 10 Dec 2026 15:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917013;
	bh=n4Xwtc1XOUtQN1tNB5COLxxjMmeIRL0KAld/AL16x6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QvfmdOxJX2dbogQ5d4KxyyGfKVAC+qH5LWlvV11EbCAhcEQBQLPL6hH0ENp4vJdtN
	 rU/bEtmV1gdh4ZnflUGKYp7n8lZGsD2DWCa80fMy2JcCFOlb/H9T1SjYnOXA/8/yD7
	 zZFtdUHBVAyqEP3u0iB8METqmvnPNPeRF3mx3DWk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 079/443] Revert "drm/vc4: Rebuild the V3D interrupt mask on every power transition"
Date: Thu, 10 Dec 2026 14:34:42 +0100
Message-ID: <20261210134022.075856681@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

This reverts commit 3a34615e8f187d54041528a818578a89bb77f534.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_irq.c | 37 +++++++++++++++--------------------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_irq.c b/drivers/gpu/drm/vc4/vc4_irq.c
index c4578b2ac6157..e1e50198d9698 100644
--- a/drivers/gpu/drm/vc4/vc4_irq.c
+++ b/drivers/gpu/drm/vc4/vc4_irq.c
@@ -264,7 +264,6 @@ void
 vc4_irq_enable(struct drm_device *dev)
 {
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
-	u32 mask = V3D_INT_FLDONE | V3D_INT_FRDONE;
 
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return;
@@ -272,18 +271,10 @@ vc4_irq_enable(struct drm_device *dev)
 	if (!vc4->v3d)
 		return;
 
-	/* Arming the OOM interrupt before there is a binner BO would raise an
-	 * interrupt nothing can clear.
+	/* Enable the render done interrupts. The out-of-memory interrupt is
+	 * enabled as soon as we have a binner BO allocated.
 	 */
-	if (vc4->bin_bo)
-		mask |= V3D_INT_OUTOMEM;
-
-	/* Clear any pending interrupts someone might have left around for us. */
-	V3D_WRITE(V3D_INTCTL, mask);
-
-	/* Enable our set of interrupts, masking out any others. */
-	V3D_WRITE(V3D_INTDIS, ~mask);
-	V3D_WRITE(V3D_INTENA, mask);
+	V3D_WRITE(V3D_INTENA, V3D_INT_FLDONE | V3D_INT_FRDONE);
 }
 
 void
@@ -298,14 +289,14 @@ vc4_irq_disable(struct drm_device *dev)
 		return;
 
 	/* Disable sending interrupts for our driver's IRQs. */
-	V3D_WRITE(V3D_INTDIS, ~0);
+	V3D_WRITE(V3D_INTDIS, V3D_DRIVER_IRQS);
+
+	/* Clear any pending interrupts we might have left. */
+	V3D_WRITE(V3D_INTCTL, V3D_DRIVER_IRQS);
 
 	/* Finish any interrupt handler still in flight. */
 	synchronize_irq(vc4->irq);
 
-	/* Clear any pending interrupts we might have left. */
-	V3D_WRITE(V3D_INTCTL, ~0);
-
 	cancel_work_sync(&vc4->overflow_mem_work);
 }
 
@@ -351,12 +342,16 @@ void vc4_irq_reset(struct drm_device *dev)
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return;
 
-	/* bin_bo_alloc() may arm OUTOMEM between the bin_bo check and the
-	 * INTDIS write in vc4_irq_enable(), which would then mask it again.
+	/* Acknowledge any stale IRQs. */
+	V3D_WRITE(V3D_INTCTL, V3D_DRIVER_IRQS);
+
+	/*
+	 * Turn all our interrupts on.  Binner out of memory is the
+	 * only one we expect to trigger at this point, since we've
+	 * just come from poweron and haven't supplied any overflow
+	 * memory yet.
 	 */
-	scoped_guard(mutex, &vc4->bin_bo_lock) {
-		vc4_irq_enable(dev);
-	}
+	V3D_WRITE(V3D_INTENA, V3D_DRIVER_IRQS);
 
 	spin_lock_irqsave(&vc4->job_lock, irqflags);
 	vc4_cancel_bin_job(dev);
-- 
2.53.0



