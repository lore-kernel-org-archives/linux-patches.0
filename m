Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438322;
	b=N69turKnvdZuEtaEgbEDaEjRaJdOmTR0spBrCeAnx/5vnbVFSUn/bnZCjo97N2kLILo5
	 cYUGunpQevb41V/4L4wsax1O3GrdUwVgRjkkCNaUzbVf6sv7X97wwQEUiAApVU88Bd6kf
	 UuHLoH+EXmf/8kfxD2M5ql6KWS576b2jEZazH6/VPDvZL+N4RmLUmQnMDbx6c6dk/iG3c
	 ziwo3G7G4ycyncf+s8Nljmy9nnITIQgCA9t48Q2lobfbVfrlNyP9Vsg7DEQX83OHhVgZq
	 V3GoLm9M4wQXauFfONFjK+xVKe90Db0CFtSIp2BLZufIfbZ5KpqU7Eh/amSZtHYQUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5bCfzqlj8jC+JCsSqlv62XpHxcHH+qE/W44X4YDMowk=;
	b=gOsWvDiPAQszoYMfcl3golprEKNhQ/XzeQo2sjLc1ZmaOc6GaZkL8odI3/X7hsbntRTs
	 018MZJlJb/J+DTVbNW6C8k0MgFfQh60gat+xqJm8UkFSGcPastl2Fw8zdMnir7sOCG9OJ
	 MdyvQX+M21s1tIImaUMyIWLb/hrAFQfNlm6H5mLn7j066a3LmHoChMSSgxbHt5VsKYOdS
	 otxtWvsPNES2wE6MgoMnxda8ASzwLwHJ+oozKI3CRO5CR0K18CITX5W9H/KN+E24Je0rl
	 9lIZV/lZpqNJPy2wH2GJsXGMkGfkWhi0V2AXKCR+NKli6g9wimGn4JENIi5fzw7Gz9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="IB6/wkTh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1565D606A322;
	Wed, 16 Dec 2026 16:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IB6/wkTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69A051F00936;
	Wed, 16 Dec 2026 16:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438321;
	bh=5bCfzqlj8jC+JCsSqlv62XpHxcHH+qE/W44X4YDMowk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IB6/wkTh/Ef0IJzb03/WL7zEneCUOFYyzfLjN0vsdDaaC+0J02684XJxbs85zK88d
	 NCZMBTXcfXMFerq0a/Gfl4Qvdley9mNLvNm7rgf4xcm1V9hDA+jbMfahpkwR1jQ2Oj
	 cKlYB88wtAcu8OURVPOT3UEmih3zctO7qL9XrlxA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Paunovic <royalnet026@gmail.com>,
	Triet Hoang <triet.hoang.dev@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 300/986] accel/rocket: Keep scheduler allocation in rocket_file_priv
Date: Wed, 16 Dec 2026 15:42:39 +0100
Message-ID: <20261216145336.508145343@linuxfoundation.org>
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

From: Triet Hoang <triet.hoang.dev@gmail.com>

[ Upstream commit 9bca2b5f1a4fa93ed628d47e66d1d8df86937131 ]

Keep the scheduler allocation in rocket_file_priv
and free it unconditionally in rocket_job_close().

This is to prevent a memory leak.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Suggested-by: Igor Paunovic <royalnet026@gmail.com>
Link: https://lore.kernel.org/all/20260817093009.22359-1-royalnet026@gmail.com/
Signed-off-by: Triet Hoang <triet.hoang.dev@gmail.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588, functional, incl. concurrent clients
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
[tomeu: Added Fixes, fixed prefix, rebased and extended commit message]
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260818041505.1579320-2-triet.hoang.dev@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_drv.h | 1 +
 drivers/accel/rocket/rocket_job.c | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 2754f46f17498..7069ececffc43 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -24,6 +24,7 @@ struct rocket_file_priv {
 
 	struct rocket_vm *vm;
 
+	struct drm_gpu_scheduler **scheds;
 	struct drm_sched_entity sched_entity;
 };
 
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 31caec1a23a77..090700869aa2e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -551,6 +551,8 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 				    rdev->num_cores, NULL);
 	if (WARN_ON(ret))
 		kfree(scheds);
+	else
+		rocket_priv->scheds = scheds;
 
 	return ret;
 }
@@ -559,7 +561,7 @@ void rocket_job_close(struct rocket_file_priv *rocket_priv)
 {
 	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
 
-	kfree(entity->sched_list);
+	kfree(rocket_priv->scheds);
 	drm_sched_entity_destroy(entity);
 }
 
-- 
2.53.0



