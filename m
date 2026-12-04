Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388967;
	b=tqq5KQH5QkSkHQvbzVq2cqI/tc5LQWN++rN+WfR2MD6rN41qK9rajVRLwNNmIvJgRqPu
	 kYkAdXlEQzYXK/yrLv529HMUnAGRTbmAaRVAFF4Dh7hvL30jjkkFitltxQ286SsGwGs1G
	 Pbis7KzTWyfQWE5WCVnKS4vX/HD3cNCOrdOnrdpzVdDbp1JM0cw+oHaj0JBfzoaVNy8dv
	 USFhSaacxV2O7Kvy4gYrU9C6yygKCziuIuRiZzOvGU7huiH31brO5bCTAD939UGTWHpSb
	 EKbal/nRPH/3P1Z9OPqUnN5tdEnrtkyWocx4OpDlw/Tzy/v/gFr8DsO4jbCt2lXjqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gSq4DvxFyWIEwc1OKakPwD3twJujzSiXBDaMibbNuP8=;
	b=1DCFFiTj7DkYjjznZX+usRjWt+aBtXtbF52lLmmnRZ/sm83Pj+N7HO6YKYL/7JeGfHU7
	 Rqzr5QFRth9ae7sVUrphRnsodGpcHJASTVlSbDGSVKfw1CtCjAlKzRv7WoDCKIiAAWakH
	 hYhYOoclt6dmBPq2pZT3PXwPwvu2Vk6aHevjc34n69Qxom68baCiALlPaQ9QbReoQRNjC
	 3gevTWPMLOwqAFPw63eAKOuFTn/jqE+Lpa5qgkxxKhDy/cQd7pPBW4VwstShvU15edcHa
	 nLodJ3L6Etwp3v+l/3Dt/55mDnCwQmiaay0QARYkNJFwCRhwCbptdySJRimEe0cZvrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hynhxdgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A59E606A32C;
	Fri,  4 Dec 2026 12:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hynhxdgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59EB01F00897;
	Fri,  4 Dec 2026 12:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388966;
	bh=gSq4DvxFyWIEwc1OKakPwD3twJujzSiXBDaMibbNuP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hynhxdgm2XKPhNdy9o2EKLUUg2vmVGlHmuIXIqc6J2BYOnxr98jqL1iSNsalUGblq
	 EQxl2A0YH0jrlFdTRNwjoq0VSV7Vd5NFcEOoiBXZWV6HpoETB7Aea47lPEw64J1niq
	 yCDNsNEnnsA2WaJQa7EikgrGdRU59DhkvR0inNpQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SeungUk Nam <tmddnr49449@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0818/1059] dmaengine: idxd: Free the minor number when cdev setup fails
Date: Fri,  4 Dec 2026 19:05:49 +0900
Message-ID: <20261204100705.216668039@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: SeungUk Nam <tmddnr49449@gmail.com>

[ Upstream commit 56cbd7f69ce6037738410a5c50efb7cacf52b0ae ]

idxd_wq_add_cdev() allocates a minor number from cdev_ctx->minor_ida for
the new struct idxd_cdev. When dev_set_name() or cdev_device_add()
fails, the error path calls put_device(), and the release callback
idxd_cdev_dev_release() only frees idxd_cdev, so the minor number is
never returned to the ida. Leaked numbers accumulate across bind/unbind
cycles, up to MINORMASK, for as long as the module stays loaded.

Free the minor number before put_device() drops the last reference on
that path.

Fixes: c311f5e92484 ("dmaengine: idxd: Fix freeing the allocated ida too late")
Signed-off-by: SeungUk Nam <tmddnr49449@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20260910074832.15729-1-tmddnr49449@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma/idxd/cdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
index 622cc47c6a182..92f8a2d179847 100644
--- a/drivers/dma/idxd/cdev.c
+++ b/drivers/dma/idxd/cdev.c
@@ -399,6 +399,7 @@ int idxd_wq_add_cdev(struct idxd_wq *wq)
 	return 0;
 
  err:
+	ida_free(&cdev_ctx->minor_ida, minor);
 	put_device(dev);
 	wq->idxd_cdev = NULL;
 	return rc;
-- 
2.53.0



