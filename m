Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913192;
	b=ADnz81q47omUooP6VPJgQ7giBDkYDZmCB4T9dT5Z5x4W58AQYWrXt0Tycvj2H8IHK1W3
	 arykDX5iyrwhlM7xzCCN/Vy36BFu6x49i2gIgUvYKHEoHWinGSzGUg+eREGVf1Uufe6Tb
	 OToeXI9Nq9fqk+s+v56eC3gE7O1/o2WEga27GdOibd6srCa+oi3XvS/uMn2ekPhnQsDP2
	 t7uqGe2GZpF0ccBPlW5pVxMX+Voi52qUWg16phhWrAxpx263hSBVcUHRMZ79s8ffGk9mt
	 T/P1AIk1sxqMgyvyvh4GnJj4uO3igam320HER/Sp/XCPFAPj4OXiKwsVfAVPrIFTR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qoy5nN50PBVvtsu2Z287c2DTLqWCGq5nSFNiIOnz3ZY=;
	b=d1FCL9DlOSE0y02NxtJ1JCD2hAFArRWteWhvDeqkA176UgtaaU4hBa7yd+nzK+BqAgN5
	 TDSY0lgL86Ga8/p3ZdtZOhlBu22h/CafUTtqDoAvE7vYs1nTQBHGYl2v0wgTKup+uAsqK
	 nXdI77DiccPfxwYOORWIQhuJth1oBDYDN0Zxo00n227FOFE1MF1Dyn9A32ORVAqP7/q3o
	 8j4i8AgAF5CyUZ3uGEhOTnSL4svS81VwDDz4Y4j9OY7Y5u6OP7pjCeyQeT2AUma+2QJp3
	 DsidBSnyIPvzTu7wf6kLzIi4WdRV7STXbujkRa7FqpWdSGJX28MbGT4zBp2dHx7EPkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UtnnHRFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC83606A31A;
	Thu, 10 Dec 2026 14:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UtnnHRFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635A81F0092B;
	Thu, 10 Dec 2026 14:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913191;
	bh=qoy5nN50PBVvtsu2Z287c2DTLqWCGq5nSFNiIOnz3ZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UtnnHRFeqR1mt+kLtT35heBRPogEjkBSi+7jCd81wJu4i6FvlSUyXUMt1kPH2ubRJ
	 by4XD9j62+vSm5vcNK7dsR1UFcRIoHCo5EL8o56JpkyOXiHQ8MMWkU613pa/nK6Mev
	 hsaGDHpgZgFQHeO1Nc/zrc7niQr9H1tmbkpAcODA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kent Russell <kent.russell@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 425/588] amdkfd: Only ignore -ENOENT for KFD init failuires
Date: Thu, 10 Dec 2026 14:38:17 +0100
Message-ID: <20261210134042.753276299@linuxfoundation.org>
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

From: Mario Limonciello (AMD) <superm1@kernel.org>

[ Upstream commit 87612bab9656a63affa0e2788e0d7a4a1dffa89e ]

When compiled without CONFIG_HSA_AMD KFD will return -ENOENT.
As other errors will cause KFD functionality issues this is the
only error code that should be ignored at init.

Reviewed-by: Kent Russell <kent.russell@amd.com>
Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4259a25341abf77939767215706f4e3cfd4b73b8)
Stable-dep-of: be94997dd555 ("drm/amdgpu: unwind module init on failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index fc2823771cc40..bcaf50e9652f3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3187,8 +3187,10 @@ static int __init amdgpu_init(void)
 	amdgpu_register_atpx_handler();
 	amdgpu_acpi_detect();
 
-	/* Ignore KFD init failures. Normal when CONFIG_HSA_AMD is not set. */
-	amdgpu_amdkfd_init();
+	/* Ignore KFD init failures when CONFIG_HSA_AMD is not set. */
+	r = amdgpu_amdkfd_init();
+	if (r && r != -ENOENT)
+		goto error_fence;
 
 	if (amdgpu_pp_feature_mask & PP_OVERDRIVE_MASK) {
 		add_taint(TAINT_CPU_OUT_OF_SPEC, LOCKDEP_STILL_OK);
-- 
2.53.0



