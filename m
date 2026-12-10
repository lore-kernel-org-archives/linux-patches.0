Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911166;
	b=meKSsH6KPHqSqnHOonscb1SmynCw2eIX5aO7U7obOOUQoQnjJO6RW8A2EVbpcrH8jYyu
	 4G/erZJVrlclCK0fIsSM1Oh5PKvgcK7qjJ/Foq3SqzbP3g2gubKDFYqM2+g4eitKbKskS
	 GrUGUmUT+5myYCrrZpkyQf46CLgsFFySynXetAfg/2bsKSImHA3Wvm5X3n31eOH5ip0/z
	 FIHIGZd2HSuXyF0cNypQ1krdCF5quWKbMJ+pONDWvqoADMbTxHWjZM13d4Q1p3Q9YlH0A
	 f3y+bha4kDH5CUTxSV/Hkb1QBUtdMQjAAM3CT2zTmlsLWBmm0kLWs8mmh0XGFJIlEiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gPGkHuDGRppFsIRB48Hilh2s1mwMvadTDqRVvcyu8x4=;
	b=KBTRlctZp1/YMzYB36ktUQBtOOyypUXSwiU3IZTZTHfGLOFs+ecy4bO0CEDRGwJU+Six
	 EuEJ269mLjf3lwHF3/oeyab5OZ6Ih6XvjLicNkQuG2XBTYR/0ZbhbaFq6OJHfJTDqyH5c
	 O0vqQdfTMP/rYSQ07I0zHQe/23kzAUzBTas5b+/Bw+U8/9m3sfYdm18OMwZc85RGCMupc
	 PCD5M6bcGHL9GRvEN8Rv0Z8VoyPLV2bx/BEP7gdebabD1b5iT/jhYIYEjjfWeZ3N0BY2K
	 cqOFoIuLwnjPmraeImqzJcTvrEsgvNZlTL9zdNIPnful9vB9knybcWFWjXWxJrZVooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dO3aZRy3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0884606A31D;
	Thu, 10 Dec 2026 13:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dO3aZRy3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6E81F00936;
	Thu, 10 Dec 2026 13:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911165;
	bh=gPGkHuDGRppFsIRB48Hilh2s1mwMvadTDqRVvcyu8x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dO3aZRy3XXqXZxPOiafntI848i89S6kQ29W7ngjHxahHwRKcYZncG6/5eEqMsZajX
	 5obLfDDm+btOMXLaSVO07+qyCwFHyR+L7Hx8FSIq4aF0g8HIjDtSqjCC1ZrDg50hg/
	 XpydBYwgD07z2xvWzuNNsNPGNoa3ca1Nqi+m7wHc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Raag Jadav <raag.jadav@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 332/509] drm/xe: Unplug the drm device on probe failure
Date: Thu, 10 Dec 2026 14:37:59 +0100
Message-ID: <20261210134032.151116632@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 1a10656355419..1bcf6ae5e70c5 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1171,7 +1171,7 @@ int xe_device_probe(struct xe_device *xe)
 	xe_hwmon_unregister(xe);
 err_unregister_display:
 	xe_display_unregister(xe);
-	drm_dev_unregister(&xe->drm);
+	drm_dev_unplug(&xe->drm);
 
 	return err;
 }
-- 
2.53.0



