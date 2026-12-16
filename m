Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437881;
	b=vKfRnO8sl6a1yWmV5hdGJ2l9ZIBT6uFw72+14my1uf/L2GRnk2Rr0Xcicd9l0CwSGcrS
	 OZbBqcY8KuNYp6rC0XND1S+Mxf19Ff4zUnPsTx4EDMKu/oElBfZ54R81I95kpNbTJmIL9
	 2kEmFbYshM3bv9bGsdYyU331G2F/phT9JfdE4kbr+3S3DTg1JEV8bRNSIZ0hURNaFiarM
	 XITfmQxIc5vMzFdWL2HgGXf0mhCnRIAeJ2riE1K5PPasYLXoCo1roycrUbpSHSXSX3J3y
	 60BRhP07rfbpwwP+KdBm2NBICoF87zR5BToQb3T3Z+H4X2Mnm71U2mw8cex8EM7v3PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GwghAJ+rOSkp9zU7FIHwMqaWbYYCtgAs3Ny0YjdlykA=;
	b=OWuG/tUIsE2XIv95KvH1sr2F/dULrTpe+L8Et96YT21CGwL81aI93H2QyxWNdY072lQJ
	 sdwKZuRUPNEjZmnL1I6YhNTLIqWPaR7iW5nZ2JGSbPX9aRLdBMebhuZSXUeItK81yOYF7
	 FeX1SUPIc6rPz0L8gq91dFk+sP8yNbUK2ow3CB1iy0F9AEPDXbb1d9fpUkckDZK+T4k1y
	 PIxdJ3r9ugd9QT5HBHC306cZQN9KCwS+Bv9bdDo5G90VIZmk106vZUNY4GNK7M3GYBvbk
	 KDYAPuGKues3M9/B9Y2V1pSlv+2fegbXBfMS2+pSuOimawOqUMYZoW1Bhjflza1CC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P+KX49LT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFA6606A31D;
	Wed, 16 Dec 2026 16:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P+KX49LT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE45A1F00936;
	Wed, 16 Dec 2026 16:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437881;
	bh=GwghAJ+rOSkp9zU7FIHwMqaWbYYCtgAs3Ny0YjdlykA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P+KX49LTZBxcPyL2gEVqUJM/OhG6ERpXnl+OV0+fOJTa98PaNY5+lajwatS9WxBrD
	 4BnbNYUBsgegCRC3iZ7ZmbAHx6pr+MQ6JRx59C7ibZGP7u0XJvON69P+S2LY8hnroL
	 cIur6Ilwg3yeuNLuI+1FIqDKyuovZAkJ+5K+pvUY=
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
Subject: [PATCH 6.18 105/986] drm/i915/pxp: access the component data under lock when sending stream messages
Date: Wed, 16 Dec 2026 15:39:24 +0100
Message-ID: <20261216145332.141699836@linuxfoundation.org>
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



