Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444470;
	b=uwK0GoS5flKoLzfJ3/t6d4BPaggAsZdSJj/ca6qb6RHCMW92P1ZJm0wEpk9Diyk7Ixz1
	 zZT74Q7xCakUl2sLfeO+qfZRQtHSt/cIwXIiXdUJeQHECn7dUs8DCS8Ov2B+PXhwCiqfK
	 xxx85e9EIMwlAvqoSHdnxSM7reGugCd6kdBo4dEGPTASVINz50CF2UWGbe9N6OYUDzR+q
	 vNRFWJ4LHG8gxgUD7tFPee+Czw6S5zv7s+j0WByagpBWvRJniBjyj5UzEumbzgIU3hJ6l
	 y4SQVhUWVCoBYioHNp/us1vISxCry/yu1/Nbj/VpG35YhTIENTjZxy4y8jc5hXLZlrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7JkodWex1dAU3YIL7N+j0JqIZ3RzwwfYl7wdC/3Wzo=;
	b=g566kL4fpYwhDZb6KeXkfPtrGp4JTJVgk+69ez9uwoVezg8J+d3tSeoRzGyo/GW6hhsc
	 5ZO3yxizu+OdWDLYbjp7LBmqOeQHWilRo7o7AA+zkucEjalkpq2Oib7G/uGxmbgYSW8vq
	 mczLrjYxmxryjYNafEGIW1fDpEyQ7x6gY2Iox2nPn7HZmrO3y3WTh/1lUpraQm2qXIqOC
	 TRJQ59asLUyPw1w3tBDBzzOOISeq6kQNa6nVmfaKPjrxNsWWOxYlZ1uaQRu34nUhkoNC5
	 LF6UGsJ1+XjGt5bUMiCtN5BMYlE0cv5gFMavKTZ5kWWGEBy3WaXB7rQBlfWOexxbW0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C2YC7v8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6387606A329;
	Wed, 16 Dec 2026 18:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C2YC7v8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2981F01567;
	Wed, 16 Dec 2026 18:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444470;
	bh=C7JkodWex1dAU3YIL7N+j0JqIZ3RzwwfYl7wdC/3Wzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2YC7v8pVgrn9hs2/r3FfI00MlacBB/8YKCXhLcSs3CBSmIML5/qoYWvZg+/CnH4H
	 csbwwL2jiD3O50PHJMBlvG9VqkWsILv0uRRV+c/vmX48H/HAARloqAJOdRiGOmWmX2
	 yANlmbQtRvFlmu7Le214lnIs0QcLUW68Up7Ddvz4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 082/540] tee: optee: allocate a bitmap for all valid notification keys
Date: Wed, 16 Dec 2026 15:45:39 +0100
Message-ID: <20261216145248.359492337@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 05212842b0a50..31c84b4790bef 100644
--- a/drivers/tee/optee/notif.c
+++ b/drivers/tee/optee/notif.c
@@ -110,7 +110,7 @@ int optee_notif_init(struct optee *optee, u_int max_key)
 {
 	spin_lock_init(&optee->notif.lock);
 	INIT_LIST_HEAD(&optee->notif.db);
-	optee->notif.bitmap = bitmap_zalloc(max_key, GFP_KERNEL);
+	optee->notif.bitmap = bitmap_zalloc(max_key + 1, GFP_KERNEL);
 	if (!optee->notif.bitmap)
 		return -ENOMEM;
 
-- 
2.53.0



