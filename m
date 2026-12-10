Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911399;
	b=eg1WqfVU9ZUAXQYSqorcwniTCpCqx07Yl+Edn474rND0Fw7tY7fSDmZFojiCs7XaXtU/
	 B0jNX7kgqRmCxzgZ02e9qmzLHUjqw4AeIKiGJK5GvzuGp2AtdQgELJzO6sJVKarWA0an+
	 UUwv9z/T6EDNhuEHDC1sr8fiHt02RQ8k6e+H0IkQSf8XHiyhU2vQqNIGf1xvVKzXdcO3M
	 V4hIOoiYiA/G47IIC1hMxfUr06oQdoEotLBX5tkkDRXYl8dWKrkPupNFtRy8w41dYjQGA
	 v7QQKGQZeQSSRbs2IqgSDQI7xmJmMIbYrh+ogmxhSQFunaxBBGnmv+m2iLFexlJL4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A9TMgBlzWEhvTC6dVJVnmBHCabD/vFRfocxtxAGq0E4=;
	b=dZT5fXZIni5PjQfYlyiYt+ybwUT0oL/ZGOezz7UaHd43ZlMy37h4sV7V8xEMdO3miKF9
	 nP55cyyooscBQQS/HomN6uohXainxx9kHfbiElDAc5/6xeuXuI18lYcEPqs/JE6zIXAhM
	 2LPKpi5s76wbO5+OOzsm9k/vLgXQBrjLByvK6I7R3FBNVAmzMQsHk6d9bg2QZZXngcAY0
	 0dxzRNYFIyt0aFBS9t1tV65A2Sg4t02eS+e0GzD2UXNHbKSe1RukhYkejcBYfMlqQbXlB
	 7RMQznuJFMjc/JpZrfum+Jvs+71GbqmLc2Img4CviKNYFY/pqfVaYMb25AK51K4Gj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZLNj9aoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01438606A68E;
	Thu, 10 Dec 2026 14:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZLNj9aoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FAF91F00A12;
	Thu, 10 Dec 2026 14:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911398;
	bh=A9TMgBlzWEhvTC6dVJVnmBHCabD/vFRfocxtxAGq0E4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZLNj9aoSD9QNCxSJWIocDHnHgim0+0pPPa1Lr+U+S/odAA0XkCBgnJoZXi0Y5mmKI
	 o+dqh++CsNDnpBVHJ2emHIBzI5GE99JRWuOVOKogaxg1FykpvjdDhFFh/SHBlo0xyS
	 BVMu/RJlD+zHGx0g3LP0Qc7x9IwraFBtB3qfpoqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 414/509] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Thu, 10 Dec 2026 14:39:21 +0100
Message-ID: <20261210134034.363004282@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/configfs.c |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -532,7 +532,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -2212,7 +2213,7 @@ static ssize_t nvmet_host_dhchap_key_sho
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2245,7 +2246,7 @@ static ssize_t nvmet_host_dhchap_ctrl_ke
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }


