Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382833;
	b=gMsfq9TpfjYhFQHS1WE7n3WTD1nH1l8lwYqr/rk90SpSQHQLPVk1BaNrdy9/ll28LBrX
	 KXTd89CWPmy7e8N2uf6Fibn+wWbq/5RnDNDyRNOQAQFhNiW1iyIyYqjaSXP5U4nIPAmuq
	 urxdYk7h83uik+X2LYX5RlYyK4Bt2owwQicb6SPdUCN+frBSkIgJ3c+mhgEyKjG3NjoiR
	 QsgMyXCAyUcl3f8+nm3046xHfIswADikJsVZ+lk36F+QzXNktJWVceJGvBZMscCGHNtz4
	 +8Ga9RqvrnXITaiKOU2jN8mIlycTv98wmPq621q46AGUjBmlck973qx3WAu3v6CwnTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SzAxC29TmSQqXZIOQ2wuMAVlbQplXdo+dtU76iaT34=;
	b=v9ZGt+XKA04WxuQPAzo5EIPzDsfjutdp7HLNlG8bWT5pv6OhtNT8fJ8/1IgUf+VMMgr/
	 ky7pnoJPxiEM6zqIV0mLlojC6KwE2vMuFi0B22163G1l76VBrR/DpQd6q4455T35vSAq2
	 F4wZ7/tAYfxsB1Sx3xH6zYQwQUtDbwV8kWuYXxOWKg1C2u/NajCecwMVpUAnR+x5RzZCO
	 k+n3vsSVENhRHCR8Y0mKGmvS7JCwkLz0u/kmNdBdyAdmYnd7dkmFML/paQbO2zHTWKNiq
	 V4NfCG+uViioi/Sm8/X+Tlh3/rUPOBmDfNLTSHy2wcxDbU46KyGf4O3EmejlFZLAk1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XGwyvHHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70790606A681;
	Fri,  4 Dec 2026 11:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XGwyvHHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78FEA1F00937;
	Fri,  4 Dec 2026 11:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382832;
	bh=/SzAxC29TmSQqXZIOQ2wuMAVlbQplXdo+dtU76iaT34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XGwyvHHTPP7tKfR7duiS63Oxep2oalH6KtVZCXs/WxHByirftG/WBlIsoYdX3HZA0
	 ZqQiA1r0sJbFVKUsAnQVSq+RLhuXMd1ENpZJRA+v4fXtS0N7Byudeq5e5MYFlOV1ZP
	 Hmik3+LM0qFRiG+YF1kAeE53wwx/EBGhozGH0Pak=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brajesh Gupta <brajesh.gupta@imgtec.com>,
	Alessio Belle <alessio.belle@imgtec.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 615/703] drm/imagination: Set scheduler timeout period higher than Firmware timeout
Date: Fri,  4 Dec 2026 19:08:34 +0900
Message-ID: <20261204100644.139389634@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Brajesh Gupta <brajesh.gupta@imgtec.com>

[ Upstream commit 2224d6642136767ec01d146d48ffc881b55b32f7 ]

Firmware schedules workloads on the GPU and tracks progress.
It is also responsible for detecting any lockup and triggering recovery.

Update the GPU scheduler timeout to a reasonably high value to avoid
premature timeout at the GPU scheduler end.

Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
Reviewed-by: Alessio Belle <alessio.belle@imgtec.com>
Link: https://patch.msgid.link/20260729-sched_timeout-v1-1-4adc801b1997@imgtec.com
Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/imagination/pvr_queue.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 7497bca2e7e83..6f61695c46fe4 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -15,6 +15,7 @@
 #include "pvr_rogue_fwif_client.h"
 
 #define MAX_DEADLINE_MS 30000
+#define SCHED_TIMEOUT_PERIOD (2 * MAX_DEADLINE_MS)
 
 #define CTX_COMPUTE_CCCB_SIZE_LOG2 15
 #define CTX_FRAG_CCCB_SIZE_LOG2 15
@@ -1251,7 +1252,7 @@ struct pvr_queue *pvr_queue_create(struct pvr_context *ctx,
 		.num_rqs = 1,
 		.credit_limit = 64 * 1024,
 		.hang_limit = 1,
-		.timeout = msecs_to_jiffies(500),
+		.timeout = msecs_to_jiffies(SCHED_TIMEOUT_PERIOD),
 		.timeout_wq = pvr_dev->sched_wq,
 		.name = "pvr-queue",
 		.dev = pvr_dev->base.dev,
-- 
2.53.0



