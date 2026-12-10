Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912365;
	b=XYU7uhEbL44K+MhJqca0NlfWApFAPDG2tL2/zg8DTtMYtWfZWTZ7onAB+nlekJR8w6Dv
	 IPEsYvvN2++SKNo6ZFSU9PvURGxEzy3c5c9rs6Uc8etlokEgfu1P8/kXdRELW848QiVzB
	 O4ChV7jzB2mKkEppIKjHgxMX1/i4NWPScCUQqkudK2229Jpbpqbm/61L9WJ74hFLxajaf
	 WA518+Kuzow/8WIODVZ7ZoFoSJnMhsb42+xw1EFR6txPzBQOm6ARuiExEpnLxneh9J2mO
	 6SMcxKM5NGbY1CfaBjiDVqjf/XguhOHtr7UT8gCz6WM5EdROidakeaXxGwRSqqEwLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Av4KKXI+NhnlqKJndGgsSLRKF7WVV3RHUQP2WzUj9k4=;
	b=JtFdWfsINgEAiaDUlIWg7Gz04x+3NLII4DV0nypalLlfMANueSWHQpTwdhC9RzzmU2H5
	 qSWeR6AAibzH9qnWBVbSllN81z8P6DcJtVAd7SA9nwZpQ4IGeyH/cWkpnFL4nmjhUR4p0
	 R++5kvmPigJ/Yaz0MsuUAl35gO5EgTlYi152Godo8ma4qqDDGgDhZ3Mfd6xOp9/Bv1f9z
	 DidMn1ZYsFaImxmq8HNLSAERxshiZIzlAAQ8XsExiGwubBD2wJ2rlxHqsv5sBqv472lS4
	 8YVfhax2TJIuIiY/IUlNt/jpGZ0ANjkEMbE5+uMH6BuQANsZEXVmemDAI9HsyT5Fvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueP8xkci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AEC606A31D;
	Thu, 10 Dec 2026 14:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueP8xkci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449491F0092B;
	Thu, 10 Dec 2026 14:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912364;
	bh=Av4KKXI+NhnlqKJndGgsSLRKF7WVV3RHUQP2WzUj9k4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ueP8xkci2BocCNyMuOj27oGRL2h2T4+nFyUvIqO7fRpk9RkdtoOhhIfJsFYZdGXG9
	 zeY4vtY2u+LQ71N9Ks2nMZzRPoV0yDGqp9WJ9FJ2SZsRMm40u/c8v4DC+8E9EhoZtz
	 QqiF1BVLgmNtCREZB1L7+OJpHj5pqvEXMIPs7rig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Raag Jadav <raag.jadav@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 288/588] drm/xe: Unplug the drm device on probe failure
Date: Thu, 10 Dec 2026 14:36:00 +0100
Message-ID: <20261210134039.467697408@linuxfoundation.org>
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

From: Raag Jadav <raag.jadav@intel.com>

[ Upstream commit 4051da01a53317543a43efd3721349ac52644353 ]

Currently, xe_device_probe() failure unregisters the drm device
but doesn't unplug it. This is problematic for code paths that rely
on drm_dev_enter/exit() until the respective cleanup actions are
triggered on probe failure.

Explicitly unplug the drm device on probe failure and fix this.

Fixes: 60bfb8baf8f0 ("drm/xe: Unregister drm device on probe error")
Signed-off-by: Raag Jadav <raag.jadav@intel.com>
Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Link: https://patch.msgid.link/20261126100446.2167521-1-raag.jadav@intel.com
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
(cherry picked from commit 6bb1ece53033f46dcdc83c83e1bd405b3572168f)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index dab849639e61c..21f7887bc1b2e 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -972,7 +972,7 @@ int xe_device_probe(struct xe_device *xe)
 	xe_hwmon_unregister(xe);
 err_unregister_display:
 	xe_display_unregister(xe);
-	drm_dev_unregister(&xe->drm);
+	drm_dev_unplug(&xe->drm);
 
 	return err;
 }
-- 
2.53.0



