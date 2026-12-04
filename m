Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386480;
	b=SH91NybpTP5G2BO/J0hLHQ4G7WntU6V5IASc9bPWHYuOmgMCsLs3DGaPoZ/1Hsx96ZUs
	 +wQLJub/9gHwiT5WLnlZ1lAJJlQjIVBYyJ5LMQaVR4stzFZc4iBjzmLsQsx4GGVCNZC9V
	 2bEwShQChDEU3WSKBjXx0Qj0T6ymkS4+YpAtYe/JWyT1XbbS7SkZywTUaSIbSI8GVoV/F
	 PPxsYYvKCP++LjSfd7GrVlEVykN+crKB52WxTQvXCp95lLbzLO39xhrxUp7mRKMAlVqzt
	 R7SqS+n+kaNcpXRux2K8ffhlaZAtHhgC1RPPs/HcwCnM+ayNlMDWbEyEvDfvbH30xEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b9uLHzWnTdq43230s0TiB6OXUsShmsbZjrXUBGhuk60=;
	b=V5j5Vw05jQJ2IS95yCJi8fa5WY8CKAfAFpeyAiX1qBSqfOX0j8nXTUwhXBOHd2MjgT60
	 QaTJpSDW8tuY7yPsbj1RrODKcpcq7g6cXHj1tk4wdL9gnT6D4+KuJJocEXL0B8fUJKl8U
	 R0N+muh76MpOcV0sNMkk5Rt7tgfHBnBAQowODDASKxrB+pXqQEMFiMMOwqcrCR7Qk8AUl
	 qlkyVro17m9dMXtuZkAhVB9c7FJIEV3+LOTqmm9V27f2d8QjflIc13VYC4O00Gz2fWDOo
	 u7Xua/sqlvB/8DBqEgWbRN4y9KgqbmGjb7y7skEcO1kpVR0diblGL/PKtHvDifXbENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1eFRYG7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1387606A322;
	Fri,  4 Dec 2026 12:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1eFRYG7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB931F00897;
	Fri,  4 Dec 2026 12:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386480;
	bh=b9uLHzWnTdq43230s0TiB6OXUsShmsbZjrXUBGhuk60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1eFRYG7BSOUs8CLEuhwE1DTrBpty07W5Lo66WZ0ywpWq2F0shTeuRP2DFOFqRaSBK
	 KHBJsHWL/zAPffR3Nmh5WGvROcQuQmQMnfE7fhEodd2UK1PJDYLDI/yjp8gNe7bevU
	 SL1ykK6WBelBHyKY1RtondWTonTm7+aQjJkKD4VM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shravya KN <shravya.k-n@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0979/1167] tg3: Fix heap overflow in unbuffered NVRAM write path
Date: Fri,  4 Dec 2026 19:06:46 +0900
Message-ID: <20261204100727.698438312@linuxfoundation.org>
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
index a5777722c527d..17e0c7215e9d2 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -56,6 +56,7 @@
 #include <linux/hwmon-sysfs.h>
 #include <linux/crc32poly.h>
 #include <linux/dmi.h>
+#include <linux/log2.h>
 
 #include <net/checksum.h>
 #include <net/gso.h>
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



