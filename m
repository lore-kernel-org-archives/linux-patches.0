Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438203;
	b=XsHudNUG9t5ARVPhRuDSpQ8D0DDlpWzjEcp57eRgW8bzMjKo65fNX+0YmRYUcjePxahU
	 9BpQbdfN+lMtbmBDouXlX3xIydT/vwYYzhF27KizxKNowKDxTmZLbr3kFrlMJoGxiNKE4
	 1gMBnbd59B0jwUVnwk1qk5LQ2wSvqjyTtSO9ebi7hBypZnmCraldZoI2NpnoRXYYTUdcL
	 inB5nEio4H6cQAVeKyin+DeClEh5wbNDTJKiK1QTf0Zgb9X64VBYY/v+sNTSRAXgv+Q/+
	 +BK7IyTShbuiDGDAE2Ts2fH6RXkDwFovgKVcg9k2HHWrII5yig5zCyrCufwSjnvVa8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCTBUKFycdOPhj5+baGRgPBUNkpHqeJv+tF4sZsOW/4=;
	b=p9Y6BV1bfHjXSTWGzRcvJmQbsK2U8gu2jYbY5KSylCoCWlgCmWszRUD/HgIwoGj5vD6o
	 77s9E6llfvD1TyFaJTLuud3JFtUstZqLFogDaEiOvh9Kig/3eD5ZzBHMiOrG0pB/NHOkJ
	 VmZozMM7UInvNZlFoxpyI54LLM6V1aDW43Jfvz2DRff2AFHBdfZMQ2LXn4EzCMaJyO7HA
	 Y/CsabN76W1Hl0I+v5EDCi9UgpDqiLI/Bj+l6TFljfSMxHq2vuqq6qa6zF5HJLQxCDAYZ
	 xmX0f2IWARrjT2l8rlkNBUXiFxRMG0Pux5LXUULxgXVVW/3AMPVsmXneIAhUSENFq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yESJtlHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6932B606A680;
	Wed, 16 Dec 2026 16:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yESJtlHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7D91F01565;
	Wed, 16 Dec 2026 16:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438203;
	bh=NCTBUKFycdOPhj5+baGRgPBUNkpHqeJv+tF4sZsOW/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yESJtlHNo2haMVsmsyp9mdco0UCUeFfC1zh9WjZBGzKT0hgs7ZMqlpA3fLZEIdjFB
	 JnaG5LqqxXlWsr/RnqDPEavLvcRoPpmau45T/VyRDGrIVObmplyeI7N0XVu7mfoYPk
	 hlFV2LkAn497FXCEGwjPbeWsVxR4ViFB/nJBeAb4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 258/986] accel/rocket: Fix the extra iommu_group_get call in rocket_job_handle_irq
Date: Wed, 16 Dec 2026 15:41:57 +0100
Message-ID: <20261216145335.573515350@linuxfoundation.org>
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

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

[ Upstream commit 5c4aeafcac8c46be7b08b86795baa64453eb68aa ]

The rocket attaches the IOMMU group in rocket_job_run() and detaches it
in rocket_job_handle_irq(). Calling  iommu_group_get() in
rocket_job_handle_irq() causes the reference count to increase
unexpectedly. And this causes rocket_core_fini() to fail to release the
IOMMU group, leading to a resource leak.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
[tomeu: Fixes points at the commit that added the call]
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260814022453.437-4-kernel@airkyi.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_job.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8a86d4b11ff37..0b4247dfceb9b 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -355,7 +355,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, iommu_group_get(core->dev));
+			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
-- 
2.53.0



