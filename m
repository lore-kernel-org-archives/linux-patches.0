Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439629;
	b=HD2t9KArmO41BnLHA9jat3avssJsXNG9iNUwBbnt/Xt01HKV9XbU+jVkzbTwTATN0D6U
	 m8sammdlZkqZ5/XDceQa2uWJrRTiHMUf6EL0sMHedGs9Oj3RHuo3aeRoaYGYCuOUeIzRb
	 rcqaeN1RbF9Bv4toKdT0HANO0uHg0LnkQ/zkPcUqdUpmL2D6GvFVFlMQQUnsB+OwQNaaP
	 6EA1DQOWcXgaDq8e/yfpbpg3i6P9B5TmiQ0i0ikZ9OV/535ISWlCaBWztZ9z4TjYAogSJ
	 FqmZNOu8mcFDaHOnOVCBtpFcoWS+f8bQmqzw+02cdefU9sdMxk5n8tpbnbdrXDMb8GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQQoN5cFsaAZVmt/LT2ksPS7TV4g1tmbl+QSLnseBjU=;
	b=MownIXi92/vIgO3FsGpWFJWj56sfPVcNtIvPs4p6fEJ/E/5BuhOqS3D9QISjP+M0MMGn
	 GdALTgYAldZtv9UHhvFSiRUU2ODaYsghYhP41bR1qOGldvhf79TrMxDfc8cDav77Yps4S
	 /BDCF2P8N9VbIR7pwkOgJdOCG1CAQBiSx1MosjDgdS7ZCyy1UqNuq8xM2ZX4hzici11Zv
	 VgHpPRq49NaVL+h3v1POv8TfWNHYSWKubM5ZjNe0wHC/ijGxNyT0WZrJKyKyL4gHjYLsg
	 VHzLkZ1DuBPPjg3/4hL3y8Jc7zAOZoyhchYI2F7aaangI6w4gdi4+GKMK9IU4VO3ngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gRWqvndV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE11E606A31D;
	Wed, 16 Dec 2026 16:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gRWqvndV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74E01F00936;
	Wed, 16 Dec 2026 16:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439629;
	bh=AQQoN5cFsaAZVmt/LT2ksPS7TV4g1tmbl+QSLnseBjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gRWqvndV6rcYX4rba5anWcAwXAPnOrV0niM20yBm5MqFVDtaaZDymGEhB2UjjG280
	 u/2e8o+D5QDZlLu8ysFcVE0Xp5q4U0LpHcnotgCc/tZ/N/YLM08YM6Ukyu6DU/ztfI
	 JBFUoVEJvjdYzU7T5jKT/du7wQ7B0fipGDs3s900=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 766/986] memstick: ms_block: Fix potential block buffer leak
Date: Wed, 16 Dec 2026 15:50:25 +0100
Message-ID: <20261216145347.279492547@linuxfoundation.org>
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

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

commit 5f68338613a7f1ec92abbc2f87df1b8bac46d564 upstream.

msb_init_card() allocates a block buffer, but msb_data_clear() does
not free it. The buffer is leaked on probe failure, removal and
when discarding the temporary card state used during resume.

Free it with the other allocations in msb_data_clear().

This issue was found by our static analysis tool under development.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/ms_block.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -1950,6 +1950,7 @@ static void msb_data_clear(struct msb_da
 	bitmap_free(msb->erased_blocks_bitmap);
 	kfree(msb->lba_to_pba_table);
 	kfree(msb->cache);
+	kfree(msb->block_buffer);
 	msb->card = NULL;
 }
 


