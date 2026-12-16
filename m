Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439736;
	b=ZrC8VWzY7QC+DZHRAtiWa3VcSvf0TsCrRzCsRFprBNCUhL1yQjoQYnQ/GHVv4nGoHHhe
	 u3SKuFgQWd/zbyQsMQlVsO6X23G65g4F22CiKoFlQZ+2vEEjBPzBzFlqHZX6bSrwwlEST
	 a+baFy2HdXw5nTY1+DL1T+Ys3FnNPjXR0wT1/8DuXkK51tvw1nVkVpP09fMoTeJLdiLdt
	 KyH5B+XCMiZmY65V0ESti615ZLuBtkeZVS+HiqOdNfYU98kRoPmpLZ4ponEmwpg7xY6zS
	 EJkBSYrBWSuYeZC/bY1P9u/9+vmwntSnHCtstkUIjYJXFbB4rZMZeuVR4AsWZt1yQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mufa96ntzpq7vEg2AEy5fVYMiPOrQS7CvoR8l2HXtvY=;
	b=O/hp4ksYP2yhRoGCOm5mtNNef3f2nYkVyf3lUdlvMEVG/T1ViVMXK/rfurVDxZEs8vd5
	 /wAxC7/E9S9fBKP1beHxv9y8SpF7kM8NTAQWd9Vkkd9j6zZv72c8sLne53koUIsqgS7Nc
	 Pv2pMXoTAe2ACEB6cyTmUN3fRWNf5uNFgznVl+tkPTL5m3KpoBBtDTS89zZ6y9HFCqU0X
	 bQ3KPkrgMEiASppW+GIJYkkgPzzlVL8Oo7zWh+cZFE9NsBiR2v1K4t6WLmRTj9prO6z9F
	 xC7j6mgopDX0rXSU+3C3eiFclz9VrX1MSxt4emhie/aRm2sCtJCa562IcXQNjbGquKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNHVXlJj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8CF606A31D;
	Wed, 16 Dec 2026 16:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNHVXlJj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8121B1F00936;
	Wed, 16 Dec 2026 16:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439736;
	bh=Mufa96ntzpq7vEg2AEy5fVYMiPOrQS7CvoR8l2HXtvY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dNHVXlJjIlHXdcReKsiVOlvwTRO8wBHZ43+vrhSRCJCL7CIXzIvXQ9D8n8eEP9P54
	 69QffLxQQffzWW5E2Sz3QRay5XMQRDfenSroHxXkOfj0TFh1QRwIsXDZfugfWZ10rM
	 5FhLDAQxFuOGneHUtsTb5xD1BTCuebCBoQyLAmus=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 765/986] memstick: ms_block: fix double free in msb_ftl_initialize() error path
Date: Wed, 16 Dec 2026 15:50:24 +0100
Message-ID: <20261216145347.256227326@linuxfoundation.org>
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
@@ -1352,12 +1352,8 @@ static int msb_ftl_initialize(struct msb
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


