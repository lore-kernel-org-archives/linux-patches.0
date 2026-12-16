Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436120;
	b=wWH54bVZWARauNimsaMPRvNCm+Dp4NKR6TAWhkJ1jrNfK6lxJBz1H2ESPG3UBdz7r9/A
	 wTZVajlaobA/sD1DD9M/CtCpollsOa4/ucLsJLbnvAgl8QymvGB8HVew9OejEIWuLM3Nv
	 H+XfYzZaj2mc2y9FiGP9t7zLwUqkygTqlkAV6T76Oe9QS3H9wIKAP4RnbuGgMSLjMXGU1
	 77FrWL/bs2C3HTAe9B9tYjaIOUeo9iiLHDr3NwR+r4jJOmk+WqLKRwDGwFg0YCXPyg1jE
	 8i1VYYMOYTsiaxZxOyMv42jXkIEaGPmxZ3YkL+6fA7l3C8MwduCgclrvdH+qwwd98DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NnkMxzqaxptspqETHO+8dUijPe0jaHALd3OUO5+7vvo=;
	b=4O0PY9MDzUB1U8IIXCpV06mh/j/fjZYFczFsu5Kios3c7cXwDQEyz8ckPWUD+A3XUxLV
	 WH9QEgepm4NMaUuEOO+0ZlqbhdwPJlEqiklWUsPLCmL9xd1fnMZQh3NND2kWCHaDau5EU
	 AuLpy9xyTug2XwsH0k+YDtCHZU+sieVdi/O1Mv8ay/nfjzPQPLd9UuJh+Mx5nin1C+dt5
	 jR4pZSdoSCuwvsJt1odD+gDsoSz8lKE/pwaB+wY8PdD9a9Hr9p0GdK6x0wdnRCfzxyCxm
	 OcfIc//kstAAqwVyGjKgLoX1fIUvHyASYgmHxufsp411AEtyCeJTKRQx1LG7FAQjvMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgfIoRBl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3373D606A31D;
	Wed, 16 Dec 2026 15:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgfIoRBl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874701F01562;
	Wed, 16 Dec 2026 15:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436120;
	bh=NnkMxzqaxptspqETHO+8dUijPe0jaHALd3OUO5+7vvo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PgfIoRBl3BrSkkzhiz9Qyl2lBjM8a64BSaVbfZXMgQ4ALDVOwZ8bH1C2K8mE0kdyp
	 lctDZkM4J41hmz//mULvVKLRggh5WHe15hFqcOmfkdeSCGf4TyGew1z6x+KTKFBDrH
	 /84C5N8foMETFkIzaZW9nydCvtnL9h9ICqNeKb0E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0904/1124] memstick: ms_block: fix double free in msb_ftl_initialize() error path
Date: Wed, 16 Dec 2026 15:50:45 +0100
Message-ID: <20261216145405.438263912@linuxfoundation.org>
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

From: Thomas Fourier <fourier.thomas@gmail.com>

commit 28c026de19715af0cb170e067277bbfbd4e56c3e upstream.

When one of the allocations in msb_ftl_initialize() fails, the function
frees msb->used_blocks_bitmap, msb->erased_blocks_bitmap and
msb->lba_to_pba_table but leaves the pointers set. The caller
msb_init_card() fails and both of its callers (msb_probe() and
msb_resume()) call msb_data_clear(), which frees the same three pointers
again.

Do not free them in msb_ftl_initialize().

This bug was found statically and is theoretical.

Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/ms_block.c |    6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -1351,12 +1351,8 @@ static int msb_ftl_initialize(struct msb
 			      GFP_KERNEL);
 
 	if (!msb->used_blocks_bitmap || !msb->lba_to_pba_table ||
-						!msb->erased_blocks_bitmap) {
-		bitmap_free(msb->used_blocks_bitmap);
-		bitmap_free(msb->erased_blocks_bitmap);
-		kfree(msb->lba_to_pba_table);
+						!msb->erased_blocks_bitmap)
 		return -ENOMEM;
-	}
 
 	for (i = 0; i < msb->zone_count; i++)
 		msb->free_block_count[i] = MS_BLOCKS_IN_ZONE;


