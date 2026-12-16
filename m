Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443946;
	b=emz/HaNd3fbNQwWaBr4TOks1Uhuwn2RQLnil7XUZojUDFngnKqAYLqAgtf/XnIvE7SPb
	 V3mDc4SERuHSkhuCsE3IKPsnH5Jez5DUlirW2VHa5itr3dbEgHCyNSPkS8OdDvIfsGqAr
	 h5/dM0yATvH5kou7F3lk7YU3qtWnlV44U+Gr+x8zI1f5LrEVdAP892GfY/Rz6GrzBqV+P
	 XAE5rOlbLkEIVzv8tZ2nOtYUAve6Fow6wDw73+ZwUafeYxBLx01imFa3G+hfv+1pfSiYA
	 p1VBmRIU9hhAE4pTYznG/2A9yBGOesJFkYA7FoxG92Vd/yJ3kx9iyRxJqmMcWmFFX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i5FkZmR+gqVcorVO6T76iJTbRmDmX2z8U8brKgCv39I=;
	b=0wt+Tg3UYqreN2r+4SX1ympruS3haEkjceFG6uwpyvo7tYKakP4oGGyw91yp792aeDrP
	 qfucv46jEkQCqW3Xc/fluruLxPP0V/qryfBPI9mKSCJGnUVFlSL+rmQmA+gs8RxOYaKeS
	 SMGf5YaAbqOk4qycbc1BNXa0CsaLKigna+/2lIYuUk5lNl+Mr/2/ptnsGsvmW3Djm65Pa
	 zvarn9C7X73GV4bUKxe7lIYlFdBNPS1cAxGo/GnemUZ442dfn686MobG+1Ugn+PpB8J0M
	 3ktRySgk/OJ4NSP2zaEyrx40PTkS+pNXVjlIhWit4F4TuTB2iX4EoQn+M2NHOV6+CMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PhwwVQ74;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98395606A32E;
	Wed, 16 Dec 2026 17:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PhwwVQ74
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9A81F00936;
	Wed, 16 Dec 2026 17:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443946;
	bh=i5FkZmR+gqVcorVO6T76iJTbRmDmX2z8U8brKgCv39I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PhwwVQ74j82sOZ/tABRppWRl3Plk6B6F02Zo0jsQagG/0cDwQocW8UA6rPrbflCZ6
	 9+m3+MeHgEa21zF2zIPrHhyp/llvOsswo31YZm66FksItH0rAZAJrdYcySn4lUPP2r
	 S/l8KW3MpmLs+rxEdLVLZ2Ja71du6bkzxD7QmdXs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 565/631] memstick: ms_block: dont erase the old block of an unmapped LBA
Date: Wed, 16 Dec 2026 15:52:21 +0100
Message-ID: <20261216145309.233257234@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


