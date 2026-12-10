Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912315;
	b=3OoZAlgZzTdqClbgtRZCkb150Sr/xrmyyGJbOycC0TPQbz/95L+8XDpS7mhXYnRi70aX
	 rEBxvRpE7kdvG/mhVGsWl84XYqJequgKk05bNB+XcqNf6fh7T48RayZO84TsV0pYRiw8G
	 aXNOlRwMxSzda/+/sj/6NWP7QEup0rmiFRYfAqVpx/SDjp4YD0JLak+IzUM3XcTDHNDKe
	 9tPTi/etfPXedi7maXJ1SQpP5Zgktn5sqj8d5L0vGyMotF4GgaKA9stXr0jvaHpkETHBy
	 lpH8B1xKUYFJJ9iv8cPgbU1BbAg291Y1Xdeaoxa6ZeI4O+g0rSeKyRPfg3GTmkx24rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z22udJIZPuwOijWTGlpOr8ctkJMccSTkfoyH5r0SGV8=;
	b=fDMlSFbCHPSCB3c96IzGzvSek1wfdLcX2Oj+aJZd7Z9IrpD7kdrYW2l5awMICUHG/NBl
	 wLA5Ena+TponmyohRSol3DLD8iP+Q7ScKANbPcrIDHTL88rgGTgCnHqkpQEd+smqxchNw
	 IRnm5ZO2ba1AbCiPQ2ON5rnPebrOfRMpqKSN3X3ibgGo/X7xKoZPIM806ItE3cshvjvtX
	 piBABiNed3KWrP7aTMMntu7ORM8GlApAz5LmYAts/zdC1Mo0ZPWBSGRKWKi14hRHInnac
	 y5+1zoXpSOyikZK3OLZc+7HtQB8y4kLraIBwDpj0qrXlJk63uT8v7SWYAKZ0zJl9KVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iNASjMoq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8D6606A31A;
	Thu, 10 Dec 2026 14:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iNASjMoq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B282C1F0092B;
	Thu, 10 Dec 2026 14:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912315;
	bh=Z22udJIZPuwOijWTGlpOr8ctkJMccSTkfoyH5r0SGV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iNASjMoqiRfkYwyBdesRwlh8fX00Evv+8yvMAA3WjlXgXIfT4KAgRg2R5KAyVYT1S
	 YwGAVY4eJTZ0HD/kU+VPy5voKHLqu59AFnqer0lNzUdzQvecxKr66QKZ7IFCAe4UQv
	 XsUL+mlLbmm1JrhyntJnmY4DNe2g+GMDIecSqTLA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 232/588] net/mlx5: fix a stack over-read in the QP debugfs
Date: Thu, 10 Dec 2026 14:35:04 +0100
Message-ID: <20261210134038.049349507@linuxfoundation.org>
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
index 1301c56e20d65..a7f16fadd40dc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/debugfs.c
@@ -462,7 +462,7 @@ static ssize_t dbg_read(struct file *filp, char __user *buf, size_t count,
 {
 	struct mlx5_field_desc *desc;
 	struct mlx5_rsc_debug *d;
-	char tbuf[18];
+	char tbuf[24];
 	int is_str = 0;
 	u64 field;
 	int ret;
@@ -488,9 +488,10 @@ static ssize_t dbg_read(struct file *filp, char __user *buf, size_t count,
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



