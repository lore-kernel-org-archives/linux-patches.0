Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442119;
	b=OfNzhIN2EnLSWE73WQJW7hU0uoFJNDX9R98QHy52JJuId1ARRG2np/EI7vEUtkfDq5b2
	 bbIcGSW+6lVseTj1lFGVeuvjgAtQ23NnJ0PDmyYw7vi5yCX0EZ6qdL4cuAmcaoqf1G3zN
	 o0hg38WIMCHJxnsrBAZlmADEz+wxfj7wjw+3nZcaQWhyhHZHZpehbX1+IJcQyQIzjDOsB
	 vp0EV1tPIqdctx6ZcBDYDgH2u9IJ95Qfk2Fj8fcfO+LHZ459/VzsX8cNVP1lC+15yLh9i
	 f36gugqDAeKHArxjvMkue9CtEp0rOBDJ8kW8zyU2zfI9dLkJiJtKIzSTYZ2Rw79Fd1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0VUgGqI9cPYte2Uk1xhQxD8yc+VgcXZAs4ZOuFyYRa0=;
	b=XeXAVpLb2fI6UxmT6DJjYj1+RO3lafeycaHDy7WV6zjcJ0uAnfi+JomeRevivvoZIbiB
	 m6NuEJN0TsqinLl74JWzXOO5BNEtP2Y8b5GcY6n5rBIF17A/nv1s58uuanFDXkrxNLNTi
	 ZzZuPDGqK8usUaZ4PDP03m9Rfp7gpI0iqhOZurYXo6Hp/c1rPl3fwuQcmYbRG/cDkDst6
	 YV8ftnJ0vx/AoLcAHyvmxYhldWLRXu6gDvt0aYt6Arkpow/pyXnY0lO2HJUXiZJBf3eOL
	 Dd7DdpRi+Cghz3dYqS0EeWWZhswadY+y3Nti+KpAHFJyWdzoKpCchMqjvWmTkIPndIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LVKN98eQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16D6606A31D;
	Wed, 16 Dec 2026 17:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LVKN98eQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416C21F01562;
	Wed, 16 Dec 2026 17:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442118;
	bh=0VUgGqI9cPYte2Uk1xhQxD8yc+VgcXZAs4ZOuFyYRa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LVKN98eQo0kX2BY76Fo+AI95n8BIu0ynd9+ic1V9zl5FjXiCJ+X6NTpMjGnFRogqO
	 lnorbdJ0o7v97x0CSCFcoMIzW3ZGFI1yBHLej8KgfhHn9bFTIefk53rDlYY/qe2FML
	 uQGNTt0rR6V8ZAQKVTeNpvUgFERahSJVdAYHNzjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 666/747] memstick: ms_block: dont erase the old block of an unmapped LBA
Date: Wed, 16 Dec 2026 15:52:16 +0100
Message-ID: <20261216145323.360409258@linuxfoundation.org>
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


