Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433291;
	b=MUdH4iRefA0L9DpoyYYIBk8uRTF9kNsPS5UFXXf6/GJzzlF02MS6ii9SDy23GH4n0j9Q
	 XYaMicfsfpd3wQPuCplDMG/qSuHYRgIJluRFAX6kXvBLNzxLc2bvo+r05MLBZ+h/ivAgf
	 TgPWUSlRQezyoX+PgijhOVk3Cxf4lR/lSDnvod6sUGYXeGgxrtCKC+wi7hXjBkTXfLQdI
	 fXPa6xIqIfoKcHk91SQFUtQG2LN7ZLEj/jAcx8QxU+szlt0rHxlc1mNhPykq+9uDh7L8c
	 MrD+rKQ14rX5zyhAD1+a3TK8ameXeaTgABNQGvAliwbXnOu21LLnLXnQemrr9biaCRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/qwBN8m6I6uJY1yay3n5PSee4LkPon/khWysnc0HRr0=;
	b=4m7lhBQL1Wvy74vzcZJnMqeRwxIDFcvylg2ujaN8G916PA3BpPD/ml/mopKqrB5MJ/z9
	 vl9YZqgcErhs58H4wlBRosnZ1uX8xyOuKh+bkRUR+p4hMSNIyXZAZzuDi3WvF+lcx6vg0
	 04szRd1VJtFiUb9KvIBVXXUuLtvuJQk7RAXGFKV8gxerQGJQOfu7IsH2myrT54BkvODgd
	 KaJ6bGt7VGqjI4XbUqDkEiqXtz4FRXx8GSuMP8ku27NRO6ey58MJUn5Uv1S+XveZuq/xo
	 bGI+icun+dXimpUG20s7EkxKmQycChuGVikEg0sdvxHjCTnTyfFOiZ2GpOTjGi7mwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFYrW2IV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A5F606A31D;
	Wed, 16 Dec 2026 15:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFYrW2IV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09BFA1F00936;
	Wed, 16 Dec 2026 15:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433290;
	bh=/qwBN8m6I6uJY1yay3n5PSee4LkPon/khWysnc0HRr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PFYrW2IVVYAmANIhvxsVZtMWgEDdLE9a9c2v+To6GKrcHLU+sT/OpYZL5CA0lyyeH
	 mxw6A+3vaIB0Dj3nM+DLZJPKQr/1RMNFQNgEwFYQOCSCLSO9y7V40BrCS39pcyeicY
	 Ra4AIsA6U0Sw4MqXEnHyqru97euwn+3qtyiIhziM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shuicheng Lin <shuicheng.lin@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0151/1124] drm/xe/guc: Dont send the multi-queue disable KLV to the media GT
Date: Wed, 16 Dec 2026 15:38:12 +0100
Message-ID: <20261216145346.364768269@linuxfoundation.org>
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

[ Upstream commit 507f66b21309daa46ef471b6401b78f3e25172ce ]

When multi-queue is disabled via configfs, guc_waklv_init() adds
GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE to the ADS of every GT. Multi-queue
is only supported on the primary GT and the media GuC rejects this KLV,
so the GuC load fails and the probe fails:

  xe 0000:00:02.0: [drm] *ERROR* SIGID=104 (-EINVAL) Tile0: GT1: GUC: Load failed, GUC_STATUS=0x80007534, time = 15ms, freq = 1250MHz (req 1250MHz)
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: load failed: status: Reset = 0, BootROM = 0x1A, UKernel = 0x75, MIA = 0x00, Auth = 0x02
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: illegal workaround KLV data
  xe 0000:00:02.0: [drm] *ERROR* SIGID=101 FATAL (-EINVAL) PROBE: driver loading failed for device 'd750'
  xe 0000:00:02.0: probe with driver xe failed with error -22
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT1: GuC RC setup HOST_CONTROL(0) failed (-ENODEV)
  xe 0000:00:02.0: [drm:guc_ct_change_state [xe]] Tile0: GT1: GuC CT communication channel stopped
  xe 0000:00:02.0: [drm:guc_ct_change_state [xe]] Tile0: GT1: GuC CT communication channel disabled
  xe 0000:00:02.0: [drm] Tile0: GT1: GuC not ready after disabling idle flow (GUC_STATUS: 0x80007534)

Send the KLV only to the GuC of the primary GT.

Fixes: 73c5a253068e ("drm/xe/configfs: Add enable_multi_queue attribute")
Cc: Shuicheng Lin <shuicheng.lin@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261203233242.457394-1-piotr.piorkowski@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit 9b15a94a0d4478c2153a2c3b9fecfcbefd825d5c)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_ads.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
index a638b1821166f..e830d1eab4ac2 100644
--- a/drivers/gpu/drm/xe/xe_guc_ads.c
+++ b/drivers/gpu/drm/xe/xe_guc_ads.c
@@ -386,9 +386,10 @@ static void guc_waklv_init(struct xe_guc_ads *ads)
 	/*
 	 * On GuC firmware 70.66 and above, use the Feature KLV (shared with the
 	 * WA KLV buffer); older firmware uses GUC_CTL_DISABLE_MULTI_QUEUE in
-	 * the init params instead.
+	 * the init params instead. Only the primary GT supports multi-queue.
 	 */
-	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(gt_to_xe(gt)->drm.dev)) &&
+	if (xe_gt_is_main_type(gt) &&
+	    !xe_configfs_get_enable_multi_queue(to_pci_dev(gt_to_xe(gt)->drm.dev)) &&
 	    GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 66)) {
 		u32 data = 1;
 
-- 
2.53.0



