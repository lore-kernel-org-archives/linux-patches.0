Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914502;
	b=kZQr5M40KkZH9PVsQfBFoj8N6iGvm1FeC1nrRgY1Xyv9dbXhVucHloAiqMczO3KpJtQY
	 Z+KjOpz38qb8yAph5RQ6IPBwDdhZ3ctKSG4pe8xMCh+E7P9qXwg2QglDdR1tJsz8UqsrQ
	 9Mzsk1GKZoXnCOhLecmQFEj9VrDIefsK3Qx/5d8ap5K3JUQYfC+kb1KqEfi6/d1mtOUvb
	 XF50x/2CQCpjTvCSmJufS33Ctm2C4bweMTXCv5FQ9MN5oysTb+bDXvrhTFHX3vCxpGFH7
	 61/hWspeD7DVQJVmfOnpKU5z/28U/1DCins/8gcDPC8nlJtN9MyiEJPJT6QzupuUOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6v6cugZxnOSqjDxy1kAJtwlU3NX1hphOe/62XTZ3NY0=;
	b=UJl92QSODr6mpPdNu79OEkVrb9qqUpQYTVyUWXv7CDs3y5+UJ/ppncfMxVEoNCmh8B/w
	 LwU1BbrHlFhsV10siHHTcybZLdfGPlFjncdvmvSRsHiF9t70bUZGufR+LTyBcd4XQR5hb
	 oYBaasxwhyvqztYh5I/rwWBOJCVqSyWkNaYGrslqiJL07Bs2WXEnw9EduZmJcQFxY6vPT
	 bG+kKgWHoljBzNYLkgAnWAoR9FT9MeMIZ0XIt12z9VODfV+gscFzahylou5F2z+ai3ioC
	 sTOD61QuFiSlqOomq/iIEpVpHLSrylXZjG9KrNmjUb4pKp7/JmfDZPwIt1s+G1aO2yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H+2qVyXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BAE606A31A;
	Thu, 10 Dec 2026 14:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H+2qVyXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77CE61F00936;
	Thu, 10 Dec 2026 14:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914501;
	bh=6v6cugZxnOSqjDxy1kAJtwlU3NX1hphOe/62XTZ3NY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H+2qVyXVvSrlrUN0hAzdcLx7CsDQMkCTozc/GU3c3ixPyrGpr7jgUWf6ke9X2YI2d
	 GAeYWe3fPtAldXSfCxpjMWlb8vhy7YLg8L6sgpeLwxO2y7lKQ92uCdWs8UMzjXF2aP
	 P2bWkWBhFtT4E1JsfITqdrldD4grvSqwnrdRYJJA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 290/592] drm/xe/guc: Reject a duplicate deregister-done G2H
Date: Thu, 10 Dec 2026 14:36:01 +0100
Message-ID: <20261210134039.800280517@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index ed95176b0e1e8..d93db036cf765 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1992,8 +1992,15 @@ int xe_guc_deregister_done_handler(struct xe_guc *guc, u32 *msg, u32 len)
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



