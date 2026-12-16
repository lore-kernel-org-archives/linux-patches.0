Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440708;
	b=zf0kAH88WeMV10vT07PcFquhHwvmYyjZdaJmDBzhi0scMe/GVKxxLaRJFA0qv4Zr6RtT
	 ihDeGIUHZkvN1MVSmBDT5nl1XOEWllsYNHOZRwBcByULUJkiHmfUR2xwYYevT1BkedZzt
	 XVtb0MhmIi8oCorx4dQMKpF1+NW417z+XEiGN8tEbgW3itlpFw2JWCKPv/1eZH/L1NLad
	 xirxEron5cyBsQDuZi/d/AWjLVVI26aRnCI5LJebsTLKuNT4I3wmtlSBPKHFziE7wSRPT
	 6moEvyoSwA21Erni1gLXaYziVjG2oXXHow5N8rjnEnTmxBv8F31D1vC5JIDuXtkILSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C7sGEaEeyYP5AzKROxn5MQKFTF+ZxgcXDoJj6icY444=;
	b=5AnJeHpMpZzgVgaBcqU9MdXUILVtirWFy4wKZ5pZn/K10v1IiKur3n65NwZxnNQ+f/95
	 Fw11umwgh3NXTSYCcCwOwYST0snzl+fzzXjy7YmwLAPCGrbp4ibi3XUTNczWPRGAkn3Bh
	 aRmaPyVpLObRwpRLcBPyDxEAlFox4mwimLRIks1x7m+VfOcTjmVYAzBwxXeJIedptyhHW
	 pYjRf6ytggHvoZpjZiFcpC1k1S0MVe3ZkBV4FY0ElnRdiW54K9FDTuG0eKNWBD2oA2yPp
	 uf+sOQcY0Xs0Zvxttk7nwQd7AGdRNbinMQWBVLwNcEaQo2aEEga2BvKwAyIJInhrTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=asrKwlYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2C1606A31D;
	Wed, 16 Dec 2026 17:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=asrKwlYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8D51F01565;
	Wed, 16 Dec 2026 17:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440707;
	bh=C7sGEaEeyYP5AzKROxn5MQKFTF+ZxgcXDoJj6icY444=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=asrKwlYn2PI9z//wGbmluGC33oPB3alrXDyTtunCVoByoJOBPOZ0u5KmfLpN8gxcY
	 f+9Q3N5fAajP8o0K6jpMUE1+8aWNG/ikLlcJOjJRlfAI5VtW72Saf4CYF8WFFCqOag
	 1vMYKAUaTk/le/2nGbXbqHUcc/mPHwoPq4dVaZNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 164/747] drm/i915/guc: Reject unsolicited deregister-done G2H
Date: Wed, 16 Dec 2026 15:43:54 +0100
Message-ID: <20261216145310.109354264@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 46b428fcc72b9..1817c7ba2ef53 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -5067,6 +5067,18 @@ int intel_guc_deregister_done_process_msg(struct intel_guc *guc,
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



