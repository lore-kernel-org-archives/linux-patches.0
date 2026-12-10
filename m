Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914499;
	b=aYSk1Xc3k5Viql6FaxeWrqciaGSOcfpp/iyw/8N02VBp5hvTsejLS7yTXlZSmLwIczXf
	 GNZY1+Tq+w00jA9IwykQsEp2oVCS3gm1BNYa6A5s25am6/B9eR1a48TyOpi1lM6w+9tIm
	 /3HKLLt5xwoN1MxyUKxEeTTyV+rZDwVWfZtiRfjeNDfLahj4t6zcFdRWUu7cZhVcpAlXF
	 H0cvEkp3GVmMobKRhVKKM4OL6Leb4VXLNwh6i26SSX3SQVIP1Kc5pGONK3fmapMcNKpxV
	 B9Mh3Bi1JIufxriNdx6XGTtwhteuoUQAGpTG/4gBfP9/GzhDkctBOMff1HyrN+SpFlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6i4fTEQ0oaAWWup81s0FtnEE0dlMxr5U4RfyICO7V5k=;
	b=OoKIhhfefdnSD4/egUURlhJytbE1XBi0ynT9YEJ2ciisZP4P6+X1g+hO/rGxnWKTFmbs
	 EWDZyflFyjKGxrxhMWOEcikgETSI7QQvs4kiWE+1pJ0SFkg/D3hpboRF2ubm4ljqpAGvx
	 rY2mFbMjeKtiJSx0xW1HrWGU1aei379I/n+TyXWnAk7G7GSWI0e9Y4RoHhNNToG6M5q4X
	 kR8qga7Fle2IOePI8MLEVdKiF3uxS3D57XqVL7FDle4ypT21LYC0I3ED7/tTqeAEnM6ls
	 wBL8jps3y+GHpG3ccmIHDBxBjJc4th7sAyCA5azViNbokb4nqFBf84Wkg2Il0gFdTwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yqwlXaMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588BE606A32E;
	Thu, 10 Dec 2026 14:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yqwlXaMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE9D1F00A04;
	Thu, 10 Dec 2026 14:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914499;
	bh=6i4fTEQ0oaAWWup81s0FtnEE0dlMxr5U4RfyICO7V5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yqwlXaMaescWdArzOGvq7cOiOcSDjNJbUCLUZGbElNKTWY35SKDz/ybmMbzN4AE+O
	 pXeITWbfY46BaRCeP9WHgjnyNdrwHYeEQOuKbOSDdLocbcYE7SZuB1jyrxQc5rqZyq
	 ALqDNwZ7RyL0qNLVhbnvVXNoeoc7GvpY6wNsDZwQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Raag Jadav <raag.jadav@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 289/592] drm/xe: Unplug the drm device on probe failure
Date: Thu, 10 Dec 2026 14:36:00 +0100
Message-ID: <20261210134039.776141996@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 3ce5bf902f700..a5b15bf6f25af 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -783,7 +783,7 @@ int xe_device_probe(struct xe_device *xe)
 static void xe_device_remove_display(struct xe_device *xe)
 {
 	xe_display_unregister(xe);
-	drm_dev_unregister(&xe->drm);
+	drm_dev_unplug(&xe->drm);
 
 	drm_dev_unplug(&xe->drm);
 	xe_display_driver_remove(xe);
-- 
2.53.0



