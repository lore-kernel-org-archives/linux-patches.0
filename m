Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445211;
	b=k5gigwEdNwc5U75LznFFgvINc9Ahy9w4L5bJgTr7f38DzL4rPold5x4rnk3dSClB6UM9
	 1fdstS0lTZY9QH9vbAIlTTf1ZCItUkqg6MJthz2WeIXYXasSQlL4q1G++J3ecYbVUZsHN
	 RPFslFwJVeK+V6r9YzUy4BS0eZuodebqQU63krqipQG9igdqt9FQ8+8N4z61xgCe/KSTS
	 FQbq0v+tZLqggm9nxra9y0h9Jdr70+PKoOjSiZ8Ug63ebsDApVFCDZU9t1wJ7WwlspaZj
	 5dwXXBmfiDJo+X091qgXICAe+1Zb3FLN4JIblU7ZsPzMdQAg7ZjxnJPosIHEII7w7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jun8PuxIJ8Gar9xVshMUGofEtzxzaJT9KOP5f7wdp+M=;
	b=0FtGx5cRVr0VE3KumTSEczU7iO8JjCAigWE5MZuX4DO0o2rQBMzjngSWRNeyt7z1ZCKk
	 UUFS+zIv0TouVnExEUxRO6/v+EO4PltctFELoNdYsExQ0oX1xFng7KmtVjg7JolWKuAXc
	 kwcMAP0tjFrHaVERVenzr9TPhZZf897AaPGXFj1arpHI1hgbUXiRKIPtRp5sQAke7RTIK
	 kmakcava9+vDrG28zps1BHWJVwEv5IxqLQZmVoPlAFxk8sFXkO6OV9ZhVGsvICdCLX7MG
	 MYOVyjqBuUBPM6emE0iUPM4Q+PAOgpu57/lRixepEFdNG61DXneWynv3JAapyOvUYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uBkpz2c5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAF6606A31D;
	Wed, 16 Dec 2026 18:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uBkpz2c5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809F51F00936;
	Wed, 16 Dec 2026 18:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445211;
	bh=jun8PuxIJ8Gar9xVshMUGofEtzxzaJT9KOP5f7wdp+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uBkpz2c5YnSGRG7aVU6gcwhyVgctzR6E1BuM4NIBbAGlbBwQfqSe1o4hbBjWGExow
	 Nmc71W3h6vHVBcGmZAQPHMal/ZibGqL7WgtJeiDr9ZjSHkS7Lnj8kdqutrcIgVKZ3m
	 t0kiOEkeTPpZGqKd9FyCUe3PitTIza3fHJLUFj+c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH 6.1 380/540] drm/amdgpu: Fix potential stale ACP domain on initialization failure
Date: Wed, 16 Dec 2026 15:50:37 +0100
Message-ID: <20261216145256.812488698@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -261,7 +261,9 @@ static int acp_hw_init(void *handle)
 	adev->acp.acp_genpd->gpd.power_on = acp_poweron;
 	adev->acp.acp_genpd->adev = adev;
 
-	pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
+	r = pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
+	if (r)
+		goto free_genpd;
 	dmi_check_system(acp_quirk_table);
 	switch (acp_machine_id) {
 	case ST_JADEITE:
@@ -501,6 +503,8 @@ failure:
 	kfree(i2s_pdata);
 	kfree(adev->acp.acp_res);
 	kfree(adev->acp.acp_cell);
+	pm_genpd_remove(&adev->acp.acp_genpd->gpd);
+free_genpd:
 	kfree(adev->acp.acp_genpd);
 	return r;
 }


