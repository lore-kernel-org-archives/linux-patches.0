Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445649;
	b=wk+KI+JRmdTYa/bi7EpNhdGU06eQE6Th2yORPG7qv9P9tUX+1/U8Vtrrm8skYnCp42HT
	 HnPtPgRJYy3Noou+1rU8SadGZyAMxDB5tCJTaW0Q8nmA5kdANEoEaQzF4c2ujlc+HwYP1
	 gzPHJZyrncN06Nmu95m4a1gs+/MTSYD/39C475kcj8tHRzb+/gLHRWXpefDKvNIRaiTK8
	 ByqeV4Q/YF2+8sfCGQ7ClJZLbOPfKmpg9THaciGZ5+rU6UajwTLLbko3xtOhXRbRQBDKv
	 hYSYVIfxpY4Up/mM/AXW3m9gqyT2txsCgdJ9typFTnhmNikymTCTdgfGMrbQOF6ThUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vLoyw0mpP7HqwETI6SdZXyzqaoi11Hw4fgbkTyGWQkw=;
	b=xr2T/sbgE4ml1d7/Bh62ql079536pTP/VRRkv6WfKJB+vUbJ3LYr7ZcCh0OjgLa7xonZ
	 BxU9JOUQVqGpxOOEc/pQsCwMda/Rzl9B5Pm6iGcdP8rSYzJANCyWywQBtLJDrh28QH2kD
	 tjYm/cb2CQ0gsF2Y0BA3zgDtwgGaVPcVu3XMKJn8LG+dip92MCL+4WL2k26gaq5rKFZX3
	 iFJNxgICu0kJzUuUVHaBoTDEMXxPr2sDM8kyhLA8yTmnVFn+ciui6ZWQ3bpopIYJZl8XV
	 tcJN5MBmNCS8xKhHVubEiZwr0ynEdWDptqm3KxIx8NCY6X2SvtkjqkBEmhZ/eRmiZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CyiD0Y+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B01606A31D;
	Wed, 16 Dec 2026 18:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CyiD0Y+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60AF91F01562;
	Wed, 16 Dec 2026 18:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445648;
	bh=vLoyw0mpP7HqwETI6SdZXyzqaoi11Hw4fgbkTyGWQkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CyiD0Y+xKfCV+8bHt5Ni4P3J4b0irgUWgWLYl+eQPk18vrQsusCw/3kKjIz88/ulN
	 Yb+OUSYeUF6ECpmnjEKqRrhkTrQUWN7fkGRKvgaBTMon8zrcUf/jMk+68At/IpDpF7
	 6FNIOo+NjDMseqldqsV+1GvzWIGa4wzrD59ncILU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 496/540] memstick: ms_block: Fix potential block buffer leak
Date: Wed, 16 Dec 2026 15:52:33 +0100
Message-ID: <20261216145259.918630288@linuxfoundation.org>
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
 


