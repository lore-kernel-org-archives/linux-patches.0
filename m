Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910681;
	b=CLCUpZQ7zQMlnVF8LuMaaLLh3WBJGrCBaV7PwHtgkBipm3lf3WB39hN1m0dbzKWkjoMC
	 q7zJgDM8pCq5OGFJe5Dw+5aN1/ZsJ4XUT5Om5lDMq2OqGgv9Tc0QvvvvMzXPsc3g2LOrt
	 hXHY2ywIE5yV9BOwrNEXNMqFBy/ZUbZG7UKbSas57BLhKUt7ovmLyDJzBuDABe9+SngtJ
	 1DWtb2m26Zg/Z53VeOHulqfZ/zaIfud+7JDd3wwpqEt1KPHbFnzIpMVc1CbpRoFs2F/G0
	 fCrVWi8sc3Zs9XwvOXqT4JxmTlU6CUkS2S7gW3+0g8WaA/SunL8efmuFftWQJlbK+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qULsc9pqggzKd+vfa8tUma4pVOJdwHXM4WC5/hnENqM=;
	b=jNBj57oinbkZk7eQAylBvatr9nOoNYiAN1Q8y/eXnkEo38lZEiunKfg+78BQDerd1q05
	 BJvlSXVfhF9sPcaB2OQUZx4TPBAENNI4M4Y296yKy8nbEpx7Vaa1SbHRGt8BNx972h4fa
	 NqLc1xbC6zcZYSp6S+JP+1GN/5GoV/O++k7FwgVaERR/5V2K6hdXpiuG9VlM4c+Akcn6p
	 S3xZKly4UX8AerzrVNTzid83/Lt+mnd1u4OrRoVWZ4hXuLbAQCIz8vhC3kMoHDEbndfHW
	 uAX1Ic4cY9anb6CzeEKGTHJBDh0u1qq+jZoujE02hiqfPp0i5yEE3Dd0LXdTUiBEfOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JBxV61sa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1493F606A327;
	Thu, 10 Dec 2026 13:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JBxV61sa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3CA1F00936;
	Thu, 10 Dec 2026 13:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910680;
	bh=qULsc9pqggzKd+vfa8tUma4pVOJdwHXM4WC5/hnENqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBxV61saB9WuMtD0Nskq96Up/dtSkPJ3cjjW9vodTIe/LWzY9HLKDn9vs0IeCknnD
	 bkkq2+yEfTg57vRQG3mHImW3dLN5It7eFBmK9tewlt9683iPikdGWxsbbvgqeS5K7O
	 81xcLqPGOyDug8kaDW3g4M10H2t4hZUPPQSGlVhA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 160/509] virtio-mem: only mark the device ready in kdump mode with vmcore support
Date: Thu, 10 Dec 2026 14:35:07 +0100
Message-ID: <20261210134027.604201801@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit d2fd2fa64ed41fd752973fed1013e26e3d196f34 ]

virtio_mem_init_kdump() marks the device DRIVER_OK before it checks for
CONFIG_PROC_VMCORE. Without vmcore support it then fails with -EBUSY,
and virtio_mem_probe() deletes the virtqueue on that error path without
resetting the device first. The device is left with DRIVER_OK set and a
queue that points at freed memory. Nothing has been queued at that
point, so the device has nothing to process, but the driver should not
leave a device it is giving up on marked ready.

Before commit a9403425b3cf ("virtio-mem: mark device ready before
registering callbacks in kdump mode"), virtio_mem_probe() called
virtio_device_ready() only after virtio_mem_init() had succeeded, so this
path never exposed a ready device.

Move virtio_device_ready() into the CONFIG_PROC_VMCORE branch, right
before the vmcore callbacks that need it are registered, so the -EBUSY
path never sets DRIVER_OK.

Fixes: a9403425b3cf ("virtio-mem: mark device ready before registering callbacks in kdump mode")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261102203518.436327-2-oss.patchbox@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/virtio/virtio_mem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index e18dd736f2ece..b28d2da7d5b61 100644
--- a/drivers/virtio/virtio_mem.c
+++ b/drivers/virtio/virtio_mem.c
@@ -2817,9 +2817,9 @@ static int virtio_mem_vmcore_get_device_ram(struct vmcore_cb *cb,
 
 static int virtio_mem_init_kdump(struct virtio_mem *vm)
 {
+#ifdef CONFIG_PROC_VMCORE
 	/* We must be prepared to receive a callback immediately. */
 	virtio_device_ready(vm->vdev);
-#ifdef CONFIG_PROC_VMCORE
 	dev_info(&vm->vdev->dev, "memory hot(un)plug disabled in kdump kernel\n");
 	vm->vmcore_cb.pfn_is_ram = virtio_mem_vmcore_pfn_is_ram;
 #ifdef CONFIG_PROC_VMCORE_DEVICE_RAM
-- 
2.53.0



