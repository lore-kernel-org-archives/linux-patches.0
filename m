Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386392;
	b=FAROfy0acgEUUxfELcOgQFfJvM58WadF9gv9bMDq12W5jYhvohBlcvslpabtGJXNl9ml
	 pk065XitvgXGfj6mB7Q4DN3/Hlco0+ddrCA0Wjd2BSBnxzArH21uY0HSjuUFlIhNV81Vh
	 PXepdNDULR3FlfCBXA9QKB9QTSec0N9WW9sRe3sEYSEoVXntbEl9T7QEeUXkXpE6V5QZJ
	 gBIrPs1olOMx5cGQx+gKzmlQYgvod7deK5FY/TaXEovkxNUuDwVmt5MzLkAi+UZH5ZHYe
	 P8iprLzZeRWBb0L4w0nl1tuU5q+IyBxeioUKn+5dcAo1F4jKVp6HnKUHB7EsPMZo2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIWXKwsSkPzPXzJe/W/WITFPp23nWswVQgCWPbSUs6A=;
	b=bLJtpRFxZdFZMj05DteB6WcJKxHmO4TS9ud6f6ukgorW5DEthEEinugH5svathGNtTaR
	 +djHFd9MgeKQBXrm7Wbt4mVRDymPJAA/TaX9xPEHv01kOf5BYdMS41EPGS19ymyw8M5Q0
	 45hM+rcqxvEkJPnlTbeP1Fpx5SHaYl0hdxhHPE4pUxDybHNHCJYAn9P36kFqhGj6PcNFP
	 H3uli/wUgo6XJfyxyOBxep632xML8Ai3jQaPWiHxiY+e3S0puLazOfh5DzTNbUSo/Cj2x
	 rm5mS2SbsU+C0Z18x7+Uf1L3+sgWH5iRWfPQYG8oH3qb37Azq5UTwPHpHsCXWW24nZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RYnFL3IE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295AF606A322;
	Fri,  4 Dec 2026 12:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RYnFL3IE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9640E1F000CE;
	Fri,  4 Dec 2026 12:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386392;
	bh=ZIWXKwsSkPzPXzJe/W/WITFPp23nWswVQgCWPbSUs6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RYnFL3IEFiShLRkjXKeO/JOH6biuvqxKTX4/lniuQXcjl4GEQuwBS1BnW5z8W8jKV
	 fr2euAPqvrCy4NgDUEh7xcHm9yenV7MeDUTz1vzO7KsyJAOvA6UVud/jM7BRODutlt
	 QapG4kytB9blN/Wlv/4yg6uw+R7CLBpppJ2gmuog=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SeungUk Nam <tmddnr49449@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0902/1167] dmaengine: idxd: Free the minor number when cdev setup fails
Date: Fri,  4 Dec 2026 19:05:29 +0900
Message-ID: <20261204100725.699122853@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index e885d5af485b2..f62900b83b298 100644
--- a/drivers/dma/idxd/cdev.c
+++ b/drivers/dma/idxd/cdev.c
@@ -576,6 +576,7 @@ int idxd_wq_add_cdev(struct idxd_wq *wq)
 	return 0;
 
  err:
+	ida_free(&cdev_ctx->minor_ida, minor);
 	put_device(dev);
 	wq->idxd_cdev = NULL;
 	return rc;
-- 
2.53.0



