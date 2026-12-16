Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442637;
	b=XiUzT/sEX0KTVYnojFEpTgUHX1PDOAhLHzdVfFwp1zxcUz4nJwtOdmfUbqELHAoSyFQe
	 c8RqDcNjOg9K/GwWalFCJUIUKIordDe3x2B0+Rbgq9bHUS/QZ3rmFocOCbJv3icj1n+D+
	 ZR/2DGi7FUFJvgzG4jmAWq5jRhC+3zpdAdUWU3feiBw0zrxSxkAd5xjg7EQNvgTVcaLeb
	 Dk/NNCpTRDxz7ysqcRsihojmRAybGvXUEuw6lH82ytg+GWkKbn4VURbeUncJIxlm3U27B
	 +7WW0kzx94T0EMX2vlcbs53HRx2ROcH02EqVnEYxi45D6KsLTME8xIEzOVsGcRXOkbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lwlbyKKxbDe5TwAZlSMBrvNm4pt4qf6yzlso1RrwvnU=;
	b=zirSz8s73M5JMPZLfaXNDqUppzxyqtxSIMyH72q5EDZMA+oT7/7NPXkrGaZn1a22VOTh
	 Lv6CbbyMfXf3/DQy8L3bkJs7mDNkiBwoqOVPxmZ0gA3KHnpyvm6pAmVYCe5xrgHwUojiI
	 JX6TwiWqM8fkP+bNP0YyunTo/3PxTo6cmTBOQOdypbPE15XJGSPNCBap8NdDGclneE4oY
	 VWcqgl+7r5ISTJSpB/pSPZaGWkjp+LY3S83Umz5A/0HaQq5AnQ8wR3e7ciGlaJP9zf57u
	 cMpC7T3k9v6RtMGdU/3pyIgktn05AGOXRFJeVmB5CSc5HBm0nV9+HUGMW1V1zAGzbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rgrP+biH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA28D606A320;
	Wed, 16 Dec 2026 17:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rgrP+biH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434771F00936;
	Wed, 16 Dec 2026 17:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442637;
	bh=lwlbyKKxbDe5TwAZlSMBrvNm4pt4qf6yzlso1RrwvnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rgrP+biHzGj7wjC5I0febE5KwFfe90mI+JOOklsGTUtkIavmZQBCTsZX5pjjtzDXW
	 hze2klga5S3R68zS9UeuTVIc2qQtTh1NtNJNYPTmrL/ZJRZnd78687M7tGlwYTVOoG
	 VEKgDukHLQ1Pt2swiLdDPblGgMcO1FJh1+lQv7Wk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 106/631] drm/i915/pxp: access the component data under lock when sending stream messages
Date: Wed, 16 Dec 2026 15:44:42 +0100
Message-ID: <20261216145256.899995847@linuxfoundation.org>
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

From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

[ Upstream commit 4189cfe1f8295843b7eeae865acd4b516c539883 ]

When the mei_pxp component is removed, the pxp_component pointer is
cleared (under lock) and the pointed memory released by the
i915_pxp_tee_component_unbind function. The component is not normally
removed during active driver usage, but a privileged user can explicitly
remove it with rmmod, so we need to make sure we only access the pointer
under lock.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: 9058f9d795ea ("drm/i915/pxp: implement function for sending tee stream command")
Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20261202215920.420788-6-daniele.ceraolospurio@intel.com
(cherry picked from commit a08e6997fa58b24a535134679240c593e8a63a0b)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
index aa3f2fc5d7dd6..3bee4da644f8f 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
@@ -109,7 +109,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 	/* TODO: for bigger objects we need to use a sg of 4k pages */
 	const size_t max_msg_size = PAGE_SIZE;
 	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
-	struct i915_pxp_component *pxp_component = pxp->pxp_component;
+	struct i915_pxp_component *pxp_component;
 	unsigned int offset = 0;
 	struct scatterlist *sg;
 	int ret;
@@ -119,6 +119,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 
 	mutex_lock(&pxp->tee_mutex);
 
+	pxp_component = pxp->pxp_component;
 	if (unlikely(!pxp_component || !pxp_component->ops->gsc_command)) {
 		ret = -ENODEV;
 		goto unlock;
-- 
2.53.0



