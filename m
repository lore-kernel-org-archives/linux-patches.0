Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441632;
	b=IcPKsx1ZPGK0nawu+F+vkuja1h55Pk2RJBVOdm3EWTyw3rp+hLKhwvTinScHmV35Xx6W
	 Hjgd2bRID1LKqD3HGBnUHfQpPahnKaEKO3tUrKYgVGZKzylVHcPlx5ClA1tIWvamKtf0n
	 cLJta7IibJpYLOIOIIhCZKeyMAa73TemAZC3gQM2ffeM8R3zjWvZ8Sa4aZXTqt7g3G6Nr
	 rFdb8Ym1iJ2kMUvhjmkElaZf3DxhdKn3pXMfkoO9yzDoMloSKLbDUg6yS7hCIXc4JaX/x
	 WX4AQ7q7RH9nGjRLJMhbtTIAbbYRQAacdSEzraJUu69a3OIncqA60/OU6ECdrBTfjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MXrRoO9pXhyQUaVPGTrfI3uJAC+X3OsxkgZINNKzQrU=;
	b=DdjlXgNvS+Nzl6GsZQLXc1obUk5wUesNft1uWOwLf99H6MhxWecR7TmbjMAN49gGUvSw
	 zgTSeUWgw1B1cvPDvPRq5pzBeQQJdQ1hi0YiDGFJwIMeFBIuvv4xwcaOLi7KXIZoFW3WS
	 /rWqEHLj8b8AkDiQetZJMxBBSfZIyOwH+moJ1olfojNkFoQwTSQj6rk422eGxtvxBo2lM
	 AALdc15JC2LXIDMMVmqFHOTfHpU5TJXe5Vr/Uhk7WP71j6ZG2gLVgbKhw1KxSfZMeHODy
	 UClZTjoihcqOiqnfweTR61+UmeDPN4/9QOaZnwDPDVmvGMs8N3aB2TsWZ4hpVr7xehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OduxnND5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424CA606A31D;
	Wed, 16 Dec 2026 17:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OduxnND5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962401F01562;
	Wed, 16 Dec 2026 17:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441632;
	bh=MXrRoO9pXhyQUaVPGTrfI3uJAC+X3OsxkgZINNKzQrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OduxnND5R//LEdByDVnsY3L1KThcqjZ9D6MTU3GGqofQyIJ+Tg+vt1o/T5BoNfxkV
	 49yuMYPPbYLpbFjuGnjUReij0OXJssoCXxxj8gsi2eqBHyNhx3VisEYebEcuB7EbA3
	 PWRilNSRH2RFVbkNfL19Cxw9Ixy+TL7Ep6ZKSEv8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH 6.12 493/747] drm/amdgpu: Fix potential stale ACP domain on initialization failure
Date: Wed, 16 Dec 2026 15:49:23 +0100
Message-ID: <20261216145319.273785893@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


