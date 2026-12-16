Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444719;
	b=PBKuYTC9KuY/2s4fO/m7gNNXnq8hJafD0JXryvxDOotr62bVxFYwjcQiCsxfsNLJ8ENk
	 pdH5v0lYjvnTw0X3OoavUaSW6nz3lVJUQ9zAVkmo4YUZO1RunZoXxet9fRol0eRZCuc/K
	 0TDY0rvS3fHoepIO38HzxUhQfZ/vHTcnj/qIiWoVaUi2AD9rMHB3b9meNi1DEHAdTN2ke
	 RLF3j9DsXkg8fWVMNUAtWVkis0V3iZa+r+brVKRGIh2M39sgT1FxsFALyg+nTjcbzNTBR
	 JS5d3BORNHEOL745N/zx5f/cs2tGr6V/ibMF2ctTK65VEZ16UJuYyKXyZxkT/cFyVKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JegKp+/K9NCTpCi6/SFRER24HuujBfI9sny9nNj8XgM=;
	b=ZBv7SIL40SoUnQtsBOtMHvuqe89oJzJpdD90fjJWRNwO0arBTPQF3D53Fl9vX01D3P/i
	 h6wwIuTdJ2ib7uye0yyHW9i/ihDK13JJowtiEDsy+Ba7DTborMhs0xj1ayi2u7liSJQJ2
	 XL0WadQINSBPHlOPNr5ILGjDMtWfQ8ahlnr3HIsafI8zH5rW9UJ07Hz6m72KkquH2GrZ8
	 FrR9UlI20fRKg+XZHNUhRKa+ZBGl9z/Nsx1M4K08SIS0ROBSyHRra4zSH7KMT+Q+xQCj/
	 /Pj92jC45xjg5ssvyua1uyYj0VpOjkQJ19UahH13F/mgsymo5fq4cne2UGrKm/G5tHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="PnoxMNU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB962606A69B;
	Wed, 16 Dec 2026 18:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PnoxMNU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F7C1F00936;
	Wed, 16 Dec 2026 18:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444719;
	bh=JegKp+/K9NCTpCi6/SFRER24HuujBfI9sny9nNj8XgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PnoxMNU/Z8F3UQh/ERr8DkMz7HnVdURr479RXfKuPFSwDNGGptsPQ6nX9jsJW19tC
	 UhLqGA1lGG8C453+h4rMkp1qc6EanGD9ovglZhCXjyLhC6MYIhOYw0XJNiO5pBam/o
	 i5rB/kg+gIAOOgkoMj85Qt8TcQMLq2VaojifJQXI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 168/540] nvme-pci: shut down the controller if disabling the HMB fails on suspend
Date: Wed, 16 Dec 2026 15:47:05 +0100
Message-ID: <20261216145250.783765381@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 88339211c0798..5a7822d1c9c1e 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3421,6 +3421,14 @@ static int nvme_suspend(struct device *dev)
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



