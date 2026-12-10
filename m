Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916988;
	b=NL31Nwdf0Do5UiTtfalLzziZEiJeoy10lGKQTgNX1rCrgyUpJ4RsLhMWXESQ2O5YuOq6
	 qJGoGqHH3wIYoove30b2ocpPvffVGmefWGUzZw6+lVWiOCVKnCrrKVxS6uWMjs9DCVLKj
	 oCV+UgQwcyExAvOWYFq7opPcHSnhIJfN/pEcuwCp1ZuobQoa/eXgQVj4yGbOSLUmJKubA
	 rH540OMA8KDIeNDdPf5+p5Rn/v2rMa1Eet97FA0NsJ1gveybo80+ADNM6doiZnuJCd04J
	 i32bvKTUA/lIP4lyURDWgEguDGD0CqCj1gt5uVJUSSmZGtD95XyumVbTW3rI8hBIgUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GP3nE3kpIQW4L/sxKDeCRu/oMyzy00bSULNZX2fXHv8=;
	b=cf2b3DagqFp4U4HXDKT29tEurqJKZf48H8Gu3SRd0xp9QLYZM+phaHwgH84RjmMz0C5/
	 37R0B6Zcp5pr4BRVtVBxde7pxCuYGMTHZPlywJwXx687T0WUDWBqRE822MCSzJoOaBdvb
	 PcMrloPhISmiIY8Zpa3aAyT1+E8oZMC1Ix8ZvK/RCy59rM4mQUeyO354KN6ih4u6nQxMC
	 KQuOa9mdtJKdU/lulKVP1jjglZWn8nCL//iwrfUhf+ZULdSo13wVHgLSopEehoARP7tT+
	 8T+za6ZvD/cbOop3DWjM1fWEMgcgCj/vy+SFW0fs3vDHthGy209Ko4yKs8tCNLYV58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=seGv0SNa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6FC606A31D;
	Thu, 10 Dec 2026 15:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=seGv0SNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704841F0092B;
	Thu, 10 Dec 2026 15:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916988;
	bh=GP3nE3kpIQW4L/sxKDeCRu/oMyzy00bSULNZX2fXHv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=seGv0SNaKY8fxFVucP6+RY2JFZ/Km8EIJ1W3wwanH5AMzAKLASdotuyuYcJjtsz6h
	 XuPI5D2eCfVkpuHhOKUP6DOx1M2fxxRKUh62CE1c9xrALFAcPydFoP0wDJ3yZtIk4r
	 2n2AfisxKyoVWnH4/Fm4bbvdZgVaQ/AdJ34DCkF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yingjie Wang <1075151112@qq.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 071/443] nvme: avoid wrapping admin_timeout and io_timeout
Date: Thu, 10 Dec 2026 14:34:34 +0100
Message-ID: <20261210134021.829447096@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yingjie Wang <1075151112@qq.com>

[ Upstream commit 4a5aeebf1a00360bcc53c9e29fcd8d47aefa4c1d ]

NVME_ADMIN_TIMEOUT and NVME_IO_TIMEOUT multiply the admin_timeout and
io_timeout module parameters by HZ in unsigned int arithmetic, and
nvme_fw_act_work() does the same through secs_to_jiffies(). The parameters
accept any unsigned int, so values above UINT_MAX / HZ wrap. With HZ=1000,
io_timeout=4294968 becomes 704 jiffies, and a controller created afterwards
times out I/O after 0.7 seconds instead of about 49.7 days. On 32-bit
systems, results above MAX_JIFFY_OFFSET are also unsafe relative delays and
can be treated as already expired.

These large values are used in practice. AWS documents
nvme_core.io_timeout=4294967295 for EBS volumes and says Amazon Linux uses
it by default. With HZ=1000, the current code happens to wrap this setting
to 4294966296 jiffies, which still behaves as a long timeout on 64-bit
systems.

Add nvme_timeout_to_jiffies(), which caps the seconds value so that the
result fits the u32 timeout fields and stays within MAX_JIFFY_OFFSET for
32-bit timers, and use it for both macros and for the firmware
activation wait. On 64-bit kernels every timeout that did not wrap is
unchanged. Larger values saturate instead of being rejected so that the
documented setting keeps a long timeout.

Fixes: 8ae4e4477d8f ("nvme: update timeout module parameter type")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <1075151112@qq.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ sashal: nvme_fw_act_work() in this tree has msecs_to_jiffies(admin_timeout * 1000) where upstream has secs_to_jiffies(admin_timeout), because nvme's conversion to secs_to_jiffies() (6cf828d2fbeb) is not here; it is replaced with NVME_ADMIN_TIMEOUT the same way. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c |  3 +--
 drivers/nvme/host/nvme.h | 13 +++++++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 2188472be3ac2..8243c82955796 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4888,8 +4888,7 @@ static void nvme_fw_act_work(struct work_struct *work)
 		fw_act_timeout = jiffies +
 				msecs_to_jiffies(ctrl->mtfa * 100);
 	else
-		fw_act_timeout = jiffies +
-				msecs_to_jiffies(admin_timeout * 1000);
+		fw_act_timeout = jiffies + NVME_ADMIN_TIMEOUT;
 
 	nvme_stop_queues(ctrl);
 	while (nvme_ctrl_pp_status(ctrl)) {
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 338f98b45c893..06d0d587194ae 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -19,11 +19,20 @@
 
 #include <trace/events/block.h>
 
+/* Seconds to jiffies, capped for the u32 timeouts and timer delays */
+static inline unsigned int nvme_timeout_to_jiffies(unsigned int timeout)
+{
+	unsigned long max_secs;
+
+	max_secs = min_t(unsigned long, UINT_MAX, MAX_JIFFY_OFFSET) / HZ;
+	return min_t(unsigned long, timeout, max_secs) * HZ;
+}
+
 extern unsigned int nvme_io_timeout;
-#define NVME_IO_TIMEOUT	(nvme_io_timeout * HZ)
+#define NVME_IO_TIMEOUT	nvme_timeout_to_jiffies(nvme_io_timeout)
 
 extern unsigned int admin_timeout;
-#define NVME_ADMIN_TIMEOUT	(admin_timeout * HZ)
+#define NVME_ADMIN_TIMEOUT	nvme_timeout_to_jiffies(admin_timeout)
 
 #define NVME_DEFAULT_KATO	5
 
-- 
2.53.0



