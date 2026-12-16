Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440574;
	b=rdoj8wTT5XYV5XXqpI575fKDHkGZwUKQu5pNdE0obo18E9QG5Yr04QJ/wdS0emChdf4n
	 mJv6AB/zJL1kQvf/5cZL+1KKIMHh/Ebpy/Pgg+wI8NlbtQ121EjqG06zTsKLV4iqYQWe/
	 to3+CUi2HMsBebiRMEiAcbNYFJ9OhD2EJrX/yNI4BBeSKbuG4R+Tnp1b/bX9vnGz6Ktas
	 sqzoyuBCXoAZMYzDvyscpCglVzuhE+n7yVTjqWwyMAB/nC/KnYn+DMMZ5XKHT7PUNBXpM
	 6C3U1VX8hNl1sixV9BH9pTMwYzRQ5BIyQwjJfjzl9ZIvnnS8iAcP7yQfhKYWwv/qGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sZrOB2tHpHxpBsxUdbV5eN4TogmBJnChcY0fUnOWAsA=;
	b=2rgbKiXW3qleiXa9G1IkT9tBtKKf847666yrwcerlEbO7OEF6g7t42Bu34tBZzOnfdRL
	 Q1aMnuzpLlte2t2WnZHTeYgRRDZamR66RtmU2/xjnbUiwDzFPweo1BueAEyyQy+MIO7j6
	 WZkhgJrKVq7LMF4hPAvsLPJcqFe4NpbX+S/D/b6JjbIflwCBEEFGWSv/yIxcNof/Fz7x1
	 WaW0Mavbzuzmyn7sTC19PrmO+ppAc0nbRQyQJ3Cf9Y40bAFvw2wvptrReMe+HhtYJf2R3
	 4bpew895KKq0ABCvTTKn2Rh9smmmPBkM8C25DyD3BDAKcGD5to5y3rJ6/6z+EdmCesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=139+SJj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F3F606A322;
	Wed, 16 Dec 2026 17:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=139+SJj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31781F01562;
	Wed, 16 Dec 2026 17:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440574;
	bh=sZrOB2tHpHxpBsxUdbV5eN4TogmBJnChcY0fUnOWAsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=139+SJj82jUdKTSRfgsNIFdY5WBQMXJNfZtzcknZy7/NhgpPiLGePXMDAAGYP/hez
	 5CiWviAs2trq15lvHYxkzwwIr5I+7nNkpgigQ0dLFvDVmbmkvnM7MQmdtSybgxVxeT
	 yJtxoNAkVjButDlwue6uzbUbGyTRWmbDut0h3i4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Risto Pajula <or.pajula@gmail.com>,
	Youssef Mahmoud <youssefma255681@gmail.com>,
	Kush Chandak <kushc451@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 117/747] drm/nouveau/fifo: use global nonstall event on legacy FIFO
Date: Wed, 16 Dec 2026 15:43:07 +0100
Message-ID: <20261216145308.817921708@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 9e56bcc166ed5..24724240b6bde 100644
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



