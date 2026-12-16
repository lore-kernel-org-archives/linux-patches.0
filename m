Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439020;
	b=yak5iVDvbadN7oHbshSxinqazDtAMGw/AvmesxKvWUwc928OUy9OOaBRXx+7sOHWc6a0
	 zArF1VW/ajK3S6BQ9cd6HbPstZEVFBKJYx6BJXlp6ddxaPF0fjwhhspS2M/IUxwVeeJu1
	 UuaaUXY2FMySSUggz70bZ9GpUb/8iD/Cuwm0/sZnDnO1Qp28eWnV1EX+8GEKOe2/Av04r
	 v1sHUamIMHuHS9RkW50YsDRaiqNh5Qcc75MMugmnfuX1CoYmYMdbtSUWmmATR2ixTaTEU
	 PYTgpie+DqRrIBY6ilSAIQdIhgv+DTANTg576hl92g77Ei7JuNa1Ep+5IGTBd9/zIxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hCrFEaBl21q/0LY4Hd6Ql6ZV0MT3E9EUYg4pmoehARA=;
	b=oMOejPCgOuaJl0a1iXcyYd7PiVJDIf91PUv6Ln0WKh4TahKLJUbrTr3C+6nt46HJndVq
	 H8WJ6EMbIsf0niIMBYnPGsu3m/LZcnt4k/KaDmOY4V2kAdrWUx0j8kQrGGmnYVvsyEvGG
	 0g39iZZ6CVJ3x4Qpn+Wox7rXQ3FOqP1qvNmZy7x8e/KR10GvawRb2W2hP5zKzOIQ+qLqG
	 hgZ48AQr+472Y4xFUzi6bCVsQ/1ncAXaIEcC3mycTkj2hi6oqwebPgnPcp7hQoQ8AT0m+
	 DvlxNb1+ZxosX0PqBOcx9E/mQj+MHFUtEBnsetqV8axtc+W1QeiWcv6HrLzoObHsM6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KW7TaPsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86C0606A320;
	Wed, 16 Dec 2026 16:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KW7TaPsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD831F01562;
	Wed, 16 Dec 2026 16:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439019;
	bh=hCrFEaBl21q/0LY4Hd6Ql6ZV0MT3E9EUYg4pmoehARA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KW7TaPsl5ahiQu1xGYypbSKoNC9uKrptKdW6Bf4Sj1g+/A6qApjv9/Mq3B4mmmDj9
	 YUSGkp6QZtzDlCrQjydOm3IYGLgYnJqnrscqtFa1usVTjAQDX+sNScEPZcnpEzsVPG
	 gvH18ywK5pubzdQrXjJN98zvSikggcLUZeAA7hCg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH 6.18 548/986] drm/amdgpu: Fix potential stale ACP domain on initialization failure
Date: Wed, 16 Dec 2026 15:46:47 +0100
Message-ID: <20261216145342.083800951@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -255,7 +255,9 @@ static int acp_hw_init(struct amdgpu_ip_
 	adev->acp.acp_genpd->gpd.power_on = acp_poweron;
 	adev->acp.acp_genpd->adev = adev;
 
-	pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
+	r = pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
+	if (r)
+		goto free_genpd;
 	dmi_check_system(acp_quirk_table);
 	switch (acp_machine_id) {
 	case ST_JADEITE:
@@ -495,6 +497,8 @@ failure:
 	kfree(i2s_pdata);
 	kfree(adev->acp.acp_res);
 	kfree(adev->acp.acp_cell);
+	pm_genpd_remove(&adev->acp.acp_genpd->gpd);
+free_genpd:
 	kfree(adev->acp.acp_genpd);
 	return r;
 }


