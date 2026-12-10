Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913948;
	b=pumdK48/FXZUVvVjZnawaGQyDsaTAQV//r4prhsm1LgLSU2MzldCH0ypwWXqQn+ChBzE
	 3f8HmhcUGTlSiHYkL/UQhovTkXcvnUZDdAQBdT1eBO6eVEvrkyB4gffb+aXsCzNMriwD8
	 uBBWCQ/QZ1oN5G/elofYCV/qhDSTgQXB+JHhT32ZHGxxdqRnyg8CP+MxueRlUmoJoEzDx
	 my5O1R40THACDFyw6gk8eDCJOcI4562BThX0CbVReq9pikgirI9Zj0/IwQIR+bhfgA6qT
	 ffUUzZwLh0YqZ8eQmJum3FhcquPiHxh+8Qozgk16q7h3nIGxIH5NB9dFkeY3bCqihkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U5dt5OthNRTFNh6JWrtsTTIsNxTBkwic/skAqyZs4cA=;
	b=nrxEO6V6Ej9QJepXSywHWOJ+z2KvIIp+a4n625CRXy+liCFB6HmqMIv/PDd0r17vnNA1
	 ZGkMmuvSPToU1uoh7lk+/VQ2lEt38PJgaksX/oRA0E89fnAlDHYEvMeiFM1vIDtQ6jw8D
	 THo4/QvQzPCeoOOyCUaWWPa2DIakpDy4ZqA6/8COfZfFMVmIS+b5kdrqz+qSBOk01PTbJ
	 dp1BANVH9s4eUb2G6H+OpBZpVpvAMlf283fKFjkEFGSFtrhTupOkhIvpXPD7GSsVPURS3
	 neuH4kNwNZcMxsXyHJcPX5cNajLnGKjP9BU55bEdFWCIV/pGsdd3iR45JNJvFL9111g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XEmgHfes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FB5606A329;
	Thu, 10 Dec 2026 14:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XEmgHfes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E421F00A1A;
	Thu, 10 Dec 2026 14:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913948;
	bh=U5dt5OthNRTFNh6JWrtsTTIsNxTBkwic/skAqyZs4cA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XEmgHfesNhG668rzjZykPrSc5mXKP24LgVNYL3tLei2pPfFPyfMxXI5+zKlOY5ylI
	 CDqA8D6vl2BRlhloHGvO3lUUBVYy16ZOP2zGfNxGk5NbWYfPXSvS5zevz406XYyXAm
	 mR5yizKc4NM/pUAjSVmChdeDLvSRfO084VA38ykc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 092/592] drm/vc4: Rebuild the V3D interrupt mask on every power transition
Date: Thu, 10 Dec 2026 14:32:43 +0100
Message-ID: <20261210134034.735069923@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

[ Upstream commit 83dd19480c105c8bf96c93fb18b2ea554b44445d ]

The out-of-memory interrupt is armed once, by bin_bo_alloc(), when the
binner BO is allocated. vc4_irq_disable() masks it on the way down,
vc4_irq_enable() brings back only the render bits, and bin_bo_alloc() does
not run again for a binner BO that is still referenced. An overflow after
an autosuspend therefore raises nothing and the binner stalls, until the
hangcheck resets the GPU and arms the interrupt again.

Therefore, derive the out-of-memory bit in vc4_irq_enable() from whether a
binner BO exists, which is the condition bin_bo_alloc() was standing in
for.

While here, clear the complement of the wanted mask while enabling.
V3D_INTENA and V3D_INTDIS are set/clear registers and the driver only ever
set bits, so a source left enabled will stay enabled and can reach
vc4_irq(), which returns IRQ_NONE for anything outside the three bits it
handles.

Cc: stable@vger.kernel.org
Fixes: 35c8b4b2c0fe ("drm/vc4: Allocate binner bo when starting to use the V3D")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261111-vc4-irq-cleanup-v2-2-aa757bb742f2@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
[ sashal: Replaced disable_irq() with synchronize_irq() in the context of vc4_irq_disable(), and the removed V3D_DRIVER_IRQS macro hunk and an older comment text in vc4_irq_reset() were adjusted. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_irq.c | 37 ++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_irq.c b/drivers/gpu/drm/vc4/vc4_irq.c
index 7d783441ffe26..ac897393aab9f 100644
--- a/drivers/gpu/drm/vc4/vc4_irq.c
+++ b/drivers/gpu/drm/vc4/vc4_irq.c
@@ -266,6 +266,7 @@ void
 vc4_irq_enable(struct drm_device *dev)
 {
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	u32 mask = V3D_INT_FLDONE | V3D_INT_FRDONE;
 
 	if (WARN_ON_ONCE(vc4->gen > VC4_GEN_4))
 		return;
@@ -273,10 +274,18 @@ vc4_irq_enable(struct drm_device *dev)
 	if (!vc4->v3d)
 		return;
 
-	/* Enable the render done interrupts. The out-of-memory interrupt is
-	 * enabled as soon as we have a binner BO allocated.
+	/* Arming the OOM interrupt before there is a binner BO would raise an
+	 * interrupt nothing can clear.
 	 */
-	V3D_WRITE(V3D_INTENA, V3D_INT_FLDONE | V3D_INT_FRDONE);
+	if (vc4->bin_bo)
+		mask |= V3D_INT_OUTOMEM;
+
+	/* Clear any pending interrupts someone might have left around for us. */
+	V3D_WRITE(V3D_INTCTL, mask);
+
+	/* Enable our set of interrupts, masking out any others. */
+	V3D_WRITE(V3D_INTDIS, ~mask);
+	V3D_WRITE(V3D_INTENA, mask);
 }
 
 void
@@ -291,14 +300,14 @@ vc4_irq_disable(struct drm_device *dev)
 		return;
 
 	/* Disable sending interrupts for our driver's IRQs. */
-	V3D_WRITE(V3D_INTDIS, V3D_DRIVER_IRQS);
-
-	/* Clear any pending interrupts we might have left. */
-	V3D_WRITE(V3D_INTCTL, V3D_DRIVER_IRQS);
+	V3D_WRITE(V3D_INTDIS, ~0);
 
 	/* Finish any interrupt handler still in flight. */
 	synchronize_irq(vc4->irq);
 
+	/* Clear any pending interrupts we might have left. */
+	V3D_WRITE(V3D_INTCTL, ~0);
+
 	cancel_work_sync(&vc4->overflow_mem_work);
 }
 
@@ -344,16 +353,12 @@ void vc4_irq_reset(struct drm_device *dev)
 	if (WARN_ON_ONCE(vc4->gen > VC4_GEN_4))
 		return;
 
-	/* Acknowledge any stale IRQs. */
-	V3D_WRITE(V3D_INTCTL, V3D_DRIVER_IRQS);
-
-	/*
-	 * Turn all our interrupts on.  Binner out of memory is the
-	 * only one we expect to trigger at this point, since we've
-	 * just come from poweron and haven't supplied any overflow
-	 * memory yet.
+	/* bin_bo_alloc() may arm OUTOMEM between the bin_bo check and the
+	 * INTDIS write in vc4_irq_enable(), which would then mask it again.
 	 */
-	V3D_WRITE(V3D_INTENA, V3D_DRIVER_IRQS);
+	scoped_guard(mutex, &vc4->bin_bo_lock) {
+		vc4_irq_enable(dev);
+	}
 
 	spin_lock_irqsave(&vc4->job_lock, irqflags);
 	vc4_cancel_bin_job(dev);
-- 
2.53.0



