Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917320;
	b=G9F2w7Gn8WcWKkJT4FEc3aGm9Xgu2PqBAgsc3TmEQqGIxWZsl8oiFRPS85P+q4Rk2nET
	 kMAvZktUKmvqOgWGipgieAY2aZJu1959DnZLMjRiHlihkL6Wao3rZpGjrlv64K9PUlm3A
	 jdmBkh314OduA7k0Y2vxpvpOaq7ijGPHsffqyrBwJP1HNYweGFgiZR3hZiPWUt9RqbaA+
	 +xZ1vbzM7oaljTewPAJXAiZrz85/RSogabt7O9khvFWy/35YeDj18iDEeaQb5zImTJvGT
	 PVUM0Z/uC/VquUc95SC+rDqlLG30488rhNq9YNPKGfyNTD0ALl3cvuRcgnLmuOR4w4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rg9qCGN2tB6sA5W6kvYFKtTZgP1gMmVcG+1aVyih1YU=;
	b=ZhYGiyr+7h86YJqOlFfbR5gqlufs1TtO6u2hvWvlLf8dPoNfbfHtGCCgG1vaVM4h/Nh/
	 cN3tC9puOeA6a2+YfYT3VZhs/QPWoud8LUl7IJRdbRhTezD8ea9eazFG0gbvN6gICwXo8
	 IpnW8U9cbONCfaFbldgXn7gfo1K+vzQ6aObIiC/jj+9Q16uUAr1j916aeKDy032v/Ciyg
	 /g5EIPpPAEMDG9LszUq3Tl8U1e8PQ9dMmdLhl15D1+nrqeLCKT9AjiUsAGuNnZKVYu9dD
	 KL+wd+X66a2wMBXsuNgGiLr4L8X2nz15rAsMVHIe9ajjz2vtC64SVZp/btGNGTecxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sPYdebQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE071606A31A;
	Thu, 10 Dec 2026 15:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sPYdebQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C6C1F00936;
	Thu, 10 Dec 2026 15:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917320;
	bh=Rg9qCGN2tB6sA5W6kvYFKtTZgP1gMmVcG+1aVyih1YU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sPYdebQQJ2+sIOqumI0D91gPzaLejcJK6w/d87hvCwDhCzAB8BAVMIiLZld4oAGcn
	 88eTYBZB2NRnpeZxRJbmXfL/xwsKjcbtfrrqsiaaw5Mslr+YVDjvyfPr7kr4zJ+3B4
	 wonfurfgNMhHutB8uWVn/nhwipZ+2UZViQMtpQ3s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 149/443] net/mlx5: fix a stack over-read in the QP debugfs
Date: Thu, 10 Dec 2026 14:35:52 +0100
Message-ID: <20261210134024.015536070@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Aibing Chen <chenaibing@cmss.chinamobile.com>

[ Upstream commit 622f31147e578d19a509fd55fbbc68119c0f0c77 ]

dbg_read() formats the field into char tbuf[18] and passes the return
value of snprintf() to simple_read_from_buffer() as the number of
available bytes.  snprintf() returns the length the output would have
had, not the number of bytes written, so when the string does not fit
that value is larger than the buffer: the longest QP transport string is
"Invalid transport type" (22 characters), so with the trailing newline
the function returns 23 while only 18 bytes were written.

simple_read_from_buffer() uses that length to bound the copy to
userspace, so reading .../qp/<qpn>/transport copies up to 23 bytes out of
the 18 byte stack array, leaking 5 bytes of stack.

Enlarge the buffer so the longest string fits and use scnprintf(), which
returns the number of bytes actually written.

Fixes: db81a5c374b5 ("mlx5_core: Improve debugfs readability")
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
Acked-by: Mark Bloch <mbloch@nvidia.com>
Link: https://patch.msgid.link/20261122145152.1473-1-chenaibing@cmss.chinamobile.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c b/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c
index e0b0729e238c1..c7c2b9ccb9dc7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c
@@ -421,7 +421,7 @@ static ssize_t dbg_read(struct file *filp, char __user *buf, size_t count,
 {
 	struct mlx5_field_desc *desc;
 	struct mlx5_rsc_debug *d;
-	char tbuf[18];
+	char tbuf[24];
 	int is_str = 0;
 	u64 field;
 	int ret;
@@ -447,9 +447,10 @@ static ssize_t dbg_read(struct file *filp, char __user *buf, size_t count,
 	}
 
 	if (is_str)
-		ret = snprintf(tbuf, sizeof(tbuf), "%s\n", (const char *)(unsigned long)field);
+		ret = scnprintf(tbuf, sizeof(tbuf), "%s\n",
+				(const char *)(unsigned long)field);
 	else
-		ret = snprintf(tbuf, sizeof(tbuf), "0x%llx\n", field);
+		ret = scnprintf(tbuf, sizeof(tbuf), "0x%llx\n", field);
 
 	return simple_read_from_buffer(buf, count, pos, tbuf, ret);
 }
-- 
2.53.0



