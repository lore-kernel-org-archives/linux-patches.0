Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912031;
	b=iDNTpsJUkqY2bSI4N1cOcde6marjI5qF3M+DsKM9DoedOrIxISN9sp8TkKoOiPzcYRBi
	 6ZzJIhmoSinvKoyTMLEXuYx9dnythjoIho618+FBr50JYVOZNKi8NaJ9OlBo493pYroNz
	 f+ZkjZgdDKSnlzOdGM/NUItuhHVwTl6JLdm00Dt37X1bwQBcJTUVm2IVJuxHKIirv6adQ
	 ksdjyNZfIROAfuhv6sVppi8ZZDy4cf4cXUzYq025bluaCivqGUOnINDxD4DBTzUtoC2Hu
	 pYvKzVhIkiiEsnVmKMwpaZMj2JkU+cOKc7g8kPuLzAekOu8I2BDFD0k8kPtMc36+B7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmGuBGZH4b2nkeSqJNtQPAe5AVtJVXvpqPmMIUSOF4w=;
	b=TLNylHILpme0rHO85c9qxEQ/9gmzrUq2nEgayQblD6FYVvC5iHRA7X/K4me31qYO5ZRP
	 ekIdWbQzo1h2Aq6pcM/AIJ21MO84Rh+D1caswBXPvwSOxxVIoEzIos7HHPaiUqn9pPXfs
	 zq3uXKe1oc1LDtIqzUtAOr0cyPMBrHgfMTlGRiVoXdXr04AlOfXm/kJ0AVX9+94Xq/BBC
	 Vy/FcN+UJHsrnRWtE6e4BimO6UcPgynesst/SYdhM00mZv+S355082htLWRuC3KPBhu2i
	 mCio3Cz8RerItHjWgB2H+XocUfi5BQUsN178aIgZbin/3f62YptRG1OX8EczZntRYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=koG+WhIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25570606A327;
	Thu, 10 Dec 2026 14:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=koG+WhIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A35B1F0092B;
	Thu, 10 Dec 2026 14:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912031;
	bh=TmGuBGZH4b2nkeSqJNtQPAe5AVtJVXvpqPmMIUSOF4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=koG+WhINbPUgwExaCSLoMezcIr8nxxd6EjyfBR5yqcVPyeADmafT8e0AldMx5sdA9
	 sY1R5VYtjbIAW4fBlJUBc+UX92K4XGaX2dJVDhczsAtdD3MAZagsXZyk08TFwaxVeZ
	 qMOl1YhiRO1D2ccPG1pnpOLX4ktRoO4GFiL0WNiI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 143/588] virtio-mem: only mark the device ready in kdump mode with vmcore support
Date: Thu, 10 Dec 2026 14:33:35 +0100
Message-ID: <20261210134035.766164555@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 1688ecd69a044..13754d76682ce 100644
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



