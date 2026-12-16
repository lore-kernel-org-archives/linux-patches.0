Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433621;
	b=qI0APHYRgT/FgiJdKDNHT3YWstOJ6qdpuCVwWF7v2pmBu9WhmmaxS2ulSjt6mEq74Get
	 rlIrQdCpYoNJbFgr+XtFZF6na6ePKPvtkkpWqkXM1v/rFEPvprcDk9HSV5bhgccNx/EOr
	 uidZbJ/2gAbNndrgvQzrwCEownSqF43YsjcUfCdbOgx8il9rmwTDltq7rTp3vExS3LDHF
	 U12UcUZ4F9gwd0jz78XhQZwzYZ+FmqR6kOxFZ6szfIXoQJ2ZEKKS1jW1ZxvFkSZeYUxGG
	 IGwd41XTL5sj1yC+SfgHh6nzSHRRlhMO64ZVfyVBiagqEzWB4R+BBLDAjaYIQ6II8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZpqHhGCZvX2zZmLpssVNlkMpa6NXPr1Tm7M5/2a1Ysk=;
	b=xHymS/sbYKKnUnvKF7JPwNRHViPPJar96VIbmDYgPjNco+RLVhrTmcZGw3bp5QnVTd5/
	 kYP3VbkSv+E/qvjmpG4oj6EgPHOHEoc5UAC/MlxpAjGUMhhFvHP36ckxUx2JhE9ZWzKvw
	 VZ/5gVkzKsj9wOChlaWzKTMtGl3WwcBHnL+BzRHDwyh3nHygmdi5jMpNyIOWtus1gkzvt
	 A7425IOlLJUWWxRZjehUHvl8Y37JVgV+wPb8SSvCGijFZe5yYQy2gCiI4sNl9ki82jfQi
	 Ni0ehlE10x4oZkrsgTzuMl+MEVug4kEUJsdAU3vpb23EuGGnU4Zk6+rZKHHwkrQGzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeJKZsP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D810606A320;
	Wed, 16 Dec 2026 15:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeJKZsP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8BA1F00936;
	Wed, 16 Dec 2026 15:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433621;
	bh=ZpqHhGCZvX2zZmLpssVNlkMpa6NXPr1Tm7M5/2a1Ysk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LeJKZsP3p9dxKwt4eQBLNefruTufWYVXZ5qe/QyeAtUuOGOGfW7XcDI+sbXZJsNAK
	 tiQrm+0U14buWV7gk46zPd7E7DUGfb35l3j0d0oEkbFWKGZKxRu2zE3PqLbPZdLA86
	 4et1uwHYnTG7CLQRJkk7Mkq5ewkij2Y08h4CHaYg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0270/1124] accel/rocket: Fix the extra iommu_group_get call in rocket_job_handle_irq
Date: Wed, 16 Dec 2026 15:40:11 +0100
Message-ID: <20261216145349.226055033@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 278128b817a13..e1afc5ae2d61f 100644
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



