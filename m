Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384170;
	b=UcEIKJE270TqWQfAeEVZtjuyna4yFx7/H4sGcEdekmLsiEjU01+f5FNnv/BMJbx+eB+5
	 A45O/7OrRZ52Uc+bg86MyfRJ7cuSlq9kszvpfMvE9IaG7kwHwcdDpGz95za5Jce1BQB1u
	 IIT10aiejqTGE6YOKyIPJDXk+68Lfu59nIyZp9TyH1/BExJPG6thZO6d2qY2bPV6EfHwl
	 4yaEXAkjPc4ci8JKf3LfMG5Dd1cIiiQGI989znxOrWcN1xvTg5ITd2EB1hrKekI4bHtXo
	 3oYNZuhniIRokFFVb/kWau2QBu+VpSvLaFqkn8jutnzzGnGMygoj9Ju15svttyp29RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ur0qEjYGS+GpGFvfU3hSzF75jpk6ga4N93NVCA5lp98=;
	b=aVa0emVH/9qvPMTzM+GqmoUr51EkrPC1FlqBrvxCDx6q47p9NM0t3iMh9n2vWxbot43R
	 yqH/iyDv3LgGBnljJSzQezdO9zVRHjAiYccwMebNe1/cS5mEVJUk7awh5INEkzrHn97nk
	 iGZZgNrZG9nzwuECIz22ObH57vIzUXj8Uk/CIyiitZ5guNHjcUn7cV3XCMcPKO+eG73Ks
	 ok46beuAxZwZQLDZNs4Afi47YIkeaax+lwzwtEsurykbhJBvxrJxfYGF7/u7KybyJBPcv
	 LqNkiRiW1wUWJFUzmPRGRr5x+Vmipi6lTF8qTgX+95FUCRM7RIGdYtuj/CBq+n8FpIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TlLhdMGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413A1606A322;
	Fri,  4 Dec 2026 11:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TlLhdMGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896101F000CE;
	Fri,  4 Dec 2026 11:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384169;
	bh=Ur0qEjYGS+GpGFvfU3hSzF75jpk6ga4N93NVCA5lp98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TlLhdMGvcORXt3oQ2DVanIGMe3e6KQ0esH8kh8n9im5SMs+BmNLAWU7CacacIWmy1
	 iaaBf9l9KYVbXVGJL9WDn7wjVJEB/8ajHXhlflF+0DbSRUFvbCvtrlpDQqCqExfBy8
	 1sNrIQfSORaIG8Ms6Pb+YYcHLpItqueOpUlmzRLc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brajesh Gupta <brajesh.gupta@imgtec.com>,
	Alessio Belle <alessio.belle@imgtec.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 526/555] drm/imagination: Set scheduler timeout period higher than Firmware timeout
Date: Fri,  4 Dec 2026 19:09:29 +0900
Message-ID: <20261204100628.779932125@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index b660b85b58fdd..346e9dd7ec5bc 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -15,6 +15,7 @@
 #include "pvr_rogue_fwif_client.h"
 
 #define MAX_DEADLINE_MS 30000
+#define SCHED_TIMEOUT_PERIOD (2 * MAX_DEADLINE_MS)
 
 #define CTX_COMPUTE_CCCB_SIZE_LOG2 15
 #define CTX_FRAG_CCCB_SIZE_LOG2 15
@@ -1246,7 +1247,7 @@ struct pvr_queue *pvr_queue_create(struct pvr_context *ctx,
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



