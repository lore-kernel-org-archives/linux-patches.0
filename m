Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438214;
	b=xbQCzoYMGFFk6axUiKOTAniebY4HQSV9wCXKWaGk/cTs0u077J3Lw44W5RomJI3E6xCr
	 NemkvRlxtJBARMLSWeXZuuLsEfe2KTy3lo+NbEkLWjNY9KGmXAgfmBGw1h3U3Q5AETUxV
	 k22/lKxUAx97D4DnZPYcu4Wap0p+GTTglEjjaVJJTGJzzPBQY2D5AgLAkM9LVKj3mlJbD
	 vv2s1O/LuxX4+BXoTsRWYPRbBz3+RnVcPTR21o9Tnx9zdDXDLU23bv1YyaNtgg60iIRQk
	 6h9aqTiC9H2wHIFrymCLFQ7Y5QhLcyUmFaEQTULJDeVnwcV2LtBdGHizNUmDCKEdKhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EL9RRC+isZ3yxkBNxqzYr8ZNXkS2dzmmaxWxk4hICzI=;
	b=EKm6EqXGS41m/R/ScPRoce6sNakdPFWKMHN4JhiOfWY5WrhZfdwbkxQHSv8peKjQXLWj
	 4HyXRrAiTtgoxbIZ5qjrG9sY1uVHUas93dRq+ZKuCWL1Xe49l0jzL2PMjRexoe/m3gHcY
	 r9ukpuAu26b7oMHl8YcT+KShyDLi11lWK7Dy5WyFCKK4SWSjVuYWy8sTObAYLeuDavQWV
	 /VpqlOAI1PoQ7EYqbPa/DQR96iE8HrV5nhZ+IB2i9YB3j3DGpZSZQuvmeizwoFskNjoM0
	 Y7MaIBZ1EAbYDXXMX8tbKbTa+hcJKsR0seYON/GKPMDOolnT8+g/9hMzspIXT1VNiRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WQbV3q7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9085F606A324;
	Wed, 16 Dec 2026 16:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WQbV3q7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E541B1F00936;
	Wed, 16 Dec 2026 16:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438214;
	bh=EL9RRC+isZ3yxkBNxqzYr8ZNXkS2dzmmaxWxk4hICzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WQbV3q7MBW/l2fk+5Gkg+njfJBNOpywwIz1vfJh7SLSxoCu/n68s0dyErK1nCVIXb
	 L2QEytzhUj56eL6VvUsQH5CzvjQOJkqX/p3Jl0yd6FkqMgWC935AFLCXUWFh3EgQ+r
	 zLGnxbl9qE7PC9zoBs0RoCXaMau3TnoUhYEBqj7U=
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
Subject: [PATCH 6.18 262/986] accel/rocket: wait for a running IRQ handler before resetting a core
Date: Wed, 16 Dec 2026 15:42:01 +0100
Message-ID: <20261216145335.663493342@linuxfoundation.org>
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
index 249429f4d5e27..32c88b58e8e8a 100644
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



