Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442116;
	b=YuoRXvq14s3JQI3rLtyfNTFk9B53hzjzNAOhsYTLVDjGEJb/H5TvJE6RkfAekfGLiuWg
	 Z4IcXvGJ+7xjuUb4FOrd9Adz2Jba64/Ys4HuWt354RrjsMLLTKBRUIw2Xc4CsfYevHJ/S
	 y0qbn9OaaFWfwW4Syhzezoyj51n9pW0TLJt9B4b1BawGKcr5dTMPFX4I6PBfr4MIGPRDD
	 7zjSfd1H2TEZsV0m7pjaK2YRJINQU52VwzEnJFCKjEi322SNjjKOuNn3zlHPAUrJ9Wi6A
	 FDThit6vh30nFnbYLRFT5R4Arum3luVW0VfeJsnkjwt7Y7pEeyXYSUxIyU30yALxfLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQ+jdXJIN9+QnWNEHOc1OO7UjFpRk7iuZjGfaLTbT2k=;
	b=0LY66Tu9FyNWHfihx8tGNOrTDYjTexaD45caN0Jpb+RdRCBv9Yu30Z9G3IgCgfShc8nk
	 DYbkI69QoWqGl8dbpl+zYI60B6khORkd7Ka68EcTTWwcayuYzYfQ/WxyptxEdxaZ9vhWJ
	 w0IzDcmvvu2ZM5GStCYTSJTUGHQylYMUvGuDAoN4W90kuqoezmt2UdN2zs9P1PGj1Jswh
	 q7KsqzUY6KCKCWD6Xk4Ghma82KagofeAYvmhfc92z+9xJeMTOr1+RZvXZj4uIGlvCDt8y
	 RjsE31ARVz+R8lrsSt7mu9Zl6MVcu8+o87xywZQfLvn5nmjdFKe672ok9vFjd+U9Ziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z65ttZsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27484606A31D;
	Wed, 16 Dec 2026 17:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z65ttZsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2311F00936;
	Wed, 16 Dec 2026 17:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442116;
	bh=hQ+jdXJIN9+QnWNEHOc1OO7UjFpRk7iuZjGfaLTbT2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z65ttZslzPkzZuhQz0mE9BgbhEKKMXTqwYXYpNMyaGEs75Es355sVdjkoNh1NRgCN
	 Om9Dz/kl9l7WNe5Da3lB1GwaJKOZZQ/KG8MinhkWHFdeI7zWG6mKZAbbBe01wAoEr8
	 MzzZEyILNMHVlg/pBnoAnIwgDJvnxSPbFRisTWLg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 665/747] memstick: ms_block: Fix potential block buffer leak
Date: Wed, 16 Dec 2026 15:52:15 +0100
Message-ID: <20261216145323.336782096@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
 


