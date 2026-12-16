Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432900;
	b=yTyc/3iAg3kO+rTBtQSfcQto+6VagWjC1/2xHAAQ/bDHbMfYLK7dCJnxtL9T8bSdFN2b
	 e9FE1LwoQqFr9QkmvGP4JeoZz+hx2VkZstqeL4Hxhp9vu5j3ylTHmSZ823XxG2pRU8tUE
	 w0fLbHPs+T4eQUMY1H0g8RB5/epHfiQaSM/CDEnOX5ldTYALt23w/nmCnsMnCuAmlbql6
	 llU2dRPpAJDqVX34pgh9HBePG8HDIwvFP/DAkJQ+EigbV19Cdc9pwk/7ub30IlW2SUH5r
	 GkKvnelHzqIpNCqNV+nbLP+zJihQZm1sXWxgT9ek1Nu4TFWUtqCyiKoISykUT2Iohfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HU36MamVewRkaQxO6dwMW6UJMiE4eq/uds+7IN1c5UI=;
	b=a8Bo6qeSIUjtylecOo/T2b/PUEJuHu8cJUcqv49wbwtgtgixWSu4UKiwUjyCPTO8WECa
	 9ADrsrR1VyyLADN1aHiTIovafeWY08RVMBYvUzww0jxVXVePS+gEWVeAnXD196bHvxOA8
	 EtWf0OU4Lzud4ELTbC0G6lZoNm33QFbiIaRxCzFrId+zt6SWvCzaBL4APN3hhAWT4z1Tp
	 b7enfZd3LyHjlTjivbOkDTJZL4C66lVKZCSEjV7olfKWeGEyNsBaUUqF41LwHEAeLRJ2t
	 ykvzHV5rCDxj9buiDo6anw7YIxdJ+A/x8Te3l8MxvP2VpIIxXvpuQ3NbFlbyI+499iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYdguZut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0B4606A324;
	Wed, 16 Dec 2026 14:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYdguZut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9411F00936;
	Wed, 16 Dec 2026 14:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432900;
	bh=HU36MamVewRkaQxO6dwMW6UJMiE4eq/uds+7IN1c5UI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UYdguZutTtCmZnkzT+WskXsceSEhEp6tMyEhyfiKQ1ftI1FVeUBkHPg6DPqS96NO6
	 pf42z/wgIIfWgd3X5jeimJ4ZOqr+H1S0eT7VQ24xd0a0BcMP8hMOJUkQvcNVFCepwa
	 pVT5en+jf5eRdWwMB1NvvvOBmaGaLak3fyU5wHHM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0014/1124] tee: optee: allocate a bitmap for all valid notification keys
Date: Wed, 16 Dec 2026 15:35:55 +0100
Message-ID: <20261216145343.071405590@linuxfoundation.org>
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

From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>

[ Upstream commit a06ba9d002b09160f99b19996ea244726765811a ]

Notification keys are checked against an inclusive maximum, but
optee_notif_init() passes that maximum to bitmap_zalloc() as the number of
bits. The bitmap is therefore one bit short. When the maximum key is a
multiple of BITS_PER_LONG, accessing that key reads or writes beyond the
allocated bitmap. Word rounding masks the problem.

Allocate max_key + 1 bits so that the highest valid key has storage.

Fixes: 787c80cc7b22 ("optee: separate notification functions")
Signed-off-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/optee/notif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/optee/notif.c b/drivers/tee/optee/notif.c
index 6e85f2f5c516f..3301109536e4c 100644
--- a/drivers/tee/optee/notif.c
+++ b/drivers/tee/optee/notif.c
@@ -115,7 +115,7 @@ int optee_notif_init(struct optee *optee, u_int max_key)
 {
 	spin_lock_init(&optee->notif.lock);
 	INIT_LIST_HEAD(&optee->notif.db);
-	optee->notif.bitmap = bitmap_zalloc(max_key, GFP_KERNEL);
+	optee->notif.bitmap = bitmap_zalloc(max_key + 1, GFP_KERNEL);
 	if (!optee->notif.bitmap)
 		return -ENOMEM;
 
-- 
2.53.0



