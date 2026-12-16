Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433232;
	b=mdLrbgJmyU5Lhqz9i8nIJ9u4vdv6kYTF4SxVHj+jGWWG1vDge7bEuGJRQv3Bgx3bKimi
	 vqt2rogPsLD6TJvu9ulB3TGVajIQI0VX7NgViJFUMpWoU/ju1Z6o0fQAo4/WmSUMeYwEP
	 1m5hH5N0I6HsCyGMczLaw/LlbZnPwumBdEBXOgDOWOvLM725txCWnsLtNIGeEgeUgyz6X
	 X8Su8dPBVFyJnR8RIcR07zMjFKdzUa2wt1ewtehWkT/veFWKYfvS7slfFVarVg4phLKYK
	 izUPCW5cXLvzkpSflSRUWVlhgtoLur7AtJOy1EHORMqcastMt19sqwhXJd77RLwtAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mgvKHJGGiChunWgpCB7Ek8RmodN9vZ5EX+OOIlsgwTw=;
	b=y4k8xZp1d/RbxRBgBZ/iwG5ltBvotIXX0CQMtjLOMymZZNQUrv0/UVR77tMnaLmpw48+
	 NOyykL03SW4VZXHod/2ts6sgHzhgcvsw005gsmnO0g5z/+BF259+OYUavfXKB/ZovvbHK
	 eEEeXuZJM3a78B13bIX8sh/BpLIx9ayybLmpDOPgAuHTWx77jJhmA//NmH2tY6rC8aeTD
	 WeuJyrMJe0KmQ8+sqxdHYtbQ2RscnHsVhjUl3byV0lnXpbeJmHreSa06Wha4LMMK70CV/
	 CVEiFkMx6ez2DrbblK7RvxJxnO8+QOy0w/TycFsZMj2muPytp1V1C93w6wS18vVIHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cAm1jkOL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AED606A31D;
	Wed, 16 Dec 2026 15:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cAm1jkOL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6257C1F00936;
	Wed, 16 Dec 2026 15:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433231;
	bh=mgvKHJGGiChunWgpCB7Ek8RmodN9vZ5EX+OOIlsgwTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAm1jkOLoEPQ4Bo7q8KETPLRAjivtohHxglr5k2MsCZDOafRO6ko2JWyJhrrEqTAh
	 fNFWkn5sD5aU4oOWC3p3HOqnnWRuHu0NOsksnNDqlHIky8TLbZSujFOf0hBVUdR/vD
	 pDAVroBMrOzOTvQsmoYA3V4cIFWwppur98fBjZUg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0132/1124] drm/i915/guc: Reject unsolicited deregister-done G2H
Date: Wed, 16 Dec 2026 15:37:53 +0100
Message-ID: <20261216145345.903699796@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 04c2a356f0a83..6234ba4b69b03 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -5070,6 +5070,18 @@ int intel_guc_deregister_done_process_msg(struct intel_guc *guc,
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



