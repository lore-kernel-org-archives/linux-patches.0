Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433153;
	b=HawLoiFV/mMI5pJF5fTbxecozZkiNApzPq479BSlRclc0I7IE1dvm7p4nYzakSzfVF/Q
	 KHJKXs9MhrQD23K7sCVGUTRgxCIFacwy2lZDzxsA/rfKyoBLWxlqDVD8VunYJ/ahKMzds
	 zDzq2WoRRcolCyOM520VjR/KTwlUiaYMdXaIgiFMAWSFNYPAx6E42WgS6P8wCRUxIh9Aq
	 xrIqWmxhf7vYInLFPvaY7wFJASASHIwiJN+DvOoEMShV/+LJ3fmve2K+GfgzcuIwA8o0y
	 Rbs0xTz5+gQXq2ftbdYKUioag05ozu9bEOkISwqRzV1tN8h7zzAIPzQTUL4mu+yCxHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4QnMrJlao3gPBQGfQ08yIfAegeUBvlmJBbkXsfMx+do=;
	b=Z4beUQL4meaIvRj2zJx9kYq9BO0JOf7l39OgEo+vY+EM/XDBknePi4ZcRtAysypW7slK
	 FuOKratAfpW44Aq9zxXnXEr+di92Gl7cC1ITvT+3w8An5ieIY+088KORIuQd6wrqjESYC
	 YOI2UOnK21sEIDSnGjcHGEPq37080/YiTPWIlYe0c7uOLp1XGdUy6qUOXJIRHBie2nGnT
	 ZRUk8Fkp6stQJxGVYL8VCxS46G42N0cCqAzl8WwnOZGZVTYGSZ0b8z27aznhM+lEvCiLL
	 xLyTJDWnHIaafrZdKJDzcE/xjSbftGye0/AnnnvgS/ku6M8cbcZhJAj7iPiYCdqS91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s2pE0PJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AE1606A33E;
	Wed, 16 Dec 2026 14:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s2pE0PJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586331F01566;
	Wed, 16 Dec 2026 14:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433152;
	bh=4QnMrJlao3gPBQGfQ08yIfAegeUBvlmJBbkXsfMx+do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s2pE0PJAGWSbNMYhQMlt/zyY8otT7tor5sySK6rW0u9tR0ok9aJfwveQfXvxSULoc
	 fiT/2qbLifH0GrXK3BLSscrFKMd7NoDf5bcTs/+aM6yS/cUZ+V17T5NGNxULjkg36s
	 DgVfaHh16EjZ7hdNBFwxN5JVRv8V4ZujHED1WSCs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Herbolt <lherbolt@redhat.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0076/1124] scsi: target: core: Keep Block Limits VPD page 64 bytes without atomic writes
Date: Wed, 16 Dec 2026 15:36:57 +0100
Message-ID: <20261216145344.549440532@linuxfoundation.org>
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

From: Lukas Herbolt <lherbolt@redhat.com>

[ Upstream commit aa4c3f7f1c683cbe2da332774e439376d651faa0 ]

Commit 710ad826e300 ("scsi: target: Report atomic values in INQUIRY")
changed the Block Limits VPD page (0xb0) length reported by LIO from 0x3c
(64 bytes including the 4-byte header) to 40 (44 bytes total) when thin
provisioning is enabled and the backend does not support atomic writes,
which is always the case for fileio.

The SCSI disk driver only reads the thin provisioning fields of the Block
Limits VPD page when the page is at least 64 bytes long (see
sd_read_block_limits() in drivers/scsi/sd.c; this requirement dates back to
the original "buffer[3] == 0x3c" check added in 2011).  With a 44-byte page
the MAXIMUM UNMAP LBA COUNT, MAXIMUM UNMAP BLOCK DESCRIPTOR COUNT, OPTIMAL
UNMAP GRANULARITY and MAXIMUM WRITE SAME LENGTH fields are ignored by the
initiator and sdkp->max_ws_blocks and sdkp->max_unmap_blocks remain zero.

As a result, for LIO fileio LUNs (and iblock LUNs whose backing device does
not support atomic writes) the SCSI disk driver falls back to
SD_MAX_WS16_BLOCKS and advertises a discard limit of 4 GiB - 512 bytes
instead of the max_write_same_len-based limit of the target, so WRITE SAME
based discards larger than max_write_same_len fail with
TCM_INVALID_CDB_FIELD:

  WRITE_SAME sectors: 4097 exceeds max_write_same_len: 4096

Discards are also silently disabled for LUNs that only advertise
emulate_tpu, because sd_discard_mode() requires max_unmap_blocks to be
non-zero to select UNMAP mode.

Restore the pre-710ad826e300 behavior and keep declaring a 60-byte (64
bytes total) page when thin provisioning is enabled, with the atomic write
fields left zero-filled.  The buffer is allocated with kzalloc() in
spc_emulate_inquiry(), so no explicit zeroing is needed.

Fixes: 710ad826e300 ("scsi: target: Report atomic values in INQUIRY")
Signed-off-by: Lukas Herbolt <lherbolt@redhat.com>
Link: https://patch.msgid.link/20261204141731.1482104-1-lherbolt@redhat.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/target/target_core_spc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index f964a531e053a..3fe81eb0ceccd 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -598,7 +598,15 @@ spc_emulate_evpd_b0(struct se_cmd *cmd, unsigned char *buf)
 	 */
 	put_unaligned_be64(dev->dev_attrib.max_write_same_len, &buf[36]);
 
-	put_unaligned_be16(40, &buf[2]);
+	/*
+	 * The thin provisioning fields end at byte 43, but the SCSI disk
+	 * driver only reads them if the page is at least 64 bytes long
+	 * (see sd_read_block_limits()). Keep declaring the full page
+	 * length including the (zeroed) atomic write fields when atomic
+	 * writes are not supported, as was done before atomic write
+	 * support was added.
+	 */
+	put_unaligned_be16(60, &buf[2]);
 
 try_atomic:
 	/*
-- 
2.53.0



