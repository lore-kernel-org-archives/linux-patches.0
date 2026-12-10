Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911066;
	b=ufZPaYF6i2nhOVeqjHfcaHADRLjvI/Cquh3IQoEU+h5EsI9iZKitq7MddZgq+ex76gRq
	 FgxwhmSXtfxBK68lDXujiNmiNdHdC6jzODuE6uJjlX74ir7+esAOj8jQl3+ceOV+bgaZA
	 Cx8F5+rbh0f1N6m/3M8KdvX1ZHte++QHZIDjk18fmZHVKQjwMSKNrbPmT6avDOc/3wCvi
	 nf6ptA7vRDuvAlwirAQuCZO7uDDSPe9GkdeYc8ON/LVy/pEkkfWza9gnjTJ7JROTNOFFd
	 r9QnflZg86mTb5uJH0YTRUzC8KWxjn9g2nmtzTzchJcdltqxwjZLu3CZGCTYVEdzmWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6TIe3wfhBkEPbNVETLIG4iNUpnZrb+VvRI120RNbOng=;
	b=nQoeJmKZR5fQmsl2dtd7Rr99wAf/WlkfTZuwcQQl7l2Vly2vBat2a7qt8JO5tNpJP26u
	 /4ny0P0FcOWxuytosmfPxLEQ4+GZk7vBZIWJZlEuEXAjSf7f6JGrTOLQskbxqigenNHyp
	 iAGupE1lD8d1QQM7/U3PbCsrx1nCLfTwOaw38gEyBR5yAz+WIHhoQAN3hLJaCb61OA44M
	 f7IC+e4II27sGpLjFyrh9AK+QJwtgU4cHDTJ1FpwP19rUIHDeU7PuSCutRBwGhyppWVgG
	 NtCtVt3nbh4UTdL9SW+5pN3qYbND/hkwhQYnD3G0GCLwnqZbqsAXY0NqgxycRxsjL4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wujs4Lcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0850A606A31A;
	Thu, 10 Dec 2026 13:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wujs4Lcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C96F1F0092B;
	Thu, 10 Dec 2026 13:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911065;
	bh=6TIe3wfhBkEPbNVETLIG4iNUpnZrb+VvRI120RNbOng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wujs4Lcql4QmPW6bzJCA2el8wOALB6GEXklINcLbzMzGWQcWwKLMRSLzlMY4TowFU
	 od0Gdfj/XzZYlyTi7wrW1PtZ1SD+wWpHtSWnxnUTh7+93tpQS+CbC5jeAiNL1epWzB
	 4qE5lakzXQwOcBNPfmyNjGsdVlyCXCtbes/WDhYc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 336/509] drm/xe/guc: Reject a duplicate deregister-done G2H
Date: Thu, 10 Dec 2026 14:38:03 +0100
Message-ID: <20261210134032.255910375@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit a8b342430e3529cb1773be45115a708213430517 ]

The registered bit is cleared by the first deregister-done, but the
guc_id is only freed once the deferred destroy work has run, so there is
a small window of time where a duplicate deregister can go through
before the guc id is freed. Add an additional check to block a duplicate
deregister.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Jesus Narvaez <jesus.narvaez@intel.com>
Link: https://patch.msgid.link/20260908231854.1218934-5-umesh.nerlige.ramappa@intel.com
(cherry picked from commit aa3a67aa98495200ef8ad5e765907954c7673f77)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index d8e5c746f27cb..28f7eeb109f9d 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3244,8 +3244,15 @@ int xe_guc_deregister_done_handler(struct xe_guc *guc, u32 *msg, u32 len)
 	if (unlikely(!q))
 		return -EPROTO;
 
-	if (!exec_queue_destroyed(q) || exec_queue_pending_disable(q) ||
-	    exec_queue_pending_enable(q) || exec_queue_enabled(q)) {
+	/*
+	 * The registered bit is cleared by the first deregister-done, but the
+	 * guc_id is only freed once the deferred destroy work has run, so the
+	 * lookup above still resolves in between. Checking it here makes a
+	 * duplicate notification an error rather than a second destroy.
+	 */
+	if (!exec_queue_registered(q) || !exec_queue_destroyed(q) ||
+	    exec_queue_pending_disable(q) || exec_queue_pending_enable(q) ||
+	    exec_queue_enabled(q)) {
 		xe_gt_err(guc_to_gt(guc),
 			  "DEREGISTER_DONE: Unexpected engine state 0x%04x, guc_id=%d",
 			  atomic_read(&q->guc->state), q->guc->id);
-- 
2.53.0



