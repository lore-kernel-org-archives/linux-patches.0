Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914786;
	b=UJXBxt16kUlWSFBbIQePO7xhh+/NrbrMAAEB++rRk6Sm1qWaZOtRGk4yoa+7idWQHQLf
	 XemJnV4nT0a0GwM8AnDdsKbqIW7Auw9QD/pIqQ+J4FWnbsTDhhaG0xj45Gd1ZJhVFvF0Q
	 e9CI8ixPtnnlfS2/V3gtL0OeoDtWXxZ2mjGhvYbXW12BVKj9pIaPkrbc1LC4YpAqPDXhg
	 1mgw5twwnqh97MhkN/P/ihXpLTIkKkhvXxk43oK8KoXUw30C0tor0kjltbSBb4JhupEpG
	 hgcdFs6+Zk5SWJiNESbzjijcxu81wJ6Wfkm7v8O6DIADLzybM8BdRAw3y+QvhuGD5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6CAbLZT7cnirrJrlZopcLYy35us3055jD7Fdm9uTaA=;
	b=lcbVpWCyxZ/09/mVW6wH9Z5+tAauS59C6FWMLfJVCGyxPZf+uecjuJ0AE3RUiMLi5SAd
	 kEeFARNEbIa6hlK4bQ7m8UqkkHtVc1Bzk0we3BrFdO8o+nDF6f5/NZHoj2Jm554N0SrSd
	 L8/C4HLQitdnDq76VOCFNWzX0Se54XT6lis0PwJUO3rK7FQg0WKx/Y4XihWiCwSYnh5jO
	 3HXpgRNYnBouYqPqK3bgsj32H8mK6wE6TODAZ9zFL4W34TxrH0Q/8XqWbuvYp/SONx9F/
	 gkukfvna6xwpghFGfOhksY8WE/Q3d5mulp75SWxuG7ymBuqAWLF1ulW2KrC7cOZYDZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N29axyd5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE8060A382D;
	Thu, 10 Dec 2026 14:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N29axyd5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D693D1F00A14;
	Thu, 10 Dec 2026 14:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914786;
	bh=a6CAbLZT7cnirrJrlZopcLYy35us3055jD7Fdm9uTaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N29axyd5XSlwSx48R6DEqeu2+wHjkAAeRWSq8vbBV5wVnqUHpONpj7X4984HgEb5j
	 U4rkD7XoQMVxSnV17SjmKzWZkRQGmndD7XMX5eUdoRIl1O/OfkgyUhOiOSc4BsrWib
	 RkouuTCv96ZNmRrB4TQLmp7GD8U9XltvTmPWdpU8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 354/592] vduse: avoid infinite loop when no affinity CPU is online
Date: Thu, 10 Dec 2026 14:37:05 +0100
Message-ID: <20261210134041.349824687@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Jia Jia <physicalmtea@gmail.com>

[ Upstream commit cf0a5805d43236e308f14188f9737ddcf83fb53a ]

If all CPUs in vq->irq_affinity are offline, cpumask_next() walks to the
end of the mask, and the loop then resets the cursor to IRQ_UNBOUND and
restarts the scan. When VDUSE_VQ_INJECT_IRQ is issued, the intersection of
vq->irq_affinity and cpu_online_mask is empty, so the caller busy-loops in
kernel context on its current CPU (e.g. CPU2).

Replace the while loop in vduse_vq_update_effective_cpu() with
cpumask_next_and_wrap() to find the intersection of vq->irq_affinity and
cpu_online_mask in a single wrapped scan. If the intersection is empty, set
curr_cpu to IRQ_UNBOUND and let the existing unbound workqueue handle
injection, avoiding repeated rescans when all CPUs in the affinity are
offline. Use cpus_read_lock()/cpus_read_unlock() to keep the selected CPU
online.

Fixes: 28f6288eb63d ("vduse: Support set_vq_affinity callback")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260919083933.104437-1-physicalmtea@gmail.com>
[ sashal: Replaced the unavailable cpumask_next_and_wrap() with a direct call to find_next_and_bit_wrap(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/vdpa_user/vduse_dev.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index fa391515bab2f..c99c3e7012d8d 100644
--- a/drivers/vdpa/vdpa_user/vduse_dev.c
+++ b/drivers/vdpa/vdpa_user/vduse_dev.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/cdev.h>
 #include <linux/device.h>
+#include <linux/cpu.h>
 #include <linux/eventfd.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
@@ -1159,14 +1160,11 @@ static void vduse_vq_update_effective_cpu(struct vduse_virtqueue *vq)
 {
 	int curr_cpu = vq->irq_effective_cpu;
 
-	while (true) {
-		curr_cpu = cpumask_next(curr_cpu, &vq->irq_affinity);
-		if (cpu_online(curr_cpu))
-			break;
-
-		if (curr_cpu >= nr_cpu_ids)
-			curr_cpu = IRQ_UNBOUND;
-	}
+	curr_cpu = find_next_and_bit_wrap(cpumask_bits(&vq->irq_affinity),
+					  cpumask_bits(cpu_online_mask),
+					  small_cpumask_bits, curr_cpu + 1);
+	if (curr_cpu >= nr_cpu_ids)
+		curr_cpu = IRQ_UNBOUND;
 
 	vq->irq_effective_cpu = curr_cpu;
 }
@@ -1347,10 +1345,12 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 		ret = 0;
 		index = array_index_nospec(index, dev->vq_num);
 		if (!vduse_vq_signal_irqfd(dev->vqs[index])) {
+			cpus_read_lock();
 			vduse_vq_update_effective_cpu(dev->vqs[index]);
 			ret = vduse_dev_queue_irq_work(dev,
 						&dev->vqs[index]->inject,
 						dev->vqs[index]->irq_effective_cpu);
+			cpus_read_unlock();
 		}
 		break;
 	}
-- 
2.53.0



