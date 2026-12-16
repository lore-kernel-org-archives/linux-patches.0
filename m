Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436125;
	b=HBjDAURBDrGV/xgAH/e/iF7xkCbJlfYWHeHhe2zqSIPNt8mrBLiuuZ9LPW0wR6dFoUta
	 jGc/lfg55OLnuwF0UL52u4mnJZFy5SsK88uYaSTyhiZBbtImeAiUTwtzFgnAqR6HbT7x8
	 61WNxH45D1vD3uJA7jE5z6DvivhlHeBOnRL3BPOYMMdHmATPYsU7mlkD8Pmg1KHA0VrgO
	 /wFYvyf9+WUcmsEd+/2k78/yyAqKvU+YjXHt3yfpnhmUAN2x4G2SVC2YueC89hK50euSH
	 6J13kqOo+W1cscvlwBfjTrhjJSO6MlgnUBrr9iyXQVeM06doQIUDoJPIMAH7uGKQjOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bl1cymxLtKYdhQzx1z4mIIhB3RFe6kLWTlazEnXVv8k=;
	b=Pc36hdgKTaT2BGJK5Sxc0uNpzwyS/VQWtm71WdpWSS4IOa/4GPUBeO23+Kdhz6eVLhD0
	 n3TiuAIs7N838tMqnGVCPb06HTgq+BL+buxRrnryQ52XOffJEgSQuVoiuEngsUmF5LAw5
	 wL89vyYbpgqhHP95AQnjdvTrpsae25q+Sb2KA0+/KgwMq7hiX556AJ+m1CZTtxjjBfCxO
	 hpO2HTiTyuVJrqGoXaz3CxKyd3AiEp2xTdOQXDZbVOEDBZF+vnZQ7+VcZRbCMF+hvM5oZ
	 +OSq6La0ckI0nEhUTor3SXAEZ6gijfR9Su53nFloCy4bBVkdIxZyHxtX0sT5QQTZ+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sb4aPU2h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67D0606A327;
	Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sb4aPU2h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255B21F01562;
	Wed, 16 Dec 2026 15:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436125;
	bh=Bl1cymxLtKYdhQzx1z4mIIhB3RFe6kLWTlazEnXVv8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sb4aPU2hfYhp7Wi4MxeiWIrgcg53cM/0Ph4+3bgWO3pFSnCgKQa35Jk8RoTslRdGH
	 MjI12gUI3a6giRiuHt7YUqY+5aFYO1Kqp6uH8Zk9CWdAJ5gWAQUEgE/ltYYE19OZ2q
	 ynvPqlGIJJ/6B2MqPPKiNTZbd/AImbTXYlmmgDic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0906/1124] memstick: ms_block: dont erase the old block of an unmapped LBA
Date: Wed, 16 Dec 2026 15:50:47 +0100
Message-ID: <20261216145405.489896213@linuxfoundation.org>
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

From: Ho Jie Feng <hjf3108@gmail.com>

commit a4b78fd9dd7aea9fe5a4e471de883b81563fc3f8 upstream.

msb_update_block() checks for MS_BLOCK_INVALID before it sets the update
flag on the old block, but then erases the old block unconditionally. For
an LBA without a block, this tries to erase block 65535.

msb_erase_block() then calls msb_mark_block_unused() and sets the bit in
erased_blocks_bitmap with pba 65535, so used_blocks_bitmap,
free_block_count[] and erased_blocks_bitmap are accessed out of bounds.

UBSAN reported free_block_count[127] on the int[16] array.

Only erase the old block if there is one.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/ms_block.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -1149,8 +1149,10 @@ static int msb_update_block(struct msb_d
 		if (error)
 			goto out;
 
-		dbg_verbose("block update: erasing the old block");
-		msb_erase_block(msb, pba);
+		if (pba != MS_BLOCK_INVALID) {
+			dbg_verbose("block update: erasing the old block");
+			msb_erase_block(msb, pba);
+		}
 		msb->lba_to_pba_table[lba] = new_pba;
 		return 0;
 	}


