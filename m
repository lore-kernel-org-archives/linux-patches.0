Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915758;
	b=ygCM3gsVT50MXbZT9vc1zDotP6jDUeqtMMmkQq1v7qrh431LlqdMOzi4PdiEvUbewjb9
	 39M/GdU/PzvVOEsb9mpOv8TyTYRGbQbWDZ2mM1768jwwVlQxrjy8QLQAJKHzmZdvtv/Az
	 3thYDmiCRh5QppQXdt6NMzKvajS+ru5YuP6FCMfzrI5Hanati+u6xPMhoB58u0S6ascpy
	 RMWCvl5XFpwqdtFa8q9ESY8BZLmgCMLriH6YdZCtMsva4Sf9NmRUFmRNDcbSDBX948/0I
	 HWfVNtT/jglmKlqonhncHOlrkdyEg36/QW6anntYd+C1ocherrZFKxHYpAh2MONgB+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=11/p97bqu+xCMmGi30x0eg0yTo6bnp6gYVnrECXcRaE=;
	b=V1o6F1sJ0KLJi56GfcblQJqAOGyE43EPA2GHGfn7NRzgA38sJ5nVIUeF0+SA0gB+ZMyZ
	 F9PORQBfQzjA2XRtTZawEFVLspwWRI1/uLqOodczV+7a58fGUNE4qIHt3IaxVBOKTaRj2
	 KlpwNUDjYseobNCbYppashdKo+nmgFYpUJbWo8ICpqxmYDmrQHu1Ttp9/J1TedWwD8Uus
	 hOyQtTHUawi3/egBvuy8WO05LiWaukkSdPBr9IqWS902u6FxLkTDZ8Buv7PRoGvRq8OdC
	 CRi1sRmomO8oOWj2zEx0n5RH4B8G8lEgokeqw0OJCU650igVbjq+Oyl4hnAmEvxrBPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwBhcgsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA495606A31A;
	Thu, 10 Dec 2026 15:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwBhcgsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445E91F0092B;
	Thu, 10 Dec 2026 15:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915757;
	bh=11/p97bqu+xCMmGi30x0eg0yTo6bnp6gYVnrECXcRaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zwBhcgshCrZtil2CnqiwMB1K+Sn5C3H9dy+zfNOqXeICSO2n2xmZPCUWeIU1FwxRm
	 bi5rEgljDS1eatOoQvYahlW5cREM/JGZCGQisVKmW+gXfL90R/Hhq7djDTCBhAvUD5
	 NsxtPaodffHluS4EoNz47LZvUZYM6kJUmckjvnxc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 105/502] Revert "drm/vc4: Rebuild the V3D interrupt mask on every power transition"
Date: Thu, 10 Dec 2026 14:34:13 +0100
Message-ID: <20261210134025.995637088@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

This reverts commit ffd332cc5162dffd99de3d19f2327eb571ff34e4.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_irq.c | 37 +++++++++++++++--------------------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_irq.c b/drivers/gpu/drm/vc4/vc4_irq.c
index 2bbffc8f01f54..82ec892d3b5c2 100644
--- a/drivers/gpu/drm/vc4/vc4_irq.c
+++ b/drivers/gpu/drm/vc4/vc4_irq.c
@@ -262,7 +262,6 @@ void
 vc4_irq_enable(struct drm_device *dev)
 {
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
-	u32 mask = V3D_INT_FLDONE | V3D_INT_FRDONE;
 
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return;
@@ -270,18 +269,10 @@ vc4_irq_enable(struct drm_device *dev)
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
@@ -296,14 +287,14 @@ vc4_irq_disable(struct drm_device *dev)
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
 
@@ -349,12 +340,16 @@ void vc4_irq_reset(struct drm_device *dev)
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



