Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438073;
	b=EjZa0/utWEOaYdd4Jmg1wOLOpLnGQUUquJfegcyh0Fm2IYrKNsDC1l7lRyPJKYODRmDN
	 HE83lgmWAOU1BJ8z2Rv9Kfaflfe7b2prI2Fkzan37Cf4Eym3UBgTsD4+8uTz03pM6+iVO
	 y6J/nebFo5nrSBuSuM1p7wQUoiT466RZYRD4nSdKksDfYDDqyQ0vYyaSBbBzLOo5X7Gfj
	 EH9TlABlK1rqgcantbgMXYGNcJtjd1U0d+cknrZw5Em8lwDcSHKTaApsY++oOdITVS+DG
	 rJZtOY7dn1IZyWOJcuLTutUeeKDftMDnRwi5jAU0/MHMEckU7kJlGRKi61jfZXDCGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lkmfTDbfbafg9YNtElrGrDtPfc+jSk/eQuaOc+AnwI=;
	b=FtaiW5ViiqFOQ7Fxsd78+lvFdvNHFAODadwbQOJBNK1JBl3mPYMvdW6lI5otJabDRPyE
	 qsCVJZPq7ZvgOegpG8C7vMmI5WLKPK5wYV55QYg4OQwgZ67J2OfF6sN/ZMLi7gYEz4aKd
	 RWj7ykmCXmcQmKWsjpvG90wpT+1wEykpid67AB72rwUeS77BNooF2vKwWnpknwLPhA8eU
	 dvCbAx5DvnOredm12idzSXvhXBUJ/y28IPQvVVGMEGJVsmqqf7u7E8TVNKXNzbPVnk2VN
	 v7hpqm/taNwV2EfAq9NEZtTxpIuYfo+HZ429ptRIx9kfPtZBCiSsZBUSSixEuUTMB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jl44irUf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A85A606A324;
	Wed, 16 Dec 2026 16:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jl44irUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC401F00936;
	Wed, 16 Dec 2026 16:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438073;
	bh=1lkmfTDbfbafg9YNtElrGrDtPfc+jSk/eQuaOc+AnwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jl44irUf56AOl2mJO7e4LonpsAG36p+K1zygcgns7s7F5wIj5mxpm0ThuAzs9pT4w
	 iFM1yRMo0CECW7Py+OSQaCmxLiG/ElbJ9+MdWtC7AxYk7rJrDXDjZhVyyaBpNaRX/A
	 bnOCUbPVhGpHapzplhgHzFythwbvDJj8FFB4xh84=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 212/986] nvme-pci: shut down the controller if disabling the HMB fails on suspend
Date: Wed, 16 Dec 2026 15:41:11 +0100
Message-ID: <20261216145334.548221213@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 94055957f0de9..dacc6d0dc2c04 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3744,6 +3744,14 @@ static int nvme_suspend(struct device *dev)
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



