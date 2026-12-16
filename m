Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442587;
	b=av4RGPZ4bRJt1kzinRYa1UwBfrhQTLgHVOvbDIaHCcF2AaZtQs14eSyrYcTwF+RI7aVa
	 uPFcNKvFQswryjZt99uT6z1iyre+RbsuQEeEFpjMkv3bE6pnQNf81el+ruioTeP3kXJOu
	 IjQ/fjFYW2O/+Ky9Ujy0QjpvgYufVF55hHeC27vsXpfa8NdIqN3AmyINGQyutb7VeIxyK
	 ZEM8XmuVKNsx/wkU2DpENgeMLheVFd5p1rrDI23cmHc05T2NM07qzo/R8VnbUu22Y49qf
	 wRlRaBg+NbZxIT6g+hzxo5kFybfAXx/vYp1nTWO2H8WZqhnMcV7NfobRT/z913eohQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xmi8VWoFOuuyKGTE9iKdD/YGDWIse4o4m3BSQaoUd5U=;
	b=yxxg3k1W6rO/idqZcwwHbNjzXUh5+ZlcwGp/E6SnXcgwaJ45zaJoBszc9RTLEaG9vZ3C
	 V+T4lZMAQ+hxO9fa2CMHqYln25ESXk2pkOJbOxh/s90QqU459TNZDxSNcTUFMvUkPcSNS
	 2X3pe+bHDhLqLBFBwW8lRaO532qYbEa7hvA6Shle3SIAUMYteh6EufS3b2QbEZ5IgufwD
	 1E3KvUZhKM2MixIV+IgZy8oB3pCQrg1cVlt+r86yf5RZqNWD21VipWHLm32g7BM74xIds
	 ElEsjoESQ0gBfV6mQFCoIMo0b4piYlDuaQcKYFfZHSNfuDonzyVFk5GucnJ7lx36rQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="XUIZna/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3CF606A31D;
	Wed, 16 Dec 2026 17:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XUIZna/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F83B1F00936;
	Wed, 16 Dec 2026 17:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442587;
	bh=xmi8VWoFOuuyKGTE9iKdD/YGDWIse4o4m3BSQaoUd5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XUIZna/M42zSFqi70kDjjtNs8UHq7aj7wVOrl8t/ZvvmLpX1HfC+ZpC/P86cOiWn7
	 XN0cdH/W9nbwnJyn2lqMc06bbYAxgYg1owu8Tujc4iIvdv6VsQloojuUjyQkcgSJWj
	 hVw8avDEyl2hdgG2qRl+aSWXNU2z6DdhgGeD8hNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pufan Jin <cyan2254650260@gmail.com>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 090/631] drm/nouveau/intr: do not unmask hardware interrupts while unarmed
Date: Wed, 16 Dec 2026 15:44:26 +0100
Message-ID: <20261216145256.467138244@linuxfoundation.org>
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

From: Pufan Jin <cyan2254650260@gmail.com>

[ Upstream commit d6c1a1ed42c251662be6091edf7960210facbfba ]

During device initialization in nvkm_device_init(), nvkm_intr_rearm()
iterates through legacy subdevices and calls nvkm_intr_subdev_add(),
which calls nvkm_inth_allow() -> nvkm_intr_allow_locked().

nvkm_intr_allow_locked() directly writes to the hardware interrupt
allow registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask
the subdevice's interrupt in hardware, and nvkm_inth_allow() then
restores CPU interrupts via spin_unlock_irqrestore().

However, at this point, device->intr.armed is still false because arming
is performed only at the end of nvkm_intr_rearm(). On platforms where
the GPU interrupt is level-triggered and directly wired to an interrupt
controller (such as Tegra GP10B using GIC SPI 70), any pending interrupt
assertion immediately triggers the top-level interrupt handler
nvkm_intr().

In nvkm_intr(), because device->intr.armed is false, the handler bails
out early and returns IRQ_NONE without reading or clearing the interrupt:

    spin_lock(&device->intr.lock);
    if (!device->intr.armed)
        goto done_unlock;

Because the level-triggered line remains continuously asserted, this
causes an immediate interrupt storm, leading the kernel to disable
the IRQ line with "nobody cared":

    irq 142: nobody cared (try booting with the "irqpoll" option)
    handlers:
    [<...>] nvkm_intr [nouveau]
    Disabling IRQ #142

Fix this by only writing to the hardware allow/block registers in
nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
device->intr.armed is true. While unarmed, only the software interest
mask (intr->mask) is updated, and nvkm_intr_rearm() will later program
and unmask the accumulated mask under spin_lock_irq() when arming the
device.

Fixes: 3ebd64aa3c4f ("drm/nouveau/intr: support multiple trees, and explicit interfaces")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
Link: https://patch.msgid.link/20261204113358.191974-1-cyan2254650260@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/nouveau/nvkm/core/intr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
index 36a747f0039e3..905ca05d6dcda 100644
--- a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
+++ b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
@@ -91,7 +91,7 @@ static void
 nvkm_intr_allow_locked(struct nvkm_intr *intr, int leaf, u32 mask)
 {
 	intr->mask[leaf] |= mask;
-	if (intr->func->allow) {
+	if (intr->subdev->device->intr.armed && intr->func->allow) {
 		if (intr->func->reset)
 			intr->func->reset(intr, leaf, mask);
 		intr->func->allow(intr, leaf, mask);
@@ -120,7 +120,7 @@ static void
 nvkm_intr_block_locked(struct nvkm_intr *intr, int leaf, u32 mask)
 {
 	intr->mask[leaf] &= ~mask;
-	if (intr->func->block)
+	if (intr->subdev->device->intr.armed && intr->func->block)
 		intr->func->block(intr, leaf, mask);
 }
 
-- 
2.53.0



