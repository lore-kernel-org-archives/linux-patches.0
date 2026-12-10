Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916093;
	b=SKeGU0Ylyco5eaNbYfsMp5fg9PQmBXJqiIiiGP+ysrCWg5XqrjKwScmVHylVpjgIrJud
	 wra28eUu/iZSaMc3POsxMRKDTY3t3icXg2McC4V+gtyDi/KGwOpkLHaFV8bGvD5TKHT65
	 UkT9SbIPdIk0TdiASagS/zY0Z00WnlkyagnT7Lnp4fFLaPKKTfY+WvhTgEZscik6EJav+
	 baL0f/6gO0miSbKCtG4KPmEiqLtTA8MpaqFyqDGAv/bzAyNeeUI1TV62dhRliX4BP1kQm
	 IpQyYaq/vWs+GWqP+mwWIUO98cqLa/hK7920jZJjHRn58V7HB+0D7I8Nu4qZ9f92kuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RsnzAYRrP3aIHu1SFXnctfTfmkdOZcIu0dU0a5SlqGU=;
	b=w4uinNbXL9KvnAMv8TqWOqf18y5MeBhukWARvluZhywc58HktLQDviUWt2QnkZyBCVh+
	 4sBQBIEWWu5ZadxKurDEtUvOVFjB2Bn80JDpbHUaxSX3ResQvE0N7ESkhE7qFCdV587Z2
	 xoTNXDxTjrVTfFNamkq7Gsn6O3QgYfhlmT0Iwrs7OQSWh5nuVWxfJKJgsfPS0SHzVDRG8
	 UoLJJdgMDZu4x8ec56fXQYULw+Kw5fIRGdyYD8CT56CKaTYmAXZ7XKoFvJyu1LMyJ6mZ/
	 G2feYXcinmMJ+GQ14sNErSCZE7mkew6rAZXk8ufhbh3ThlViOklRJoiImN5Tca5UUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xbCJD0uS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CB1606A31D;
	Thu, 10 Dec 2026 15:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xbCJD0uS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505011F0092B;
	Thu, 10 Dec 2026 15:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916092;
	bh=RsnzAYRrP3aIHu1SFXnctfTfmkdOZcIu0dU0a5SlqGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xbCJD0uSFsim8I7KS19XAN6RG7020M+rwV0VWR29nZ1rGgSSuYmtF47xVtaK1qAv6
	 CfO+XY8t+fSJI7W321zpJOeQLw+YynXG+kelPV1QGoYWe9xcNrzDPkCAqeuXLk9mTY
	 dDaEp196OyAqMbHgKRvN/8h9to0oWQUBxFaJrFqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 257/502] vduse: avoid infinite loop when no affinity CPU is online
Date: Thu, 10 Dec 2026 14:36:45 +0100
Message-ID: <20261210134030.018635327@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Replaced the unavailable cpumask_next_and_wrap() with a direct call to find_next_and_bit_wrap() starting at curr_cpu + 1. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/vdpa_user/vduse_dev.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index 2784d6025e5c8..b83dcdce76be2 100644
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
@@ -1125,14 +1126,11 @@ static void vduse_vq_update_effective_cpu(struct vduse_virtqueue *vq)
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
@@ -1313,10 +1311,12 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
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



