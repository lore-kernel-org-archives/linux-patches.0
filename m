Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433032;
	b=QJL1buBbRa9XFBfmGDOxHp7Y3jsfDcvf65UUTP1W4k2zEGgmyOKLA4dn+wGutAdqp5Pf
	 +uZ6TeFsIyo0hSRWgZn84YVfBy+9ypgmaMnBkd1kTmw4wkCbk+GmG83RGoaL9UXexLe0o
	 Qvt5oCnkiMtFVc7Os2bMcNWlwcniaIrFg8FdJA+sz0/Z4B8x3xTAB82B2BaQ2VTKhkpDF
	 9VN3MEAWhPHq5uzinCH8SU2Fwh7K9t2Hymtnd5euQHUfwoYY4yP7bJI1gSb0ta/GVVoPF
	 D7TUVgY51FVUtUAdhhxkjFd3QzwQ42u4Q5vmtePcEkldGWLrjD+F8bJdo2TnqPoy5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ixAo4Sqfy9Kewf+G0JX9NmYQAo7rwhOJF6uNx8MBlls=;
	b=E9tW5dqzjF2M/JdEBHG8gL5XNmXGoscz0poBPrSBi5uaCPJmPzgPFbJJxjtro89+kk2J
	 rWcU0AwmF5fR/4SoC2l/vTFHHSPX23tozBSHy5EoG3X7jw+gNAU5z7Hviqh6uIl7zkZCC
	 WJ3NGWDePMbV74buahjzc7mOilGSR/xtHjczAd5SR4mLgI4GYw880MdkJdOt/GAL45Yw2
	 Nhj3T18KWmX3yjvU7gAsu+V6KQVgRwp9legqRmdXV55f+ouvGlO25cXcuvOZeDraH9es+
	 nyjGQP+gNqrCppYyHDMDJnyR9y7VJm7J78EDLF63uDOXybq2bTLvJ6QIf3qvoFbu3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bBaBPXKn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951ED606A682;
	Wed, 16 Dec 2026 14:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bBaBPXKn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB58D1F01562;
	Wed, 16 Dec 2026 14:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433032;
	bh=ixAo4Sqfy9Kewf+G0JX9NmYQAo7rwhOJF6uNx8MBlls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bBaBPXKnB1ITdA9Ga+wdFmFarX6qELiSZVaPPKh7Hj/ZIqXdIK0OoxkgAgUAEuH71
	 zVCnYjzN6kfcvUKOiO3+yrfBr1IFK0rB+iMWixf/9VYflIuSp/FmpJsDB7yEwpqwlj
	 KgE4p/EcDqdTVlLPm1A180m/O9WAlTmoPRsPaiq4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pufan Jin <cyan2254650260@gmail.com>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0060/1124] drm/nouveau/intr: do not unmask hardware interrupts while unarmed
Date: Wed, 16 Dec 2026 15:36:41 +0100
Message-ID: <20261216145344.170459543@linuxfoundation.org>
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
index f31aca949e2c7..ff9f1c36f12a2 100644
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



