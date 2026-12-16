Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437878;
	b=Iunu9rn4W9csibqFBd25Nq2Z+s1K4bz/AHQcCMVEynP3GRb2Cx8cgMaTeGrqRHzGp9Iq
	 US20DL4JQMDm6QHllH7cS/JFDAMwvdYfikHFHD50UJ7CpzbcMeDK0hVk42gnw6B5fzYvj
	 IZQOF7RKzazh+/2dSgQlWdv72Ttcn6yPbeiJSORCwq+xIffwV8GL+bn7mEKU2x8rOhMzP
	 GDsIAtU2XpleBF8oOufqVtDdnzXO9KayE2Y3IJhFK7SiXH9w7Px+3DsVRgzsDn5r7dYdP
	 ieHKw0YCVtHXIahhG2Ppguawby+7rP0tk0CuEvreTBT8O4AxGC2wD14snXOruFqAcog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wD/FCH6vm83DUtXTYsCokFOafPfDV+Jjl5L+3SyFo/M=;
	b=Cd8Mun1G8sH7sfZgFrbEvChuy/gKYUZgFdP0ZMmd8jp6A9Mb2KZOZC2gTyZ7XB2JUftG
	 A8d0s5Ng4cwgxVlPUXv8zcC/dYuqlHtJuKTZd98n1OZ1A2uIG74TKpKJgWf3EkOEJ6+QJ
	 0vbXfZzmm8JbOzW0HuK3khbkV5zBw6H4P0K2YbTf3VJ1PFRDCk87IaxMj1Wp24LdezLlu
	 WwUqJxfsu6jPx/ySAhA9t2/RLYKGwj4XY2Vms/s6gQS8DXHoNYDpmcXKHPy63ZIxPgJYc
	 +99IVBTN+Pm8TglsWVuGeAT5Zr01ATO8zlk0QGlq7QhnNzMjHhGW6orgAbUu+gNVmTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FhYa3pDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B78B606A31D;
	Wed, 16 Dec 2026 16:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FhYa3pDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70D71F00936;
	Wed, 16 Dec 2026 16:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437878;
	bh=wD/FCH6vm83DUtXTYsCokFOafPfDV+Jjl5L+3SyFo/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FhYa3pDft9HAfcW1N2tAxI5DJyCHp9h1jJufpIbzTAJv69qUAzLjNNDrPnHskmY0m
	 xu08q8JtZUw9wQjdUBdqCopWdepDmUovvQRQoxVpzXhpzRcNwHOMX6w0ycTlb5mIcw
	 CXHceaI9KUp5RjL5pr5EV41ksmumyrQjMeDFlK2s=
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
Subject: [PATCH 6.18 104/986] drm/i915/pxp: access the component data under lock when sending IO messages
Date: Wed, 16 Dec 2026 15:39:23 +0100
Message-ID: <20261216145332.119968347@linuxfoundation.org>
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

[ Upstream commit 7e0b3d43fd0ae839bcc8370efdf9780247df9dd0 ]

When the mei_pxp component is removed, the pxp_component pointer is
cleared (under lock) and the pointed memory released by the
i915_pxp_tee_component_unbind function. The component is not normally
removed during active driver usage, but a privileged user can explicitly
remove it with rmmod, so we need to make sure we only access the pointer
under lock.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: cbbd3764b239 ("drm/i915/pxp: Create the arbitrary session after boot")
Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20261202215920.420788-5-daniele.ceraolospurio@intel.com
(cherry picked from commit e7c482727f7e2141e0a68aa1c78eb94b8da8684f)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
index 1784153f0cf85..a42b786b56126 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
@@ -61,11 +61,13 @@ static int intel_pxp_tee_io_message(struct intel_pxp *pxp,
 				    u32 *msg_out_rcv_size)
 {
 	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
-	struct i915_pxp_component *pxp_component = pxp->pxp_component;
+	struct i915_pxp_component *pxp_component;
 	int ret = 0;
 
 	mutex_lock(&pxp->tee_mutex);
 
+	pxp_component = pxp->pxp_component;
+
 	/*
 	 * The binding of the component is asynchronous from i915 probe, so we
 	 * can't be sure it has happened.
-- 
2.53.0



