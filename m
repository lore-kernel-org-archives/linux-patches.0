Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914713;
	b=LN6Ca/YZVO9ATiu1rdh75dzU8GTTPeTRaN+EjOC4VTx/0KcMN4Hk+PhUdtOlVfuzYm6r
	 kTmFBiSd58krPpujTEmc+scqNPORSCoTxkJE+F7P5+Xf8SJv4UYUVSNRvyMluWB9+ozeq
	 D/rCeLzqeg7JiYh7wvNPjXVec5pvCQsbkaZ1mDc2TajsOmF+F0ChQbjtt+8et6qmODimX
	 2XWT2oIW2SMFbpG7efWRTbTeTZZTcA4Pzhtcrx8zTJW/kQpfroq7+Wy0knCUdRQZKogrI
	 Y8x3jeHVOpwmsUeRVxfP35UPdgPJ5fNvTDqLsDe1hE6RqBlP9p2rzUdymFOT7aILoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qIgdOaHFlUHtq0GcWi+efTZO7n6TWFd6Vaped+dhC0s=;
	b=D9aJKltHH7GZpXty6iaZysIMc9OdKvmQY6eQz/6XTCGs4H4e2Nq9AYU6dxFOV6bzrlRJ
	 upHe86qMiESZP2C9xS/f2/fW2n+/QyQ8+5GzGsbSI4ns/k7Pr2cXXeNQ2efr1XPC5vG67
	 8oeAGJ5zX+MEAJzpxZ3jBTOX/QCwbYYNfdYuyngZHcYsML9x+1wrgafhUWqAGu8nSKHmy
	 Sgo6NhSunxeRcdkZzrfvUOg+zZ58MM6btw2j6NpzXzQDYsE25OVac3v3HOOxiDPo9d5Yj
	 3K3mTV9oiPYdBka3O6fxAgRAHX6RnFqsbbSoXcEsA5KZSTvnPHM/pnixzar217rwpmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZ7GpGm0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57DA606A684;
	Thu, 10 Dec 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZ7GpGm0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F37E1F0092B;
	Thu, 10 Dec 2026 14:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914713;
	bh=qIgdOaHFlUHtq0GcWi+efTZO7n6TWFd6Vaped+dhC0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IZ7GpGm0hDMo/ykYcwSmfMeMTl834aSdnBhIlFYkFy6ODi5PrLenHC5e9Stk7W4an
	 wubELcmL2x/NWM+r5r0/FR4AMuexCz35VtyXIQwjLIQrjQVE3oqJ48V2tT5NOw6jA+
	 880cNV9Ff+SSPicnBxkAQEowFVRJ12o7dZpYBXss=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 366/592] drm/xe: Prevent VF memory IRQ from accessing a torn-down engine
Date: Thu, 10 Dec 2026 14:37:17 +0100
Message-ID: <20261210134041.632650491@linuxfoundation.org>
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

From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

[ Upstream commit db58638d5d0531beafafa498cffa516779876ee5 ]

The VF memory IRQ handler iterates over HW engines whose names are set.
Engine teardown clears hwe->gt but leaves hwe->name set, so the handler
can select an engine whose GT has already been invalidated. This can
cause a NULL pointer dereference in xe_hw_engine_handle_irq().

Invalidate the engine name during teardown so subsequent engine scans
skip it.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Fixes: 6eb2aad402cc ("drm/xe: Move hw_engine_fini to devm managed")
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261013152417.3189567-6-satyanarayana.k.v.p@intel.com
(cherry picked from commit f88c6f2fa88bc5892b1e842972096613086c06b2)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Adapted IRQ locking to the inline engine loop in xe_memirq_handler(), omitting the hunk for the absent MSI-X engine handler. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 17 ++++++++++++++---
 drivers/gpu/drm/xe/xe_memirq.c    |  3 +++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 9f560ac9e2b8a..b58538628032f 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -270,11 +270,22 @@ static const struct engine_info engine_infos[] = {
 static void hw_engine_fini(void *arg)
 {
 	struct xe_hw_engine *hwe = arg;
+	struct xe_gt *gt = hwe->gt;
+
+	if (gt) {
+		struct xe_device *xe = gt_to_xe(gt);
+		unsigned long flags;
 
-	if (hwe->exl_port)
-		xe_execlist_port_destroy(hwe->exl_port);
+		if (hwe->exl_port)
+			xe_execlist_port_destroy(hwe->exl_port);
 
-	hwe->gt = NULL;
+		spin_lock_irqsave(&xe->irq.lock, flags);
+		hwe->name = NULL;
+		hwe->gt = NULL;
+		spin_unlock_irqrestore(&xe->irq.lock, flags);
+	} else {
+		hwe->name = NULL;
+	}
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_memirq.c b/drivers/gpu/drm/xe/xe_memirq.c
index 95b6e9d7b7dbd..450ac2220e0ab 100644
--- a/drivers/gpu/drm/xe/xe_memirq.c
+++ b/drivers/gpu/drm/xe/xe_memirq.c
@@ -391,6 +391,7 @@ void xe_memirq_handler(struct xe_memirq *memirq)
 	struct xe_hw_engine *hwe;
 	enum xe_hw_engine_id id;
 	struct iosys_map map;
+	unsigned long flags;
 	unsigned int gtid;
 	struct xe_gt *gt;
 
@@ -405,6 +406,7 @@ void xe_memirq_handler(struct xe_memirq *memirq)
 		if (gt->tile != tile)
 			continue;
 
+		spin_lock_irqsave(&xe->irq.lock, flags);
 		for_each_hw_engine(hwe, gt, id) {
 			if (memirq_received(memirq, &memirq->source, hwe->irq_offset, "SRC")) {
 				map = IOSYS_MAP_INIT_OFFSET(&memirq->status,
@@ -412,6 +414,7 @@ void xe_memirq_handler(struct xe_memirq *memirq)
 				memirq_dispatch_engine(memirq, &map, hwe);
 			}
 		}
+		spin_unlock_irqrestore(&xe->irq.lock, flags);
 	}
 
 	/* GuC and media GuC (if present) must be checked separately */
-- 
2.53.0



