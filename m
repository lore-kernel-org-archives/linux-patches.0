Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435254;
	b=cU/RnqqllgkfHT+BBKWVKpq/cipqpCGwRtB8h/x26B72OjruUykLT8ztL+Bm+y/4rFL2
	 5o/21vT0Jhp4Z/sRJgeM/7tjEUgzUvoS4cQ7pzyG6CZPc5GamL1m5/oKwyY/8wXY+oBTu
	 nTEZ4D9BVzObk6WJJcrRzV43Qf1tVtYqjc9pInlieMxU51SQrSfoUbSeGFhtpyHpfomvN
	 NHW+iRMSvm9DHlanY2P1PGlZhvGpEYlJnRkY3XoI8xxKJBkOaTtiAorfJ/6mvASXVJ9xs
	 gxJtuT7Ewo57sZl9Tt3SJTXyrWF9eS9nyvPsN3eLhbftxld5Blx7u/weVXCbbj8ELtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngKTVpTvc+rtCXer8DAeqonrwMffwPGWtt8W0iw87w0=;
	b=CtDATat0QsbgU6mcI7Fmh9n0d+cMODL2e0AvSshb2sZS60bNE+XhNdmOZ1q6WRHWVmj2
	 3707emIN98NJ4vhcKR64AnYXkP/EAynBoH3W6aPGa5QDHHFlyPbbfUZTd4dKEfcmZ+0ZN
	 r2c862LHvUQOc6ZYV3bmF6o4ydyfpnqrsphJYYouQ9CtuaDMZ9vuO69EhRctf3T2yWFzK
	 D3ypqxR+6hcB5EgpIoMBsQZYDCoMgbz0raH/89t/lgMt20SEAv4gqHmWMwoGy5Y73INue
	 OSISZviYoc4o5QnVRwoRtxyADqhGmr1IzfKOMMM76FQu5/phfJhtDXmD/Y1pS0Uv4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1D1rLQx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FCB606A31D;
	Wed, 16 Dec 2026 15:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1D1rLQx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFAF1F00936;
	Wed, 16 Dec 2026 15:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435254;
	bh=ngKTVpTvc+rtCXer8DAeqonrwMffwPGWtt8W0iw87w0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1D1rLQx+03LtrKmvxIasGpOZ3AjbeEjO7xALCAw3I3Xe1yBqBBI7bapmv3R+9bMzj
	 npSAxCrShKtncGeD3Mp2sKw2aeTp2F1C5PoxBV/qe6sm40VrSVuQCvBOHUtelDaodZ
	 NUIXXhA0B5isukLeEOMzmBg9HaCMaKl2Qw4Pxcv4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH 7.3 0634/1124] drm/amdgpu: Fix potential stale ACP domain on initialization failure
Date: Wed, 16 Dec 2026 15:46:15 +0100
Message-ID: <20261216145358.512355680@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

commit 58a022995ceca386bbba352fb29f04c8e4a58f13 upstream.

The ACP initialization error paths free acp_genpd without removing its
generic power domain. The global domain list can then reference freed
storage.

Remove the initialized domain before freeing it, and handle domain
initialization failure without attempting to remove an unregistered
domain.

This issue was found by our static analysis tool under development.

Fixes: 57be09c6e874 ("drm/amdgpu: fix multiple memory leaks in acp_hw_init")
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4c036dbef799a4bb1e9b10e994ae967edc94a40f)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c
@@ -254,7 +254,9 @@ static int acp_hw_init(struct amdgpu_ip_
 	adev->acp.acp_genpd->gpd.power_on = acp_poweron;
 	adev->acp.acp_genpd->adev = adev;
 
-	pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
+	r = pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
+	if (r)
+		goto free_genpd;
 	dmi_check_system(acp_quirk_table);
 	switch (acp_machine_id) {
 	case ST_JADEITE:
@@ -498,6 +500,8 @@ failure:
 	kfree(adev->acp.i2s_pdata);
 	kfree(adev->acp.acp_res);
 	kfree(adev->acp.acp_cell);
+	pm_genpd_remove(&adev->acp.acp_genpd->gpd);
+free_genpd:
 	kfree(adev->acp.acp_genpd);
 	return r;
 }


