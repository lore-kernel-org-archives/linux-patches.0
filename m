Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389274;
	b=ivuAp/xcK7RzWMFkpO4J8q/omTNScYRB6lLBAr0Lq8Zoh443UEAvERxNk8ur4N/FPPMI
	 Glafu0JrUMSDJgoXKia3TCVp4m2sfjytIs02T40F/l+QyOAVdP9UhHDK3B9ZjXECBd030
	 95b287AT16OHl/LyMN5h8RsaZhkFOLEtmib+t+Ce8bmRXLVztocY1X0TOSikYcTdOxoR1
	 eThkFbccKP35P3+yT8vaY+Uh2ogNJZ3ptrNmC18AVOiXUNgShqghQkOec7iRnCR7nZL2F
	 kr5LwTKd1xTGc4aikPFuaAzTZSRdZHXwkp5aTWEOp4qFkmEOP2m+ojsvR6YKbVIuRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kbvGCzznFEMXeqBj4wJ1iRhVYtqj3VZecEaZD6yYTuU=;
	b=U071Wh5XGdoZgJH1Srq36p1vHDXvyGB2Ytie669aPKivScCCy69gjIuTlQxcnKYFvjP8
	 UAhJ4HQg1PiqVdM7Ksph5EgK2ndj03tF68godK4srrmwuiEqUwdrQsbAVbOTX2dX3HdbM
	 7gFPJH0pnYThpMkIGp/fh9UBWy1/xqsXBnpBRgr00XW0TqYxenAwd+Juwo8P1ZEoGfSvB
	 BL4o9jN2glU7+ZHEz78cImn7/8wxqdZBmAR09EuWiuys9mYqKNgDlF/Upt9hw+KzcgW01
	 Y9V3qLBm7FZpLQQwSQ6pJhpbLNPEAuUqZUSkurA67MMHvKJelehC+zAzHofnvuBYDmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx2+uPXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EEB606A335;
	Fri,  4 Dec 2026 13:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx2+uPXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5721F0092C;
	Fri,  4 Dec 2026 13:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389274;
	bh=kbvGCzznFEMXeqBj4wJ1iRhVYtqj3VZecEaZD6yYTuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vx2+uPXsZjRL9EprU2LeGRwDzS2vpJDy7nNNsqEa2JqiLUOcJ/YpOFzDo2OPgA5Hj
	 1EVMsPt0955CuYB8zUb54yYRJzOXcKZTuYd48UrUJPoOJKTnetnpv1PHl7bJOzJRZE
	 +bxzQfk3t5AWuEmzvwOevixFIYOxpKo6bWK4+8qk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shravya KN <shravya.k-n@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0891/1059] tg3: Fix heap overflow in unbuffered NVRAM write path
Date: Fri,  4 Dec 2026 19:07:02 +0900
Message-ID: <20261204100707.089923932@linuxfoundation.org>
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

From: Shravya KN <shravya.k-n@broadcom.com>

[ Upstream commit 0323a427052447e2c41c650fc98a6c04bf417e5d ]

tg3_nvram_write_block_unbuffered() reads a whole NVRAM page into a
buffer of pagesize bytes, copies the caller's data into it at page_off,
and writes the page back.  The copy size was clamped to pagesize rather
than to the room left in the page, pagesize - page_off, so a write at an
offset that is not page aligned, as ETHTOOL_SEEPROM allows, copies past
the end of the buffer and corrupts the kernel heap.

Clamp size to pagesize - page_off.  Also advance buf by size on each
iteration.  Without this, a write that spans more than one page
programmed every page after the first with the data of the first page,
and a write that did not start on a page boundary lost the tail of the
data without reporting an error.

Reject an nvram_pagesize that is smaller than 4 or not a power of two.
The page mask is pagesize - 1, which is only a valid mask for a power
of two.  A page size of 0, which tg3_get_nvram_info() leaves unset for
an unhandled flash vendor, also made the loop issue erase commands at
address 0 forever with the rtnl and NVRAM locks held.  ethtool -E now
fails with -EINVAL in these cases.

This was found by an AI code review scan.  It has not been observed on
hardware, but it can be reached with ethtool -E on devices with
unbuffered flash.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Shravya KN <shravya.k-n@broadcom.com>
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261118105408.1076095-4-pavan.chebbi@broadcom.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/tg3.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 64338c55c751c..0c7d614aa0a54 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -56,6 +56,7 @@
 #include <linux/hwmon-sysfs.h>
 #include <linux/crc32poly.h>
 #include <linux/dmi.h>
+#include <linux/log2.h>
 
 #include <net/checksum.h>
 #include <net/ip.h>
@@ -3379,6 +3380,9 @@ static int tg3_nvram_write_block_unbuffered(struct tg3 *tp, u32 offset, u32 len,
 	u32 nvram_cmd;
 	u8 *tmp;
 
+	if (pagesize < 4 || !is_power_of_2(pagesize))
+		return -EINVAL;
+
 	tmp = kmalloc(pagesize, GFP_KERNEL);
 	if (tmp == NULL)
 		return -ENOMEM;
@@ -3399,13 +3403,14 @@ static int tg3_nvram_write_block_unbuffered(struct tg3 *tp, u32 offset, u32 len,
 			break;
 
 		page_off = offset & pagemask;
-		size = pagesize;
+		size = pagesize - page_off;
 		if (len < size)
 			size = len;
 
 		len -= size;
 
 		memcpy(tmp + page_off, buf, size);
+		buf += size;
 
 		offset = offset + (pagesize - page_off);
 
-- 
2.53.0



