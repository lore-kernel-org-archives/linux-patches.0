Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436868;
	b=VkWKxmm4YVuqrgqBFEFU0wukGV7PbrvNmS01j8eRy94GyGxI2kXhUwK08l/g/PckDjnD
	 PRgUXrXjXGx9KYaFjFdbki0XQYe8uzA8nx5V96DjUZpktDBFaCtpxhedCK15vkRW6oxvK
	 n8rslFKDWD4nZY/DThFpztidKjcSdMcktnTKWV7+vjch4a/7EuOGUeKf2u5Z8UmZDRrLS
	 BTzDB6QYJ1NXnaClSbFyRuj+Qf90dkdBsvIkOAXsbLM6ygRIvOjJD/4wmnLZeYpcvgIgE
	 UUkW+QB1S/3XbNogLjbmr8myQGp0RM4Iy0+3pM5awJCnK5SSatgC6c2yF+9AX1Lk18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fJhGnONTiiSSmyVyeaBAbRMv7Q5PzwkjjrXvi0THT+w=;
	b=DmLMK3ZyCb8gLi+qq1CntMoRwyvj7jXThh6IWt3Pf6uqmEAf9sW04SrxuM8K2W+6FRTb
	 NlQqv5cC7mIyczMQqlPb5o0jTXIdjOWwjuR7EeuYK5zhUt2L/PRREchjzogNZY2BxSZTc
	 KMUAb2JZRGJKNqf/gXd15GNc38fa58V+3482bG42S+vIgGiYRkunBNQZden0KPMBzHRKo
	 eOL8wrUqcx3lAP2KfHQ9XepnhpjfYC9LPTLAy3oQxnzpjxB1Zw2sD7az0PS+lZkfPtwWx
	 UaiMHxR1LJxLrSLFa+vGLfDIuXaCJj4xZoXXWWx8bRMkchVNR3ns/dsI2NO0KcsrFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OkUl08my;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2569606A33C;
	Wed, 16 Dec 2026 16:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OkUl08my
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2749D1F00936;
	Wed, 16 Dec 2026 16:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436867;
	bh=fJhGnONTiiSSmyVyeaBAbRMv7Q5PzwkjjrXvi0THT+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OkUl08myqkmAo73/afIp+XX6E92z8jVwUFPyhzmF79ViLBH6sXOHyL6RMmcI857gU
	 Cc0s1aGvaUN+Y7GQvLsKRnjrf/uwLazkHgp5QzQADgVa4XrkG2ITGYEzXe5whDeEZv
	 C/Z4qL/A84Ut6PGuEbrRhjT3txCwPP7LyHGCdP2I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Risto Pajula <or.pajula@gmail.com>,
	Youssef Mahmoud <youssefma255681@gmail.com>,
	Kush Chandak <kushc451@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 086/986] drm/nouveau/fifo: use global nonstall event on legacy FIFO
Date: Wed, 16 Dec 2026 15:39:05 +0100
Message-ID: <20261216145331.725296672@linuxfoundation.org>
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
index c978b97e10c64..d51c5741c94ca 100644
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



