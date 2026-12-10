Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916002;
	b=1MH+rj248JvgDA82atzMLR6VsD5tP3xHVfVz6YsxbOINze0g1GSp4H4Ra3sJ+IA/wZu9
	 Auf9nCRJ6bCF/omXRCy3i3nzKlIJ5Fp3LfI98norifAXEDOWOJpqwFcA7IvKxjk2pbZeF
	 1POsqwYU6nZpNA5HCpiBkA3SOzeAE/UR+lZCdlfTqNS9DW9R8ZkTYtWr0NO4bAcqy75Kz
	 BfNsIqCKgw26OgWdpQANWDbeFH3Gulw61VOUVJ+lyzU+3PsFrIX3WK9ODkDtF0t1xpkl8
	 0tKFah5h0lILHbJOtBhaHV/BJR5f86aggJRUQH0c5f22V+GNf/1X4plts6yOLL85qFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916002;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PstgLo+pG8XG8sKUGcw8UTfacFape+Bupkxg13u78rk=;
	b=0EUFNPFwlwOmGUA6tcwM7aIBC0SraPYNEna3w8AcndnD9KivGCSk0ox5wFI6GzxVDEfd
	 e3iVxsaEOyhqWGckHNZ27F9E4olwI9Ayo5puMjj4pcHMHo5PU5QKAeTZCBM1WXvghpZv4
	 Rhl8v2d3tYl/CX4XjzcTaW5w7IaLX1o1Klyhml54dAA7scjQAJI2Yg8mseodIa7yR40Fe
	 +IsjqtBzgfV2Bs7+VaVFU2jEK8q9gkYfjtWzOEo9kiLeWo/Y4Z69l7iSJpJoAsaKLbFhY
	 TSN1vhPqoM9rMhy2gk3l8xYBHpghlCpKgDELQOdKMIxqHGYNwpSU7ntNMFUOmXqLRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NylzVjIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B16606A327;
	Thu, 10 Dec 2026 15:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NylzVjIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F16781F00A12;
	Thu, 10 Dec 2026 15:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916001;
	bh=PstgLo+pG8XG8sKUGcw8UTfacFape+Bupkxg13u78rk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NylzVjIvUsIFEl2GH9BVukKL7sw4da2bcbWpp/nMOQZ+HpP9LJ6wEeHuaWTx5y5/F
	 FKPDUFWLBjKp04svk8nHTxbMw5XXgEYGCzHYJKqHY3alcolVeMwCSJa6rX64PsPLaM
	 k7fvzUlV8cAvijZEtmXapmunp/43xMtzMpbxlPGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 189/502] net/mlx5: fix a stack over-read in the QP debugfs
Date: Thu, 10 Dec 2026 14:35:37 +0100
Message-ID: <20261210134028.217275353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 09652dc891154..5cc27dafb5ddf 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c
@@ -450,7 +450,7 @@ static ssize_t dbg_read(struct file *filp, char __user *buf, size_t count,
 {
 	struct mlx5_field_desc *desc;
 	struct mlx5_rsc_debug *d;
-	char tbuf[18];
+	char tbuf[24];
 	int is_str = 0;
 	u64 field;
 	int ret;
@@ -476,9 +476,10 @@ static ssize_t dbg_read(struct file *filp, char __user *buf, size_t count,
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



