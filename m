Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442688;
	b=S1X1lmaZEKCET88j2msyRnUOraA52hbmHWo/En6MyrS2cZO2vS8MwTQ3UaJpYpvy4Rx4
	 W4WgKXrFlrvEDNsRdBInMNVDdx57glOs7QeqcZpVrlgtUU8uHFO7Nvr/O/0APIzaTkCkK
	 UXNx0TSmgWe6hApKYVUUIZyR2tLMnTE4AnxtiRWq2QwUJOzF8/2pT5U4umpSxr86I0/Iw
	 G3A0mBoYj63zpVMjxxn3t9rnFJ6ffH1eCM+wDWnYjcPfNF3X8zUoAWA8VnQghyrc9yKpm
	 kXZvc4fbgu3GXMSGefsnbhSHiVmnLVpT+MF8kI86fkDgQ75F08cZzHLxTiielcAA3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xynxlZeofcnO+TMmGtes64jRjD74u02aE0IyxhmsjW0=;
	b=fVcga8imc8pnIOdhjXdSbut6GqnPXRQaXUd97cGlSSDnoJ60rsIhc41pTrBEyfenRtTo
	 dDKUb9U9bMEPaidGxR/J4z8KGYoEZs99glXn3L1ZOzI98bO0AyGr7nWAK3aSYDpToKBGr
	 xNa0qVTeg3wursfjN9PTkKOFfa/sAqLI/cK7XcS49aWKxOO9fMxLwu3PAYT53CWSvklAF
	 8xgIiTjFh1e4TYYSopDun0fRXuDTyROSLJw1RSPtLWUXpzEl0aiByFljFz3ec/xC1Mcxt
	 PYvjM9gMMuWKHIgKWnitRb8I49g4Z2NTzdYyQq0UiIoX59qg+DtNGeKx2jp0sEaA9Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jodbHW3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C712606A31D;
	Wed, 16 Dec 2026 17:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jodbHW3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A9B1F00936;
	Wed, 16 Dec 2026 17:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442687;
	bh=xynxlZeofcnO+TMmGtes64jRjD74u02aE0IyxhmsjW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jodbHW3KYOHU+AsjpQkQD/+nygVsCSVLK4y2a8SBnYfDlzxM31sQJGoNCOomxTcHx
	 xZaVjnRtlxmJLsk3SGK5rncOKn/7ioBXPGCE95WDnj65NkhSyDHagk1UpjTYPTyfxP
	 9Ws+TPmlgA3QsurTsjSNPSbp2ot9F5TlskzrmN60=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 126/631] drm/i915/guc: Reject unsolicited deregister-done G2H
Date: Wed, 16 Dec 2026 15:45:02 +0100
Message-ID: <20261216145257.437194825@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit a36b5f39809d551ff3443c1b49179f6090b1bb37 ]

intel_guc_deregister_done_process_msg() takes the ctx_id straight out of
the G2H payload, resolves it via g2h_context_lookup() and then calls
decr_outstanding_submission_g2h() unconditionally. Ensure that we are
expecting a DEREGISTER_DONE G2H for that context before changing
outstanding_submission state. Return EPROTO on error.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: b97060a99b01 ("drm/i915/guc: Update intel_gt_wait_for_idle to work with GuC")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Jesus Narvaez <jesus.narvaez@intel.com>
Link: https://patch.msgid.link/20260908232323.1220407-6-umesh.nerlige.ramappa@intel.com
(cherry picked from commit e83cb74fcf79862fb1034af8c6584ad407f01ed4)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index e61db18787945..46864f4914712 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -4678,6 +4678,18 @@ int intel_guc_deregister_done_process_msg(struct intel_guc *guc,
 	if (unlikely(!ce))
 		return -EPROTO;
 
+	/*
+	 * A deregister H2G is only ever sent for a context that has been put in
+	 * one of these two states first, so anything else means this G2H does
+	 * not correspond to an outstanding request of ours.
+	 */
+	if (unlikely(!context_wait_for_deregister_to_register(ce) &&
+		     !context_destroyed(ce))) {
+		guc_err(guc, "Unexpected deregister done, ctx_id %u sched_state 0x%x\n",
+			ctx_id, ce->guc_state.sched_state);
+		return -EPROTO;
+	}
+
 	trace_intel_context_deregister_done(ce);
 
 #ifdef CONFIG_DRM_I915_SELFTEST
-- 
2.53.0



