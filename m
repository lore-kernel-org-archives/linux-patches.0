Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436123;
	b=kAUGiH3c9fucXhyMxAUsLAzcLnGCCuzHCcKZnsTCkvavimCNhg5tsYYU7pxF5/3a0+I5
	 Y7U8rzLhO2aMtwbt/vadr60MoMyZD8ujyKuGz1786spylIiVkfAN8Fdb/5EVAAkeGHdK0
	 EiiiogPQ6uDStZottb9UaebVIWhRbUjnhIpccYRN128TNdh2+7hzoxn+ATSoT3OsqZM8m
	 9mQekg83kckX5g8DpMEbZVmUKccqoCq/571hjvPIwDd6Sf0p4CXalAp5ycSq7bG/kAjp2
	 YqVaeas2lmL82Ot/ZcPNqWReSZwPD7Adw2RvT1bUBEf1OF0SupAL1/+h35QHabuU1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jq0/MMV2VLuZJNGtdn3s5lpZ9LXr+wBGvj+nX7H2kSs=;
	b=nTAtGfcElZ3y6hHPW/HymbL5OJv9Q2P7PT4JZC8EmOa24ThGovA4Oy7MC/oBv25gGs42
	 2QqkWJrUc4fDUkmDkhXcTFOKWDUHDYm22PSuseI/CYidmvJXLdM/ikpZ0cGhY/Q8Xm2iv
	 fzNYxBRu/fLYgHamZT7hEW88Z1vbWgQgeLkI4paACg3W5ieth8U4GMBrLw2mk5XU0s1rb
	 YCU69KOYv/JCTPgIHQLro4Vg7ohcGHntagFXojpvK/x9NNcZPva8rfxgyQRrBq7ppOjVe
	 bUeXtkcw5U4QLTs3EgW46HVqSmFiU6tMqjZn00lSF8ATbwKfq9GLA2gZYoZBiTUhg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="x+KD9rJ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2ED606A320;
	Wed, 16 Dec 2026 15:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x+KD9rJ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B55F1F00936;
	Wed, 16 Dec 2026 15:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436122;
	bh=jq0/MMV2VLuZJNGtdn3s5lpZ9LXr+wBGvj+nX7H2kSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x+KD9rJ/tLPdw+o5Tlmofl4K4zBsgrbvnuqdHvZRRTAlJN50Ap+dU7BaxIKnydofK
	 LduEhNuSDZiHg8rQ8QgjcIXGRaL0p07l2uYxmiCx+mDonif3+1tF8DwFCnet3Dt/DZ
	 vMjSPVfGYf1+pGPYOMjMVCS9oL6P/qLBxGiMiC7A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0905/1124] memstick: ms_block: Fix potential block buffer leak
Date: Wed, 16 Dec 2026 15:50:46 +0100
Message-ID: <20261216145405.464687739@linuxfoundation.org>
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
@@ -1949,6 +1949,7 @@ static void msb_data_clear(struct msb_da
 	bitmap_free(msb->erased_blocks_bitmap);
 	kfree(msb->lba_to_pba_table);
 	kfree(msb->cache);
+	kfree(msb->block_buffer);
 	msb->card = NULL;
 }
 


