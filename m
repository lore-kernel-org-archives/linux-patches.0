Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433043;
	b=CYuz+r6DJRlOKQGRqOE1mEMoqqRhBuVlXEpY7TuBc540yy1SVYl2iI+Iby2NVmWWHhHs
	 FdH9M7rmZTtY054C2GQ6pZXrExXh6/+p65hNs9O0Sfl0ykE1vq2HZRkHigfugSvt0KHtR
	 d5CAqzlQqQItlGUt1N5Q23QK/5yP2ahAb4TKbVTEqYL+3iU8QS24ksP1Jds5JTUhvO6YL
	 6sGL4kfz/VmjqdJ4FEfNZ4o7/scCqZlGj8HHWUHiHGYSAoBseKKVvX+OvE6JeQFB7ppim
	 sROrj2JOJ9XxVUX31bPoYNYeAiUdygZImA11WlEU655wpGAaDWA5An7vS2ryUagW1WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FuIEMqOAdutT5dSWIQ9x3oJSuKZSxTfwihr749nSFUo=;
	b=IHpRssJgpXvAMykC7F7NegH1OO2YhHt4U41VBuDTgcwamCDugzdjeeWi3KPg5UO+sieh
	 VPUiDAzS7aJsGWtNz1tB26l7nL7iotE87BmsotSN0rvmFJpbXbHvsN40Q6FylQh1Q8VgF
	 uX4cb7jezX1eTFLMZmD4Tp5QmYIEEpFd+S1hdHWfuKFSDgIUXeGSlglxzhwJ2C2o4jEBX
	 NIPVQDKwWc94eJF8sfvYFqhFzhq90JI+PDBaMzRQNdqhr7pqMhYf2IAc5roi/evGILjIc
	 DwYZypRyeaWFRzLNpeNg0qcBDL28hoXLzBvbWLfArMR9R63NvKh+imPgVVmWHgkCrIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEyNr6Gb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11D4606A31D;
	Wed, 16 Dec 2026 14:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BEyNr6Gb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1259E1F00936;
	Wed, 16 Dec 2026 14:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433043;
	bh=FuIEMqOAdutT5dSWIQ9x3oJSuKZSxTfwihr749nSFUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BEyNr6Gbhe/HK8P2vRvgMHFCZluOTkw7qsxywl0XWoVYg5PdecxkdcvbB6AGLEPZB
	 ZS5tR6hi7TU+dZNpRgX8s1bm8hgh+joA7iipxqFPwAUSPRCfBKZZsPsKZSI21Xo/Dd
	 T8rZ2SlS3aGYTAfrMzHFhlNh1zNcerC1WnFK3b78=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Risto Pajula <or.pajula@gmail.com>,
	Youssef Mahmoud <youssefma255681@gmail.com>,
	Kush Chandak <kushc451@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0063/1124] drm/nouveau/fifo: use global nonstall event on legacy FIFO
Date: Wed, 16 Dec 2026 15:36:44 +0100
Message-ID: <20261216145344.237351872@linuxfoundation.org>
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

From: Risto Pajula <or.pajula@gmail.com>

[ Upstream commit 45eaf328e2e7459c44f3eadd52ebc627c61f7f5e ]

The per-runlist nonstall interrupt handling change made channel
nonstall event registration use the runlist ID instead of the global
event index 0.

Legacy FIFO implementations do not provide a nonstall constructor.
They have a single global nonstall event, and their interrupt handlers
signal event index 0. Registering channel events using runl->id can
therefore leave fence completion waiting for an event that is never
signalled.

Use the runlist ID when per-runlist nonstall interrupts have been
constructed, and keep using event index 0 for legacy FIFO
implementations.

Fixes: 55e1a5996085 ("drm/nouveau/fifo/ga100-: add per-runlist nonstall intr handling")
Signed-off-by: Risto Pajula <or.pajula@gmail.com>
Tested-by: Youssef Mahmoud <youssefma255681@gmail.com>
Tested-by: Kush Chandak <kushc451@gmail.com>
Link: https://patch.msgid.link/20260913201225.5975-3-or.pajula@gmail.com
[ Fix code indentation. - Danilo ]
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c
index d6a87cec21503..a6eec47e32e83 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c
@@ -52,7 +52,8 @@ nvkm_uchan_uevent(struct nvkm_object *object, void *argv, u32 argc, struct nvkm_
 
 	switch (args->v0.type) {
 	case NVIF_CHAN_EVENT_V0_NON_STALL_INTR:
-		return nvkm_uevent_add(uevent, &runl->fifo->nonstall.event, runl->id,
+		return nvkm_uevent_add(uevent, &runl->fifo->nonstall.event,
+				       runl->fifo->func->nonstall_ctor ? runl->id : 0,
 				       NVKM_FIFO_NONSTALL_EVENT, NULL);
 	case NVIF_CHAN_EVENT_V0_KILLED:
 		return nvkm_uevent_add(uevent, &runl->chid->event, chan->id,
-- 
2.53.0



