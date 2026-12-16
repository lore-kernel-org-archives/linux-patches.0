Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439632;
	b=3JVPsZQ6p+WKVm4K9TMaQBPBKAzjDwqdVHi1XlKyvyoEUrtOiZRYvIsYaWKqQdd92xOd
	 dZeXKCfFv9537HTKIVfA65kkdPzepBrluwz5v2UCv8VMsZR4VDAc2btcwvwfpv6Gn1rM7
	 6sEHixvA9+qvLIs0sq97+IhZOoWg38FRYa9qcDMd93eZzClcZPAs5uQ4FmTJLQW0xh+QW
	 wctqXBD194Ba15wJEZz4iP0TxIkXi7EqD496mS84INyW6hn0TLePsQPdgl2skV0Mv81PR
	 beMGd1Hf3aMDg3ebVqujrQ6PAoMJc0Eeh2CX1y9lSnxtchLav+5thOUblDqY4OPkSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZaMNm4WrQy89bWRPGe3SYcLQWLhuatWv2Y92eRqQPw=;
	b=ahyjI5PXlj1zMzJhZFyAgLzZVUu0PsI7FYbLFuBkGXynRLqLCFC6OG4+GpsLLy/PXagx
	 Pdps2CO7f8dV2ymp8cNkQ7mrL607LWqYOLeaNOiIbWoA7LK5m9o3HCKRfnMcGDdER1klb
	 HRt7m3nxkq6PQud8oMKBSw5k+/CN6jQ3THy1JckiMUkrQaQ8e+a3gub0f3YMm1n4FZw/9
	 z5WOONtRpudrcPwUsOta+SnXik29kSGjjKcZ/r9PNI+0FHhPAajmCzZCa00P0SeU/pXlT
	 uovH8hDlOrEprx3rKa0HurNjFPyR7Zx8JofbFDNlowIiFQSbyqlLz/fTt8MGgSUFXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wdq9nJQD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0B6606A324;
	Wed, 16 Dec 2026 16:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wdq9nJQD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E101F01566;
	Wed, 16 Dec 2026 16:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439632;
	bh=NZaMNm4WrQy89bWRPGe3SYcLQWLhuatWv2Y92eRqQPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wdq9nJQD3GTrsKyffQhf7USZY69uz3682I+HyqLkm89HOvn9sWCMoTwntqFfnx2Ej
	 9N7uUt6LDOZAAQOM+LqWkP9yEHHh1DYHpgi8NIkmHCulcBE5FQ67kFi6VQCmGm6H6N
	 hMRKmL++u6Zqnn0y2KweYBmR98evZQ5KQZjCpZjY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 767/986] memstick: ms_block: dont erase the old block of an unmapped LBA
Date: Wed, 16 Dec 2026 15:50:26 +0100
Message-ID: <20261216145347.303760293@linuxfoundation.org>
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


