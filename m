Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433615;
	b=SOoyXb1Rzt7gkG0rq1J7UuUyFOHcxN3fkO0rvHLaI8i5zNQy3ho2a7I8Dm49yu60ofLk
	 XZE/5dJf8cIMZ+5Kg35mdqOyWw2zxtjg3SkzPD62XYpmfTJ1z27NknvOWRAhrDn6xtNu+
	 oTgOG12ilLX90relUfaqww5TgIrSo9LH6LMXzIkcmVIRGLC8v7B0Un6Z7yNNa+tYwVSxC
	 +1etTzUmALYkpS+jOYr5MW/Hi47011HENHUFrI4JCyTwk8gyGQgSQvqfe56uCkiKcdwXe
	 7kfnhkc9hvwk+zgzfjbrtRPFZLx1pvHsf3Gele9l/LjrSvCVQ9JKr4C1djGzz3CI2lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3G5o4sbcgy58EKA/cFCymQy00G7ztUNNJfatgdG+Q+Q=;
	b=xV8i3WhMOaVrWQICRvSJOu1DqKLum6DCs20bv/IS1GwPTW1Uq5aZeu2npxU0bz2fjOh+
	 kNAF9JF7unpOpNgCe27ZJeKzdhqpeExniugPzwUhmxu5VHsBSTo9c7QPy6aiR5xuoH+jC
	 BFHU0okY5SBPnOxlUTR2bX8KQLZ6JhGZ0xI2dYanG/zlN2xoLqxc1CimEwkn7YyW8LwSX
	 K9QXwNb5kCKrLjCm0oqio1UQnWuGvPjslsk4Df5Q31Pb6WaIYRuudLflyCeEP6ETP2MDs
	 z1RuIDiEw90JEJn+Uz25zJd/bk6wE3riz20XCf9sK8hYbe6bCJdUN3ZmbHbq84DwHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="U2uan9J/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EC9606A31D;
	Wed, 16 Dec 2026 15:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U2uan9J/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257C51F00936;
	Wed, 16 Dec 2026 15:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433615;
	bh=3G5o4sbcgy58EKA/cFCymQy00G7ztUNNJfatgdG+Q+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U2uan9J/+jBT9emtoXtPUwJjWZgGxKbt/cJDeHsP69XY/CNQjZ88bp9aisd70r6lk
	 XBglkzZrn27aDRMYi3e70vNzGRf339Mn4JKdIhPDcPM+vKEsCSkApTJMYDT0/Ez5hW
	 2GBbwm7rppgS2Atk5IlDKDCc3A51FheIQ+BFfgQk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	Alessio Belle <alessio.belle@imgtec.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0268/1124] drm/imagination: use appropriate poll function for non-iomem
Date: Wed, 16 Dec 2026 15:40:09 +0100
Message-ID: <20261216145349.179484113@linuxfoundation.org>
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

From: Luigi Santivetti <luigi.santivetti@imgtec.com>

[ Upstream commit b1e4074bfd00bc7dcf760c8eeb9b694895e5296e ]

pvr_power_send_command() checks the contents of some memory on the CPU
that's written to by the firmware. readl_poll_timeout() expects the address
to read from to be qualified with __iomem, that is generally used for
registers or memory that is accessed through a bus and other than regular
system memory.

For PowerVR in particular, __iomem is not accurate as the memory pointed to
by can strictly be system memory only.

Fix this by lifting one level of abstraction in the macro expansion chain
and explicitly provide what routine should be used for reading.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202610302136.3nli2ijx-lkp@intel.com/
Signed-off-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
Tested-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Alessio Belle <alessio.belle@imgtec.com>
Link: https://patch.msgid.link/20261105-fix-sparse-iomem-warning-v1-1-35c13069f271@imgtec.com
Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/imagination/pvr_power.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index eb4b6ecdf4f4d..c7c160913d7cc 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -59,7 +59,8 @@ pvr_power_send_command(struct pvr_device *pvr_dev, struct rogue_fwif_kccb_cmd *p
 		return err;
 
 	/* Wait for FW to acknowledge. */
-	return readl_poll_timeout(pvr_dev->fw_dev.power_sync, value, value != 0, 100,
+	return readx_poll_timeout(READ_ONCE,
+				  *pvr_dev->fw_dev.power_sync, value, value != 0, 100,
 				  POWER_SYNC_TIMEOUT_US);
 }
 
-- 
2.53.0



