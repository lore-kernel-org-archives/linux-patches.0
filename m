Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445652;
	b=DaivGsj4x+Ko6OHvjdg+0yGnuWjg7DqI3hXOUCMVsMOymYip+L2KhnFKUlIOB9bsC7AI
	 cS9GQy+9xDGmRBGUoLCVRSJs2TRq+TlVZjOjy19cJBv5oMT9TjFYiiGocZRc3yHCrElZp
	 /69GYTgiz+pITKwgth2sgqn+nDYWsWuEGmvZrqPAqVytpgLpD0RSsvNIbufvjoNS0OJSx
	 mCkMys/MpH9iX2oI/ZHQy345rlBlM9eKY4kVxFq3OWF0GMQZmHYNHcmk4MVNrzH17gEBa
	 D7VWB4D6suF2fpUZA/focOspuLV5RCEJdunYwxPoTfp4iGl0+xPetIXDFa6ZZI+WwmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PBDOPIco7GlHJi/JkC8WZNMGINo6dRGWZ8RRAfXfY2Q=;
	b=O8BTCT4tcsF/voTJ3g/31ZQnEmdpMApHXs+N3r2AlyPaZSJhgs6dCRWmslSuPIxkc2q0
	 hVfC6dU7JIJLMNrSf7SSeJuwjw5Ixau4Fy/LmOAtWHFX5tkF1BEBA+dvKOmui/Qx50HEe
	 TpJm7YyOWslgAky8sbZ3JboXa4lQwLgHxM8B1HjIyknhLg0yNau9eIRQbf8JKpp3kFGMW
	 w0Nr3PmcnfhsiygPAGEAr9oURwD7pvnUNxakQBJVL4B/l5vrdjD3V3LIM9twlFHlrslgB
	 GptE8JW9JYM2iKvMjpxF7SR4BoyirvLM1j/67CUyFCrWAo9zjWlYOVZTSyB9lORrFjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JWsadlhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BC5606A31D;
	Wed, 16 Dec 2026 18:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JWsadlhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2031F01562;
	Wed, 16 Dec 2026 18:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445651;
	bh=PBDOPIco7GlHJi/JkC8WZNMGINo6dRGWZ8RRAfXfY2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JWsadlhLIlXCG0jT0qZLVNEkTsDVm7P05fuDS+LUXBNp49Ko2GtS0Gu5Ynpo25WVL
	 YDfHqsg7XsKXVPsoxMiV3u8D2T/U/WithwEEWjk8O2yh9S+WxrSRj6eSfaJuFtLYGt
	 1sDIjP+tDgwGC1UmfMpQ8YCoH6dqYc4e7q5EpjP0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 497/540] memstick: ms_block: dont erase the old block of an unmapped LBA
Date: Wed, 16 Dec 2026 15:52:34 +0100
Message-ID: <20261216145259.944920324@linuxfoundation.org>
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


