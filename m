Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442593;
	b=Y7mZh0k7z5Md3S2cjjfmB1OL75QPcVg8+xp7cVT9LNUARmwplELC/Osl3b56AkHaZBlt
	 wFPGhst2BvqWmRHjm18uO6InTMQXbcdlM2ZTJrQ5tocyOV8TcmALgXY2hCHdL3SdZloOt
	 ydvfRyzeuaZEIPjFqIzbfFjiT02PDkMb694F61PO3TCFu+fFEjZQsR/din+RmVw3bzFtr
	 b2EN7mWwgW5mAy4nBvlUr1ShVbTIMWXJLfMwZIp848TFnaGpmHJu0wShQAypS2PoJjqGr
	 Szkj6h7QlRheaitEUbQXZfQWSu5xEh0AUann/iO/Evh+sohjQh8ttPwZmSFpLp/D/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A0o18YB6YN9Q5tk/UhOj05PmS2RR+KBx52EtzqB0tv4=;
	b=KNHSg2xJCc2aJJPWZXzGyj5955Jk0ohZDFOaGda3n7zXUJZJsSKMdNAvK2T8XL1SONvN
	 CBHoaLOd1SuYPd16drC3K7HWluUarZYH7LUsXeVwhoOPBKR+XnIN7PIK3h1B55/dI85cx
	 SmZDysRFcsQmI93kgRlULbB/6KV3dh4nkd7vk5a8SKGBGLLp0RqG9Ca4WLnlhTeW+7ocq
	 6lm9ykDguamphNN0NPso3r1jSvRhj0F7lrscZzD9orB/LcxVA9u5FYCYy5VWC1DFRt9ij
	 bUBwT37kQaZF2LtB1p+Ab5GPfoHIZnKgNDoIbEqmONl/r23dUmZF1dJtv6moUe5uXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SURLNhas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5838C606A31D;
	Wed, 16 Dec 2026 17:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SURLNhas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8BA31F01562;
	Wed, 16 Dec 2026 17:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442593;
	bh=A0o18YB6YN9Q5tk/UhOj05PmS2RR+KBx52EtzqB0tv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SURLNhasXwCbcHJz6/zJ3QUGKydqc4oHZOMMira84El4+/M6FIeLwB6TEW4ApKjkE
	 h95DKLOlfP2PvSiks5V4q5AGl/aGgjjIySlrZ+yvAbaBdYQb9pqz7vCvvDNSds2AWX
	 Q2YmqPsLp/E/rQaiEBdLg8zeHhGzbmrOiOGU+jxs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Risto Pajula <or.pajula@gmail.com>,
	Youssef Mahmoud <youssefma255681@gmail.com>,
	Kush Chandak <kushc451@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 092/631] drm/nouveau/fifo: use global nonstall event on legacy FIFO
Date: Wed, 16 Dec 2026 15:44:28 +0100
Message-ID: <20261216145256.535850502@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 04140e0110beb..37630ac360aea 100644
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



