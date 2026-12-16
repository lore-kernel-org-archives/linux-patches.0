Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433865;
	b=Kk7m9xUTzz3SSPt92bqEyeHEi+GvmMx741mEnAsUe5kzIuoXSU9xRjWrRNdq7xcOGref
	 PCLjZmRG13NCJ/HUJEUZwqHM1ExOEj/nUPlrOUPuPam+jh1a1kiYU59jxUTcdAfelTh/s
	 Tf32XlRC2NEV00mAhr1aFOhdcFmnMWXujIwwRorQtRHvw+D4lR01VMoTqWl6NcIjwDmYS
	 JQ537HD0QXBqiilQi1+5pnNvHkjAdcTrSC6xMNg1Dzxbxy5gFE56bYU7GkklNO24RkCKe
	 PcSXTpsDuwQibqq00WziCSr49fiNP/z9OKEkeUYWktzQjSMgKcBV8X+woTS84fBtgTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aP9EaLR3rSmDfFTak1tDJKJisQmDqrx/E3FWmNJifdI=;
	b=1JeXiU9kLJ60vsQPMJMA10vIKf61GL+E8lzsrWzB//OpIhi9/w4TLrTIHom5x9To813d
	 tgg1LryND78g72bsLH+nolNBbq1wVO4Zk5dJ6ZxEsmQ2wPlCSr7KDCjPZTT5RuQGP5rCG
	 BNvnQZ3U1ETXcww14WaEoVpQxXX1zXOIUNyU7+SnyOSC7VqItejS364yN9K7kZI0H3Jzn
	 tJu9IA3cR6jxZY1npy0GsUiqAlxknCTuIw0MU46td571DAwjyu2rJR3fPpG1DfEMopQjt
	 xyEjhQwGR1rOMDFmm8kF8o+VP+kBFwjL47EJa2eIseYmkgVHsx3tzfYdh4xiCC/VJ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=onB3PMaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DB4606A321;
	Wed, 16 Dec 2026 15:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=onB3PMaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495B51F0156A;
	Wed, 16 Dec 2026 15:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433864;
	bh=aP9EaLR3rSmDfFTak1tDJKJisQmDqrx/E3FWmNJifdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=onB3PMaDELSS23yTowCPlebPdrO+bZ/WopBG7B+p3C7P5mHp37Y/1tXty9eX8YCbm
	 pKs9prxoVXzhEsjRU0aob7bJpE8FTXBRD1dkYApo70PvGS9VrIx6mh10BaDxfGXn0s
	 Yyk5nQzJWYeuI8PyS8hvIKhDFPSdv8UprdpJOYuA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Yang <fei.yang@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0348/1124] drm/xe/guc: Reset TLB invalidation state in submit fini
Date: Wed, 16 Dec 2026 15:41:29 +0100
Message-ID: <20261216145351.148038548@linuxfoundation.org>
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

[ Upstream commit 6ba5651b46864f38c0a58afce458744b565a31c7 ]

guc_submit_fini() stops the CT but does not complete pending TLB
invalidation fences. If an invalidation was sent right before the stop,
its done message from GuC is dropped and the fence only completes when
it times out, leaving its waiter stuck for several seconds.

We hit this while disabling VFs, where the VF removal was blocked until
the TLB invalidation fence timed out.

Let's reset the TLB invalidation state right after stopping the CT,
as is already done on GT reset.

Fixes: a6ab444a111a ("drm/xe: Forcefully tear down exec queues in GuC submit fini")
Reviewed-by: Fei Yang <fei.yang@intel.com>
Link: https://patch.msgid.link/20261106110620.2065903-1-piotr.piorkowski@intel.com
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
(cherry picked from commit c20678d43df7666c9493832a03677e735bbc374c)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 28f7eeb109f9d..6bbb7f8abbef7 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -43,6 +43,7 @@
 #include "xe_ring_ops_types.h"
 #include "xe_sched_job.h"
 #include "xe_sleep.h"
+#include "xe_tlb_inval.h"
 #include "xe_trace.h"
 #include "xe_uc_fw.h"
 #include "xe_vm.h"
@@ -260,6 +261,7 @@ static void guc_submit_fini(void *arg)
 
 	/* Forcefully kill any remaining exec queues */
 	xe_guc_ct_stop(&guc->ct);
+	xe_tlb_inval_reset(&guc_to_gt(guc)->tlb_inval);
 	guc_submit_reset_prepare(guc);
 	xe_guc_softreset(guc);
 	xe_guc_submit_stop(guc);
-- 
2.53.0



