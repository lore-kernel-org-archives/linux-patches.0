Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433488;
	b=wYsFyWaivc7XV6l4VINDD7lI/CEmIWrqCNe9OcXUszuDjd23S7w8rl8qq+mzXMl3uCy3
	 Eq59lTYT9zCnJHPRdOC6gbcRuL4BOqOjCg/C5rOU+ruzkahFg1exuhzSlFukjJszjNQl3
	 Cp7xcQ9sAw9/Xg4GzCyVkcRSsvhqCKL+2Ag1QEZvk6SfNoDSFHhz9OAEMgWANBANf08Og
	 d+kuROi+Ky1f6zfrwfTzkYiABEIIQfgvNR50ZonqhpBi08Cum8oAl77vv10Fjb800c1rF
	 vFPMzdo0z2YsVLN9h5rm/7MKwxWb3N0Y/7GCK//D69mznQoC86FhuvpXeQ7mriXzHQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KIw1rVlD6jjkO1Do75T5E+568vxJmK4iY40vIUtLI6o=;
	b=pBtegfo6UsBgE0mnt/4YvFnkusXTDMZyUckg1f+zISk+puN10izmq7aAAIQqqobeGSKK
	 Qk5uIWBgLCM4stwCtOHYi++ZPoBgv7C7Kbbxe0/qNH8lWee5SZ+mVVsxESr6k+ypWhJxU
	 ojW7lyeUdMEQjZnkJiVFVUna6/pZdlVUNXymYMFRSFFn58GS5AhLiUeJRh6Riq3c3viRp
	 DU8WZ4/3wbQKOATbsNnRdExw3d7nO30CY/dqNJt/Q+FO4jTVPCmqCxprFTO3vcW8Wstah
	 BEVm9KF69JEf9GEDH7hIKCSIJzZEjt4rsL3jT1CkhVOsOZdr6UDmxGbl3ISob4FMHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WDBsx4Vb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F4F606A31D;
	Wed, 16 Dec 2026 15:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WDBsx4Vb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CD5F1F00936;
	Wed, 16 Dec 2026 15:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433487;
	bh=KIw1rVlD6jjkO1Do75T5E+568vxJmK4iY40vIUtLI6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WDBsx4Vb9tUdLRBwkR5FAXSwIBiFvSNHy3wqLVKAM4lWSXijdT02FDF0rM2Y0voVF
	 YWpqYD2I8fH2LniLqO7JVoyx9hYUPifFXk8gbptrBKXqYs9Pftky2fA0uKTFTqVJ27
	 1hZ8KjBKPU/xS6EfN7BADvqhgGRn6hDXxDuwLHtI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0222/1124] nvme-pci: shut down the controller if disabling the HMB fails on suspend
Date: Wed, 16 Dec 2026 15:39:23 +0100
Message-ID: <20261216145348.068175640@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit 82dd68297483afdc3be48e9d77f2dc4adb7a6941 ]

nvme_suspend() disables the host memory buffer before it moves the
controller to a non-operational power state, as host memory access may
not work in a system suspend state. It only treats a negative return
from nvme_set_host_mem() as a failure, though. If the controller fails
the Set Features command with an NVMe status, the HMB stays enabled and
the controller is suspended with it in use.

On resume, nvme_setup_host_mem() then tries to enable the buffer again.
If the controller rejects that, the buffer is freed while the controller
can still access it, and the reset that nvme_resume() falls back to is
not scheduled, as the controller is still LIVE.

Handle a positive status like the power state change below does: shut
the controller down, so that it no longer accesses the buffer and is
reset on resume.

Fixes: e5ad96f388b7 ("nvme-pci: disable hmb on idle suspend")
Assisted-by: LLM
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index b7f73d011faac..d5bf31573f7c6 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4001,6 +4001,14 @@ static int nvme_suspend(struct device *dev)
 		ret = nvme_set_host_mem(ndev, 0);
 		if (ret < 0)
 			goto unfreeze;
+		if (ret) {
+			/*
+			 * The controller may still access the HMB. Shut it
+			 * down instead, which forces a reset on resume.
+			 */
+			ret = nvme_disable_prepare_reset(ndev, true);
+			goto unfreeze;
+		}
 	}
 
 	ret = nvme_get_power_state(ctrl, &ndev->last_ps);
-- 
2.53.0



