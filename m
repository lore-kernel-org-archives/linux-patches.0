Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440624;
	b=jbqepMB2BkCNwuLhDDRW+dU1QCU0Aw1h/yqS0h9sqlj2FO/RALgLlRf3IQo/6mXtDaV4
	 vtE/rXpiSRoNhy8mQiPKllWuVUvSmX95BFJJ4ZV2kzlQiSUkbUCUhPPsvyIKCe/ClB/Qv
	 gF+bp/oGEDYKCGJtg4zqOlZo5Xi0e5vvkxwndwfHu3le/3gKlmH4X3JFARi0eDwWgowMw
	 1Mu1ZIPgJNMe2RYJuEjDIiNAloZRYmGncW0uwXYTjt1thx0r7XuZNogDI+lij4GlvUXHV
	 Nb7ETJ9TfDnGj1jyRE7rz61KAzV/gFOOAF2jJqMik5MOCeoMzmK+JkQnLRB+lXUoiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B5IXvf2f1fxUZA9cUpylbChBMAbF1/xrt5KYJDVRXQc=;
	b=TWEErXelMyRSH16NHlru0yE3id8oTTSlH9AXSFEDRSKysL+NtfXWu4HWzzk3Vu8LvDSC
	 su0GGrEAZwIf+PJG5kgSo2KIYr3gFANpMSwC5pV91vhJO5h4QfHILLHOr0M/b4JrhLqT4
	 ZBPRCZB2LM3DkKRH0mNMizkMwPG1T8BwMhRrQ3+KIVFJu17tcNl3QLFm704HfUeTbaKr6
	 /Cv/G9iQPLA8v8LmTmd3DqZnwLeplbpwqnDNTzVGBoLoRF24baTy2VwUdYt61L3qxOBuW
	 R1SJOQhCLhjfxfa1prLHqOPQoteiuQycz2VYkwkEux2TQ80zl/9nL1Onj6njgMTv6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=koZshbht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532F3606A326;
	Wed, 16 Dec 2026 17:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=koZshbht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3311F01562;
	Wed, 16 Dec 2026 17:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440624;
	bh=B5IXvf2f1fxUZA9cUpylbChBMAbF1/xrt5KYJDVRXQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=koZshbhtubSDIIz8/fTFtZWAePmh+noVBmWOpmJS5uJpCUi7hQO1RSIwTAiBeYK/T
	 sdz4OSRZce8LQ8wEQxuPw4sh+ztHiqmNC0A1dnOQnLqTys4ABFdQh57DSLJPq6ZQrp
	 29Cfvby0BObZnhmhNWxVrzhbP16W+736p3kDqxHI=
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
Subject: [PATCH 6.12 134/747] drm/i915/pxp: access the component data under lock when sending stream messages
Date: Wed, 16 Dec 2026 15:43:24 +0100
Message-ID: <20261216145309.284793965@linuxfoundation.org>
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
index a42b786b56126..b5c5f8f731233 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
@@ -115,7 +115,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 	/* TODO: for bigger objects we need to use a sg of 4k pages */
 	const size_t max_msg_size = PAGE_SIZE;
 	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
-	struct i915_pxp_component *pxp_component = pxp->pxp_component;
+	struct i915_pxp_component *pxp_component;
 	unsigned int offset = 0;
 	struct scatterlist *sg;
 	int ret;
@@ -125,6 +125,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 
 	mutex_lock(&pxp->tee_mutex);
 
+	pxp_component = pxp->pxp_component;
 	if (unlikely(!pxp_component || !pxp_component->ops->gsc_command)) {
 		ret = -ENODEV;
 		goto unlock;
-- 
2.53.0



