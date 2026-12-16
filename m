Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443557;
	b=OAPiKqjlUbS8d6U2q4bHF/Olnp3GvJfI45EjHpsvE3u8PGkPLCt7V+KSgcbmmqxTNKES
	 LkUpNxNG+McPmCj5a+7/8gG23yigCZlawsDgJuXM610daEm/ptnm+rARCqvCL1rzQRkeD
	 xX3yBLgXUk4wZxldY6esSe+fwVNtjjI00EBV4HLg5/r2Cpbfq/ZDKTNitav2XrGQTDKG/
	 0dchn4eYLyFtPCNZO7nkOK4vv4slqfef/VZMxdauS+GuEsb7aUhqUhOIb0HGEi7l6hcRq
	 60E/ddmMZdkaZII4cgoZCauiQggT8HFEcBuBkLLHvT8+Uijb5VGjz4nM4ZwlQgz7vfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DCzfr4uHlB0PPiyusR8vRBzWMK+yScU1rj6ULGZ9n8k=;
	b=zX3kPaCXh2y5a7zUhrixlfBQ/8AiwEWoc3ozvOKPDMW+vCnWUQ0VDOT37V6WWYJxbWd5
	 2RJ3c86LdVq1yoggJZtdi9aWM3JkSpSFFrdsyALAInb7zhKHgQfl2Yag1e23tRUwLOPew
	 CqkDvLrJknua0enQRUx0HBvo71fCUH7WYKX0Hgfe2KM4YAYKUjGABKmKlQ888QfZf+Gew
	 DfhBgBf4L3UFe5+ygAwPDn4rbanVdmxkbLpuKS1tDDPxcjNJ9bCbURRTMO38xgUFHzms0
	 ihte/rvlztAucMoHKVZfkNmZs8zO28iUA4qtY4xdJYSM34J1ylQGfL22NZqWU/KY/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wOgINdHI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26E2606A320;
	Wed, 16 Dec 2026 17:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wOgINdHI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC32C1F00936;
	Wed, 16 Dec 2026 17:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443557;
	bh=DCzfr4uHlB0PPiyusR8vRBzWMK+yScU1rj6ULGZ9n8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wOgINdHIcVy/T5GlYiMBLfYLlQEstVYv9RzcHz6qrOMNvp+tyywm5QhY42car6OFz
	 PrS2Lh5yZykx1pGQd/vOAyizlDPTi55PUL5sBvtMLkdkHWKDJfdAMvcFbm0B14k+Zj
	 K9dIZb7RKyaaY9ngsakg2KdGA1L3kzAgZSoEwWJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH 6.6 428/631] drm/amdgpu: Fix potential stale ACP domain on initialization failure
Date: Wed, 16 Dec 2026 15:50:04 +0100
Message-ID: <20261216145305.378750521@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


