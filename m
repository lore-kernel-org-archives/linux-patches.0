Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912578;
	b=zHh1xfuJVavyajhZhf0ZOArRDUHkdj/kJZCJN5KNYqaqElnE1HEIHGKQzKKr0QXEPKIo
	 9BTF1qSxSe+bs2t9Y5GA+zq7ZNMesn914CZVVvdqFewBsY51fFFBofmuxniGxDbVQw4Bv
	 3RubDInQRi2nalSONUGadGGeoPe3DKOsQP1JhWISTcmOJfLPotBWKIJ0yvl9zPYqOJYsw
	 GjtcrRKG+j5dYGZHh8UWXODYbUn6Agxugiq2tyk0TUYPxTa1MF5RVC4VeEqyzOD381kjy
	 5o1X/eLUpYv8s54vmGufQxjGWdrSK0YXG+OkRyO3DV7B9EQY8zL3I6LDVmVFLa+p+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j8IaAScgfiAbFUPKEIWZxKH+LcB210CvJdv4HatidXc=;
	b=nMcFO/uIWtJgBENuci9cWT7BA1AMjcZlDQbWq27Ucg05Hu3RJQdwWGQUfTCb4a2bxfkr
	 MSUNomq493By0RSJZR8OUL+rSCrhDDJR54NFvchx3pk75r9uTLO6ACO/Zb2ouV3m9Tu1W
	 2GLIAsK5WY0Jkuvb7uIY3oQEthMIhd8agz/dFFUTvNJSEA1s9W84gCo7FzkCfGIG2SMrX
	 O0ehjeQqzKIaBbVG90krouzWm1xLRVmMvNEVdXXzzRDjZgwThIUW6jLsBuaLorLNewsxB
	 wTrLLyhmsAUmZDIWynsKZWj1ys1s2g6tfeLXrw+RixiYtTFby263EirfMwJ1XgnNZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eCP0buJY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B9606A31A;
	Thu, 10 Dec 2026 14:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eCP0buJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8311F1F0092B;
	Thu, 10 Dec 2026 14:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912578;
	bh=j8IaAScgfiAbFUPKEIWZxKH+LcB210CvJdv4HatidXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eCP0buJYuTDUeHHuNAWCWVgaP1+2l8ebuCdjetQNdBWJxNwLL3Gz0DFpOWHswv8lX
	 Zar7gk3AZWEWBttSW/VGbQbZWD9gDduD0XkzgtEQSoL5gCZ8OpTr6Qa7/F9S/O+kGc
	 YcKd45jr/EzOXJ68lFv+8CS4B+S98ZsZTsKvp7y0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Charles <daniel.charles@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 365/588] drm/xe/pm: Apply tile workarounds after PCODE initialization
Date: Thu, 10 Dec 2026 14:37:17 +0100
Message-ID: <20261210134041.325519122@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Daniel Charles <daniel.charles@intel.com>

[ Upstream commit a17c5ed0dc715d2e39d00e33372cb094209ac8ef ]

Tile workarounds program SoC registers through MMIO. Wait for PCODE
initialization to complete before applying them during system resume,
since MMIO access may be blocked until SoC initialization completes.

Also apply tile workarounds after PCODE initialization on D3cold runtime
resume, so their register settings are restored after power loss. Keep
both paths ordered before early GT resume.

Fixes: 0d0534750f9d ("drm/xe/wa: Apply tile workarounds at probe/resume")
Signed-off-by: Daniel Charles <daniel.charles@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
Link: https://patch.msgid.link/20261103021418.654723-2-daniel.charles@intel.com
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
(cherry picked from commit 641ffb2132839242e49a158d2aea579a75fa2e8e)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Placed the new tile-workaround loop inside the first d3cold.allowed block of xe_pm_runtime_resume(), since this tree splits that block and keeps the C6 loop outside it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_pm.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index a18f2ef94d3f2..c13978c1d4140 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -182,13 +182,13 @@ int xe_pm_resume(struct xe_device *xe)
 	drm_dbg(&xe->drm, "Resuming device\n");
 	trace_xe_pm_resume(xe, __builtin_return_address(0));
 
-	for_each_tile(tile, xe, id)
-		xe_wa_apply_tile_workarounds(tile);
-
 	err = xe_pcode_ready(xe, true);
 	if (err)
 		return err;
 
+	for_each_tile(tile, xe, id)
+		xe_wa_apply_tile_workarounds(tile);
+
 	for_each_gt(gt, xe, id)
 		xe_gt_idle_disable_c6(gt);
 
@@ -564,6 +564,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
  */
 int xe_pm_runtime_resume(struct xe_device *xe)
 {
+	struct xe_tile *tile;
 	struct xe_gt *gt;
 	u8 id;
 	int err = 0;
@@ -578,6 +579,9 @@ int xe_pm_runtime_resume(struct xe_device *xe)
 		err = xe_pcode_ready(xe, true);
 		if (err)
 			goto out;
+
+		for_each_tile(tile, xe, id)
+			xe_wa_apply_tile_workarounds(tile);
 	}
 
 	for_each_gt(gt, xe, id)
-- 
2.53.0



