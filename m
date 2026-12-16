Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442402;
	b=TMvMyo2djAwD9bXmLiJDYx9JtbvLGZFLs795fmeDrrGeGP5TdlfTMnumAoLTleAY9jMw
	 CNe4Ybq4Xg8JJWr5bcsLbf4Nv5gkSeKnn8zDNHGTcNCbvKu3uORWUzqgqUkbcXtTzMk66
	 neOaQIsrO0mBYUf1y5IS48SRqkcbEPcqcosRZ67rDLQffcBmYWRDnVA63bm3ZJF0aw1Fr
	 z1S/iTURkdSjAuvws6dXXR2Ld3XnRqEEoqpSAw04Pau+dGwgVGVlGyH7JZCo88lDXg6PE
	 TRCHALxWPCCSVekd67l5w7SX3CgxTzZrxjjA6B0IlcOeMZervv5G/tydZvTEbh1MTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dJ+i9ksXgYkSeqSiFHea822nAADnZxAM0u8rabkeAMc=;
	b=5iI8/Zv1ieO/eLWtTqhwbWdwjFRXPz98LwXbsEpS6GlSE4po6t6wl8O8Q0Iq8KglcBhM
	 9kzZSNOiJPgjnoeEinnZmeJBoqx+nfw1KT6RwRJtw9ZtJafHB8HTfRx+ZLPRRund1bEUh
	 sIQTlJKGbbRUm/qyipYvWMQkoJusSdOAP6tUHY4AWioawotzf3z3F9hY62htMTsLoAsFn
	 i0gzV0Nme2mYhoj6HM8NuIY1+imbGtR+1VvhAO4QtDvFlQ7oncFkdAWM4GfGRNY3hsuNh
	 99oRtgi7PBAjikB/y/ZYwGgW3EPjK35kNx5+XTiC+e+OAl3za4HbeFfRN1qi/oCrrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="p/a9DbJ3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AE9606A320;
	Wed, 16 Dec 2026 17:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p/a9DbJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C211F00936;
	Wed, 16 Dec 2026 17:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442402;
	bh=dJ+i9ksXgYkSeqSiFHea822nAADnZxAM0u8rabkeAMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p/a9DbJ34R5ENykO+ifhOOOqxTWtC+bR2pVBFgNKrqB63T1RPghj+JhViufhyrO2l
	 Z6Xu8ZdFrrt+LMyV/IrYz0Ew4ScRfJEapP4yf+G8WCpX8vKrzAJAQXGqHVanD4RnkL
	 T+Hc3I9GahTUpU44/vpRoxdyaaqOCH8SCnRn0urg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 023/631] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Wed, 16 Dec 2026 15:43:19 +0100
Message-ID: <20261216145254.518896805@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit da4d3b7a809a62d230d05aea80272f7682e890e2 ]

The show callbacks for the namespace attribute device_path and the
host attributes dhchap_key and dhchap_ctrl_key print the stored string
with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
store, and the store side keeps them all, so with a 4095-byte value the
show writes the string, the newline and the terminating NUL, one byte
past the PAGE_SIZE buffer.

KASAN in a QEMU arm64 guest, after writing 4095 bytes to
namespaces/1/device_path and reading it back:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff0000127cf000 by task cat/4329
   vsnprintf+0xdd8/0xdfc
   sprintf+0xb0/0xec
   nvmet_ns_device_path_show+0x44/0x68
   configfs_read_iter+0x284/0x46c
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region

dhchap_key and dhchap_ctrl_key with "DHHC-1:00:" followed by 4085
bytes give the same report.

Use scnprintf() with PAGE_SIZE, as the passthru device_path show
already does. A value that does not fit loses its trailing newline
instead of overflowing the buffer.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 314877fe2f4da..cf7f788f27f46 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -416,7 +416,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -1958,7 +1959,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -1991,7 +1992,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
-- 
2.53.0



