Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440313;
	b=c3Wgv78UZPP4lnq5rGF+SQnVCI1BHdbwoD4+HWIUkKudF6DA8GwF3eF84yQj+Czj8Dhp
	 WkB4QAqym4JsUxwDINYoWpNP+9XBjIYXB6CJNZvYZCAdDPaqRlUYPj85f8zuJAEr2KMz2
	 E+e2TAuV/uLpW7Ha7Wlab4TeTQb6oC3NbCQVco8Rl6LS7ZjAuBMvX1YhAdgebMWimdyx2
	 sdgnOTfyfSzCxPWhyYDi015hPL1Rad35cZIRdP0hyghsFz2Ht6HvQywo8z0u6QptqQ53b
	 UtoRdnt7wwG4uazoPk5geAD/RwqnUTM1GQyhy1XAHGyyBMGcjjg5h3ZCQAn2lvj7M5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=42oNKorcFKNVvPC2YKDqXTUU70DZ+v+QSGGepnGc0nc=;
	b=sVfEYGJKM/0149UlVMq7RH2OkXloL92C7MIUg8kE5OrClDcLXZOv6tVqEvXkAP6HC7Zc
	 vx4wXyHRFj2aLdzu9qJtmMjmtHCbdqMMHiIToiEHY5K92Op/L87OsRE2YFjcnWdH74jE+
	 k4xPXWs/2gOgOOZGRbsJ+cdroaXZTUrP6AGniHJT74HxtldkAiMWSNL88GF2gWq6xjs+h
	 d2MuLOnSQsXX9mY80p0z93qpNvVSuZJBHJ3svaOkTZxD4T6uzDSYwLPwK7WL8zcEvtOua
	 OXUTDj3lK5tvZ++KBvUEiJVJUHHObm3UxRmKKrLVAJ0edE13zMV+yMvQjpcF8SeJ6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yQuYkcO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E5C606A321;
	Wed, 16 Dec 2026 16:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yQuYkcO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBFB1F01565;
	Wed, 16 Dec 2026 16:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440313;
	bh=42oNKorcFKNVvPC2YKDqXTUU70DZ+v+QSGGepnGc0nc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yQuYkcO5uvTkyqM94TKNv/XBN6xuHq1sk12q07DOj/7V9TNadeZCYbAhiHizvEodS
	 ejj/1GyrT2qVJ5XiqYhRm3sc9JbLg1kmYZvvE6meidBPc4LbWZCCU8RzePquAEwRcV
	 o1SeNX0KaKXtTjskHGAI/C+17BzVGerM1dJDko/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 025/747] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Wed, 16 Dec 2026 15:41:35 +0100
Message-ID: <20261216145306.234397098@linuxfoundation.org>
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
index ae9bf00af535a..e45c33354b121 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -503,7 +503,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -2127,7 +2128,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2160,7 +2161,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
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



