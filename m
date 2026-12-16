Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440998;
	b=jZyqY4pB0O2r8Anj4kHM64i5Jb9T/mAkhnHgQoRceI0RchHWPJqbpNrSvU1eDdfZMt3q
	 zuRY4CSnVJlv9tF7JBBIryRgN7ZJWlDrbZholNvmFRBcM0Eqi3SN2EbMr/NehV1I1xb9j
	 dmjXTW5p2Pw7YSJBVU0KmkbdCHfHOxxw7Ftt6UiDoM4xo2jzOZW73OMCNjvF1VjtasGMb
	 jc/ZYWyN5MHDQPw+WDMeSQfnrhLJuUF76dLn2ehMK6XiviJ+JedWYzsqQEuzJCyKhDXYH
	 rpJWsXnvhq2V3Y/R7usMSZUiVCap0EqKN8RVBokplganqKuMWz62c/sJF8dJWieJHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jl8OhMx2STGqLPP7DSk3WZ8DyLmqXDj9DCkUKo8GEA8=;
	b=cOaotShLx+ad6V/+QXy4B+CAjmv0eyQ3tAeakhOob8rjImV5m0aw3EU9TIsKTIqivUg1
	 JVbgmsnxIQD1ymnyPDFBMEzWnW/zzGRJBhTP44rUI+nzWX/YDwEO6mK05Rdolrcv7Bagq
	 13ubjfmJBC87oVQt6GY2uS8jhofIYf0AhRjd1ErkdW3YjtAZkvm0MusqL/z61M9cnqo1Q
	 H4AsZjsztHMC5J4JEBRLmvpuHGS6aO+H8ZpOnuQ+nf4hvWI2TaJSQq2vmSHc7y3OymmEK
	 VYpXv3qv0gaT4fBRnnzEPsVTbXKqCIG0RPwC4dzRw5yJkQvuaV3U5BrDyB8MqaI2t7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hVvuzIB9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114C8606A333;
	Wed, 16 Dec 2026 17:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hVvuzIB9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D871F01569;
	Wed, 16 Dec 2026 17:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440997;
	bh=Jl8OhMx2STGqLPP7DSk3WZ8DyLmqXDj9DCkUKo8GEA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hVvuzIB93MfohkGZeBX2nYCbOEkrw8XtJasruLQPktRPJCrIwWs8WJO9ets8ERtcG
	 acbuB6ZP7f8gc94gZKo8jnChedqw3ZSDoJWUNWpJ8TbIeScVGOm0JKd46VcrDpsFNU
	 juqS0yBebFCpNn7RoP2Pkbr5GJp7HSIe/BFnkMNU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 229/747] nvme-pci: shut down the controller if disabling the HMB fails on suspend
Date: Wed, 16 Dec 2026 15:44:59 +0100
Message-ID: <20261216145312.014352795@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 5184c9fe5150c..7c79d691e191a 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3486,6 +3486,14 @@ static int nvme_suspend(struct device *dev)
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



