Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433642;
	b=MSpS5b+CULeOGjvf3vg2s8jkOjrVpnqi68k+0b+su5jg0N9pDAWMWUQXAh2+NY/ofgYy
	 owTYlWSrK6vra1L8vu8Gml2GbLzt1EWvhMep2xwIljjuOoLUmu8U9a9Q3Oaqby5B/L+Qs
	 MAlncwvVbBHB+Rb9bqVekoarDhmz5OkYbyd5LRGNHw7xS6btR8Byd7ubr3/CbtAltnRyv
	 wDEPfKBDPKYd5kuVFhTfJ6xx5oaxIQ9iof6f6YtXqbo5u9w6dWtP6Z73Bw/vhL6jJS2KR
	 Rh1/2IanQpqGmYmmWLp4Tl601PU+eV4ZcgKoEKkZ5QxcaOpS2TehCPpSYfTdIrYdlpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OEJEaBt+QpGLiFIuq9qOjnDnYupPVKeTk7SuCReP82A=;
	b=ml0hAksu5qUSNKeWU7+EycrTXK+51Pwpo8LjwtKSvosE3k8dCiJVJuHYFjZV/TIOmHww
	 0KT/3oV0jGVFYLRhP4XmyEKvbNX1EPd3nwIpkU5anb9rbY4ahl3IaoTAcV04hZpHd3uzS
	 cZmzeRkSTzFOE0PiJiSpvL7KhVq4IvoQCXTt8ONPFCq+pPg00TaDe0ivCpv19TectzCcI
	 bqUXaSAFfoIIu9vNWafYWUlDRZ298I9yyHpu+VFfPB+2obfa6xmFgRpjYAVEBJ5gTqQZp
	 PVBDTJf5YUD85TnzPIidlSSNZlqaG+W3W7XD+SAshyT2hMtR+/f1hK6Im6NdZXxSnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E5Eyng4R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A06606A31D;
	Wed, 16 Dec 2026 15:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E5Eyng4R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30791F01565;
	Wed, 16 Dec 2026 15:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433642;
	bh=OEJEaBt+QpGLiFIuq9qOjnDnYupPVKeTk7SuCReP82A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E5Eyng4R8favPcThGzJOZLr++TbhFM3KTNPG47Gryo9bMG2ErVbmpxIeWFPJ0jsn+
	 Inf3scKoXuKBH+vDa0YnP50Xpcn8/wKQycvicQ8JCtrjfxf5skLXXD71QtIglOeco5
	 Kt+h2aU7pxVGmxvXbHeBcNN2Vn/GzEZlwgKE0K38=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>
Subject: [PATCH 7.3 0276/1124] accel/rocket: let the core suspend after a reset
Date: Wed, 16 Dec 2026 15:40:17 +0100
Message-ID: <20261216145349.372114558@linuxfoundation.org>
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

[ Upstream commit 36161ff0c00fd52f725c14748ca54c83d86d1626 ]

The reset path drops the runtime PM reference with
pm_runtime_put_noidle(), which does not let the device suspend, so the
power domain is never switched off and on again.

Use pm_runtime_put_autosuspend() instead, so the reset path handles
runtime PM the same way as a normal job completion.

Also drop the runtime PM reference after rocket_core_reset(), so the NPU
core stays powered during the reset.

Link: https://lore.kernel.org/all/20260819073530.6087-1-royalnet026@gmail.com/
Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
[tomeu: dropped the outdated RK3576 rationale from above]
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/2afd051e37b8dd4f10e347a3537b0086973d554c.1794615323.git.gahing@gahingwoo.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_job.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 3b85d46692d00..46b5f02826704 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -375,6 +375,8 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 static void
 rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 {
+	bool put_job_ref;
+
 	if (!atomic_read(&core->reset.pending))
 		return;
 
@@ -393,11 +395,10 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	/*
 	 * Remaining interrupts have been handled, but we might still have
 	 * stuck jobs. Let's make sure the PM counters stay balanced by
-	 * manually calling pm_runtime_put_noidle().
+	 * dropping the job's reference once the core has been reset.
 	 */
 	scoped_guard(mutex, &core->job_lock) {
-		if (core->in_flight_job)
-			pm_runtime_put_noidle(core->dev);
+		put_job_ref = core->in_flight_job;
 
 		iommu_detach_group(NULL, core->iommu_group);
 
@@ -407,6 +408,9 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	/* Proceed with reset now. */
 	rocket_core_reset(core);
 
+	if (put_job_ref)
+		pm_runtime_put_autosuspend(core->dev);
+
 	/* NPU has been reset, we can clear the reset pending bit. */
 	atomic_set(&core->reset.pending, 0);
 
-- 
2.53.0



