Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440621;
	b=q21j0vqj9tKX3Z2B56KGpesB6ITdvHpIHxOKE0P2re8Wi+3VeGFTAEFjs+meeMJnbIsj
	 fs4oYv5SDinWcdA4vwp4ic3g/soLuBCIr/fIcLG1djkFuYFs0woUcwp0w65AvagO9EY7s
	 Vg+/IZCaiHOQJoBO/JC8Ppge5N0Sp2sG20neChBu7Lbe2/t/Lo2numcK9JRXpm2POx0T5
	 9RnTFw5SgEDsFoBJ4xfm3eI71M9Jd0U7geu2EvB70yHc3/oJ6jxgyMIXMP7eJSUhRGPgp
	 FXzQX77RiyUSnPyX7dTaxj9Cb6ywyOLwRM3JCRHHa8mMVJMfBaAYBMHUqo7XYPat3yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4NYH6GRHZitkjBorrMv3caLM8qAJqZLUzPiOHVV8x0=;
	b=DzMgSHTznDO5gDwpVW+uNC6ZCit+IveXU1NUVhxmA6iMACKRNUT9fuLAwaBmayES30XE
	 5EVKuHL4T3YlF8Mf+sTPIvpJyDunYSEpa90ZDZWvWTGhOFWBvy6O6zrHKWI5X6iOWYTGw
	 a+5xpzTMzAJLp2IiBqz2CxqYIwgEaI1kUxol+U//hrctoNBWiljUPwZ9pztMmVjFbPbiq
	 x5Puk/cSj6v6noQp0efyY2ol6LB+PqSXj8TzqXjoJ+kgo1dQ2eRNZ7Ob8X2rwTmqYD79W
	 uxBZ/Xsr0XfZ1KSLM6vcC2t81zeLYwc8ZqghFZBL88d1Hxk2ZAGXhmm8zgrVtU5aE/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nuk8Tyij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE7C606A31D;
	Wed, 16 Dec 2026 17:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nuk8Tyij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C641F01562;
	Wed, 16 Dec 2026 17:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440621;
	bh=w4NYH6GRHZitkjBorrMv3caLM8qAJqZLUzPiOHVV8x0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nuk8TyijXyWW2+/cC52okbThCKXr9CaQQmcB3cKpNLeFdPuEm3pDmq9jFA4eRAbFl
	 ffzyO9JETzPGYgW7tYzj6P3/lTRiH6pXvH8UxFYkE1zomHKTTNnGGp2ra5cuqHF9cM
	 HWJK6VoKlInnXVkzNDzFI7bHcapJcd5yvZfWIUUg=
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
Subject: [PATCH 6.12 133/747] drm/i915/pxp: access the component data under lock when sending IO messages
Date: Wed, 16 Dec 2026 15:43:23 +0100
Message-ID: <20261216145309.258704236@linuxfoundation.org>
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



