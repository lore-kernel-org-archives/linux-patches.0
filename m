Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442846;
	b=iwMXal4LQN58KSJY2/banswHtXVGq5r/SEEQsfGUD7QE1pSgs5DKeDHWdAzNGtlbfI4c
	 gjB+d3ku0cSQGOWe4ezlLM+APvVkTirAkoxeAsk2kgfewMIDoSfb8BVa8VjrtaW17uyFc
	 T1ApnWo30xnLQc615YHLbyEd8aPgWRFxAh+H46dzuwjryq3Yf3kFWcw1P20WV5Pr6cU9l
	 ny3jCgSc1LNDDOo9ZX9eIK9NswG7IdkbU7T5WmNtcEdstcxQG6oDreuolVKRRGq/6ZL27
	 qNl+KJBdMR0Y4hN74Ah4oVojcJYZRz0pJFNy88UzXr9mHSGrP+2qN8tJ8u8byHUbt0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nlJvCQ9pxuwog548CWGYz71x186KgbFCztcEt24Dr9E=;
	b=uItn0dvSdyVRah68vJj9+2bxf2woUP1s0Al1MYsoUrU9F8DoHwpkaME+jfwFeUGmUxHw
	 1F15Ph3LwLshIc3nNL/qOSWkg72qPtXUVW1mOMvcTC1oixKtUAht+vAP/zVphoRpyrn0y
	 2XbSfLwuw8iAHX2ci0pJ3dG9ro5TCsnoRwAzGqDvL8u7s6neN0rxrpulyIRlp13grZgLA
	 YEb77TxOo7Se/OZfbf02iM+2oMYdlGqixp5oZeYuLiaEbu0PcmFz+IMDMsiUQQ9bgwW7f
	 boxUJnu1GCGRDlfNo6ObSJeZoj45Niwg/isyUnT3YzLn4tzjH4jYY6RXM3UGgMZfnNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O7d3RyVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5230D606A321;
	Wed, 16 Dec 2026 17:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O7d3RyVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79B31F01562;
	Wed, 16 Dec 2026 17:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442846;
	bh=nlJvCQ9pxuwog548CWGYz71x186KgbFCztcEt24Dr9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O7d3RyVUWPLZwSRPYJI55igUH45XZzogN47xX6ic1IVTOqL23/jMaRYTOkkSOBU0y
	 KEplql5FM2pSZAHeo0+9AXa09fcEWfOwWyOHl1XxMJPLUyrtIXMZY5gNuQu5kjHPgX
	 bZjzU4K5riR5ooRWOOLKmIV1TRSvW4aMkUTXzZRo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 181/631] nvme-pci: shut down the controller if disabling the HMB fails on suspend
Date: Wed, 16 Dec 2026 15:45:57 +0100
Message-ID: <20261216145258.963776856@linuxfoundation.org>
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
index 40701528c71a8..2645e504787ab 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3361,6 +3361,14 @@ static int nvme_suspend(struct device *dev)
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



