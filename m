Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443941;
	b=il+mc0cARTE/hjG9U+w+80RDp4JUMYdVhxjGzTvT4YTVLw5MhJAPneSVE1t4TMoCwyqL
	 ykaMgrXpzTJnbCQK9M9iUI5xMkYcb5OeBl5nDKy29V9mFzmJ7OyGAMM0aSOnEbYA7moPl
	 vpg2pq4VWwrmw0JRLLN5SuBLWRT6Z+JiZLKALqn6dAS7+AqaacV5MkuCW5Bcu7NKFUjvV
	 KvvKvyuvyK5ehvlnTIC2qcmzJ7sd1dEGBjouWFi8s+ysfub26j4CQSb1ttuzIjBG5wunS
	 LSZUC18R0J52abR1rU0vp0Q6FujK9g08bJwD138SVT2OuRDUwLb2uPUrk5dhTptr/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x1uBZWAyuDGzSB+UYM6R3RQYY+/KnPDjGTbL2DS0O/o=;
	b=pdsJkSqG4Nz6vgPRymrtC4v0SDD6003q0N9eWaynDHFaInWw9dhsMcfzxM8W13N6VeV/
	 MkRsR9uvvQdIEfntSY9F0A4OHcUZr/65htOaFs4nL18XchHzScSi0ZVttsUftAvmMSdNa
	 AylA3A0QDlpVKAJ0TlFoifTbn3jYJBAMuTwVkYBpG/I25kHah3ORV+wAlTijsYdyu1y4Z
	 02UtXAuaDJ1DTEZQJwPK1dib4EayEmjdVv0iC3fWENZW3EcCNykfF/tI2oNEHIX2V4Vqo
	 F0ym/LQvS97upY1ZjfdwbgfPlfdiecxUgI01AVN+pFjw7cxOZM77WkwrG7sqY/f2C7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KsX9INtj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EBE606A337;
	Wed, 16 Dec 2026 17:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KsX9INtj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ABF11F00936;
	Wed, 16 Dec 2026 17:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443941;
	bh=x1uBZWAyuDGzSB+UYM6R3RQYY+/KnPDjGTbL2DS0O/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KsX9INtjFRmHfbsrzkJf+OIIN2TgmWEi6p7FSUp5yWY7Hj4l6QdF/hNa25nOl4E4d
	 zLAJ0kYvbLP2Qlj2efv8mzBhIiGT6nB+4+vp6G7BOubCGIFqIo8/LHjKeuoK3JCF+u
	 5jBO6N7OMCf3N3fW1zdfulyQucKkZ84slWWgNPCo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 564/631] memstick: ms_block: Fix potential block buffer leak
Date: Wed, 16 Dec 2026 15:52:20 +0100
Message-ID: <20261216145309.204780319@linuxfoundation.org>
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
 


