Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436768;
	b=px6kZ88C6qKkf+N9UeHtL32RUdWBMhbR0CJYrZS8vlY78InnG3qIUtyTOWwvVzmcZkmh
	 4ntNsHbwjZr2cEG8awpJVh22BsU7y68v6ouozdKI8bdfg96TLDe7UAjk+VpiIDQepj+/u
	 qEwv9zFrx08ljB3l3/a7S7OD+R/6+q61J5/YLMwRxlLtOCfrm/s9n374l3YRQXNAt0XUF
	 M7wGUsMI2VtebyBKJV96/EdBLh/meDXjGr6iDMw5b2+gDs7PJX6TbTFcRb0+yGgPSqh59
	 mtY5xHRlF4rDiTxkC6exXbHJfknnL9Df7Qga1uSbYeKsNWhUBhGu4t0k9r7fu0o3Y5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VIuH33U8NFnUJ6McOSxdR8PmqpLnctl9wykXaZ3ADuw=;
	b=wnTsNJZH6cR6vxZDFMsIdanmRNuIIsP/9qDwQCDwKZ83no1AuOBGt9qzB584kprEzrPp
	 cFfeBGDhNhcbxXAeBT2TSt7xyFRjaZxPQHbcP1zQcze2jyVtizkH4xILdNJyuxF+hS3Bq
	 aJDRh7cioL1rZS0pT9b6MWja8UcLabfIDuOZ8apKnP2y4aY+AWQ0mqxI8UWBSl2j7Vowl
	 DjPw9Y8nArmBebeHoiobM27RtvWt8SNOJb7OoqUR64/ggX8E2m4i8m3+P2RjXP2YFi3XA
	 E3SHbnbD8oKNEfZukqlsueYEZJIE/F5cAkqgBVaqapoP3GjenCsz0mdUTjOlzZFKgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VD+bQ2y4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3CA606A326;
	Wed, 16 Dec 2026 15:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VD+bQ2y4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAEFB1F01562;
	Wed, 16 Dec 2026 15:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436768;
	bh=VIuH33U8NFnUJ6McOSxdR8PmqpLnctl9wykXaZ3ADuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VD+bQ2y46t56PGU3i2cIS3d8Hy6CPoO6BJhCM0aXutg/SWxHwxvrx5rD00/d17aaK
	 c6Py21AZUPyoSfvfL2EMdK7DDBNIbgI9VO8Ihe5MDI5sphdKZegOlSOsRUzoNWkSqL
	 Jw5nhgC4GH5qENjJ+6vBzqpKiC0hHzb8UQUqu1jM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 050/986] tee: optee: allocate a bitmap for all valid notification keys
Date: Wed, 16 Dec 2026 15:38:29 +0100
Message-ID: <20261216145330.771550975@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 1970880c796ff..9bc31e0d747fd 100644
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



