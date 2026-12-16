Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433635;
	b=XyQ1TjSmvWV55r3GqDNFfpMAwJCfMq4FUR5WzcNzW6fbvQg/T6cqupt/tFTQzcarKYHP
	 lpWA3n0rlAm4lYYnT2SZzC06rmdd4KBMtrCXOBLanCC1xq152aUX0fCnTSZP1uAVGt5Dh
	 UDhhADkJ8ozqRlu+yKUIBFciKwRbqMkrXAHZgWJSLPCwymbtZLPlCeCzTukIttz086OAA
	 Xr/yQfQ/0J48srXO8n/ByfUr21yII9SZze7O+nqOEeG47dwCTWBR1AppFDub0zEHN9JG9
	 yf36EuC/9IxJ0x5cOBavTW31H6VaA3a+DL2iYLi+V3kYc/kBLa2muwQkrosKeaodNEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tCr+JvqhShPFaXUSgG/vHd1MWhNlRodPbKQdiRkE0sU=;
	b=ZWuWDdy3U6ojZgIBwDGJc0zRLmmWebc9JjE5db6HM8SfSGt0kcDtS3wCyQ5sunl5NQOR
	 DsTosImfoPCLDXl6Reoct9jNKVUQWjWwDAI7iDz4lTSfsM2GKPz0uYCDAiKAGnuG2EpKt
	 q7sD/dI3Jh+CzFHKFRKeXKF3sNrZ1JBVSOpgECvm1fL7zV2K9W9X0wAF63PF7X/6eLNtE
	 gTUyAvxxjDPNkZQ57c9WINqtfm8WoIjlXwefjIwBz9HL6OnwY+eheNstFkr6L4QEnUyHg
	 j/TZ5FH87E8Gfd2dn5mbm5SK5+4rQwliNZrsV+ZkMuHeDyY38WemBL9L5I95STA/lkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S7h66HKS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D90606A31D;
	Wed, 16 Dec 2026 15:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S7h66HKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840BD1F00936;
	Wed, 16 Dec 2026 15:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433635;
	bh=tCr+JvqhShPFaXUSgG/vHd1MWhNlRodPbKQdiRkE0sU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S7h66HKSjzDzhSd0UJOLj+AbNbA8w06nge6uYzZUbKHQv+QvrJ56A92kjagUQO1yD
	 C+qB/7m3DviIa8XhYGLQzISmgs8e3jEgMFzBQz9P+ymjY6vF4qERcRxNJMVekjJ9nH
	 BMAi64LAGDuqrjD9TMhjsEkTB6pfXorzZMR0hSFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>
Subject: [PATCH 7.3 0274/1124] accel/rocket: wait for a running IRQ handler before resetting a core
Date: Wed, 16 Dec 2026 15:40:15 +0100
Message-ID: <20261216145349.323617559@linuxfoundation.org>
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

From: Jiaxing Hu <gahing@gahingwoo.com>

[ Upstream commit dce0eba182f2e18c5b5312d6ca18eb23dce73531 ]

drm_sched_stop() does not wait for a threaded IRQ handler that is already
running, so call synchronize_irq() after it to make sure the handler has
finished before the reset.

Before synchronize_irq(), mask the interrupt and clear the raw status, so
that the NPU core cannot report a completion afterwards.

Do this under job_lock, because the submit path sets the interrupt mask
under the same lock.

Only touch these registers when the device is powered: check with
pm_runtime_get_if_active(), so that a register access with the power
domain off cannot raise an SError.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Suggested-by: Igor Paunovic <royalnet026@gmail.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588, three cores, induced reset, JOB_TIMEOUT_MS=2
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
[tomeu: added Fixes]
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/18667b2afdcaae217fa1038f5348ab23ed756bdc.1794615323.git.gahing@gahingwoo.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_job.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 542cd080f91bb..3b85d46692d00 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -380,6 +380,16 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 
 	drm_sched_stop(&core->sched, bad);
 
+	scoped_guard(mutex, &core->job_lock) {
+		if (pm_runtime_get_if_active(core->dev) > 0) {
+			rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
+			rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
+			pm_runtime_put_autosuspend(core->dev);
+		}
+	}
+
+	synchronize_irq(core->irq);
+
 	/*
 	 * Remaining interrupts have been handled, but we might still have
 	 * stuck jobs. Let's make sure the PM counters stay balanced by
-- 
2.53.0



