Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435243;
	b=fNkPwUdDDPf4dJYGXe3tx5fsClDhLeaCRUvX3NDYhz1oZn4qEm8yxKpPnwkg9v4rQGTd
	 XREPS66LHehSh/S5IFwPL5YM3iz6ofeAzHgfCqXiGGp0zlyJ1h8eLcCQUcAyau1+o7Tgx
	 r3CQXhLaNNU6o/uP07QKEVjI/Krzcw1ukhfmGm/z9qEgw87INZu8MIeUuBQQFAe+BjAmb
	 OsLs0/zF28zvBiTlx4jwhDv8auLe3wT6TNCfKcO6bwXMPJPzAulsP2iQheaYMhq1AQGLV
	 huVubCeDSa/9h30AL9s5M1dowbAC0WmRabIHHpB1gmNf06lHDdwGGxkHNjpH2DknT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XztnJ1GsjWyVbf8ru6QfdWTplDGGUh5Yo7uRuPCXbt0=;
	b=ZY8DsppPYAVCOot/hAPEifYmtus+Gme00+aeFnO4SEtOmTm+vvfzyJUIuKQoV3luHSQA
	 x33svQf2Vy4fHWezYk6CvkNMUDaIo7/ge2CkHmO2OflFJh9x3nIcS0nRPGvGwrpSkj4Y5
	 KIBraqzhbOJKPtsOcB/GOiRd5ZpizhRgvpEAX42IoC36sGb6689Ks7EG+HOvW6wY7lwIG
	 W+9C7G3DsWagU1Ajbp858xO/AkHYmXAzgHLriQx9K6QoH5CWSJJCVcVBEHPjCuNcGa1cK
	 yTn8n30gk1vsypyn8RV6up+hgbovwb4fMCrFLj//t43GSIfe+N4W/FNtmUsu3UcPm6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HGBy5eIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B956606A324;
	Wed, 16 Dec 2026 15:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HGBy5eIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722841F01562;
	Wed, 16 Dec 2026 15:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435243;
	bh=XztnJ1GsjWyVbf8ru6QfdWTplDGGUh5Yo7uRuPCXbt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HGBy5eIcuOUbU5F63IcsXmYsVbS2kdpQiIL/R56yNy9byEB4wfc0LFTojF6iHPa3L
	 9QYoOFU7isEqyxbLxiiKczVAPgnsBxyOEa0kfunhvmX0zwKj9rCIZ2GioUOhm/UekR
	 axUhykUZDtXWPzRsLcF99SY/xISBNmOWQ+2dS3GU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0631/1124] drm/amdgpu: use a single clear entity on some chips
Date: Wed, 16 Dec 2026 15:46:12 +0100
Message-ID: <20261216145358.436669245@linuxfoundation.org>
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

From: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>

commit 84fecc06db52138d196ca9a69d8cbaa514aecf8d upstream.

Workaround to fix failing tests until the root cause is
understood and fixed.

Fixes: 3a6f6eeb3db5 ("drm/amdgpu: give ttm entities access to all the sdma scheds")
Signed-off-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ce9e54fa831ba82a0b084b76d7c4d84e689dbd6c)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2377,6 +2377,13 @@ void amdgpu_ttm_enable_buffer_funcs(stru
 	sdma_ip_version = amdgpu_ip_version(adev, SDMA0_HWIP, 0);
 	if (sdma_ip_version == IP_VERSION(7, 0, 0) || sdma_ip_version == IP_VERSION(7, 0, 1))
 		num_move_entities = 1;
+	if (amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(9, 4, 1) ||
+	    amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(9, 4, 2) ||
+	    amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(9, 4, 3) ||
+	    amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(9, 4, 4) ||
+	    amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(9, 5, 0) ||
+	    amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(12, 1, 0))
+		num_clear_entities = 1;
 
 	adev->mman.clear_entities = kzalloc_objs(struct amdgpu_ttm_buffer_entity,
 						 num_clear_entities);


