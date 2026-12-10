Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913436;
	b=Yj5od/TPs/lwSuSDXOR7QVTMk9DDX+Ltx83kCaVpie9VHvxVBLZ7Ph8xJknYOncm0yAB
	 QM8Wvi/Rw/gvDZ3izcKal3J4i0dNUzBlCNeYLDB8uHWbTAC7DM8TemIBzB0AKQzGm561e
	 FvlKn+i33YVq2FiLJ9jy23EJl8Uv0pkFp4t0Ja/CFuN0VMyuLPnN0Gbn6VflmxwzNQTcp
	 2xuGnrvQcgL8n5QhXfH6zca/1LhSklonhsTfG7GLuXwY+uwZfqLmNvGh3Dz2i58JiRmK/
	 ia+dVSzg93Ryw8J/9rUmt39aQofPSryO34ecDO0dRjUMWlDS2yQj5TWyNJ4umgAYr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=id7jkmx0jM8hPuB2Iudud/uAaUNAF+qkTezByeyQWf0=;
	b=2fLtIyS113UIhuaARi5ukI+wUSFXMthr5vDmIHqYN+SZi7HsiW7Jl+RGWteg8EvsU6oS
	 7A2hUMVqSosMWBwPftL+P9whaYRlQhK+T+DCndX8+vairuM2rcgkJQpmY2DnTxfc6dsKA
	 TtMH3yzkEHocmSTg7LzIzjgs78E/h64+KGrCTW3sUXhr1F5Z3vjTWmAryLPTDMTLuZgLz
	 XgAliVjPEXpBkFn8o9lLKUOmVy4Nk2BfJLyCVwNVPMM5EdKVQCvS/CYP+mExsYZ7FbJpa
	 MbP6wDrjj0lqJdGw+vKg62nQeAI1Oy0H7LY3zaat5wNlQvufNCuyATnKKvUhh0DgAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wi2EUV+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA4A606A31A;
	Thu, 10 Dec 2026 14:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wi2EUV+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05D851F00A07;
	Thu, 10 Dec 2026 14:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913436;
	bh=id7jkmx0jM8hPuB2Iudud/uAaUNAF+qkTezByeyQWf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wi2EUV+Fogn45XoKFlYFd9NCZhCqROxBHlzL0f+GDzl0FTOj7deqFQAr1jhg4hgOk
	 DgBmmPoJ77CSV8JR4Z7FARiydgm0Sg7nZ1/BkBKUkeMP73Ym5n/EQLzbaMcGd74lQm
	 48uwQx1YzlZtGdqxwBHNnKAUuApGJfgPOdFjEmsk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 496/588] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Thu, 10 Dec 2026 14:39:28 +0100
Message-ID: <20261210134044.566033119@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -505,7 +505,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -2191,7 +2192,7 @@ static ssize_t nvmet_host_dhchap_key_sho
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2224,7 +2225,7 @@ static ssize_t nvmet_host_dhchap_ctrl_ke
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }


