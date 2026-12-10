Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917481;
	b=0h0SjCjDgCn3Tuy5F+jt0CYupWAQmurv83AzxxU177B+sK4x9dnu2b8gaxfuEevi8Gv1
	 qM3/cs1i4ld59+TuBE55dKVh30nWQ0OgLZkB+89P38XLNnHy5rlmPP1HahsumGkM+FhL0
	 1qqdlQgUwu7HlBUq5DFkPstZJMwt5UjHaqYmqjZ+cX8CJg1Qy71q3k88MxCGeG/AD7xo6
	 mtxXkDfnw67oHi6ungBrLgJDiRykNbrYtwg4GqbjhP6aVgNyQ/fR+8wgtIsJc8kgbHU7I
	 RWtljW9Zhc/k9e9hscmrvtgKMy/Fs/Wp5l5E9M9jqBi9kWwYyjII4RYo/jtH0HlObJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rf0ND2TQ98IoYznupN8033LWZX48xRPsbV/y+fuD7Ok=;
	b=RpFzIg4MyQifmMi6W+iP3YTQk06xMJSnxod+aKnRHOETqS2suxQqHj2F1C+UAnRNztaz
	 S+3k1pHhADswQmAz5f/OGhgWsnOlIVs5Fp8B03DNcAsjrPVs7hVE83+GTCcRxgY8FXfWC
	 KiMgJJxkt+xvYSaDrrUZEV9FLrsp1apSAZOfjmcnnH7z0MtXlkioEXDI8VbJ2bVQ2iBnj
	 G040NI8TwZHzAR3svYuqdQGV+mK+8K9RSiU3dpqhwX9sFvk5qxPbR4WokQkz4fut+1Xwq
	 SOtDM9lha4/AWY65yzTSs8bFJBsbFKD9ffHowWEdqmOD0JyMH3rQPnVIh1IWACH8bYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SMHrE9Tp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F681606A327;
	Thu, 10 Dec 2026 15:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SMHrE9Tp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 606741F0092B;
	Thu, 10 Dec 2026 15:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917480;
	bh=rf0ND2TQ98IoYznupN8033LWZX48xRPsbV/y+fuD7Ok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SMHrE9Tpnu+VP0gjIQI3kVIs1MLd6C3n/59D++jxYq9kzrQ8H8HrhDNsbsFOG+0Jy
	 2YapwyLOpuvSN+TBNdjnNdFjCFocG/D5aZ6mmedqLvDnmunjT52w6rkmibrWZ7Ex8d
	 YXXWy4yxjhJOXViZgXAeM7DwMw5MQS9f/iz8tb+k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 246/443] ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages
Date: Thu, 10 Dec 2026 14:37:29 +0100
Message-ID: <20261210134026.666300847@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit 2a4c61cf94d48ec8560473d4fd5383583ce8809c ]

When the mode page of a MODE SELECT parameter list has an unsupported
SUBPAGE CODE, ata_scsi_mode_select_xlat() sets the FIELD POINTER of the
INVALID FIELD IN PARAMETER LIST sense data to the SUBPAGE CODE byte of
the mode page header (byte 1 of the page) if the SPF bit is set, and to
the PAGE CODE byte (byte 0 of the page) otherwise.

However, the SPF bit is tested on p[0] after p has already been advanced
past the mode page header, so the test reads bit 6 of the first byte of
the mode page data instead. If the parameter list ends with the mode
page header, it even reads the byte that follows the parameter list in
buffer, which is not initialized when no data beyond the parameter list
was transferred.

The test is not needed anyway: spg can only be non-zero for a mode page
in sub_page format, i.e. with the SPF bit set, and the field in error is
the SUBPAGE CODE. Always set the FIELD POINTER to the SUBPAGE CODE byte,
which follows the mode parameter header, the block descriptors and the
PAGE CODE byte.

Fixes: 7780081c1f04 ("libata-scsi: Set information sense field for invalid parameter")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20261103205448.931471-14-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
[ sashal: adjusted context: the 6.1 tree has no ATA_FEATURE_SUB_MPAGE/CDL switch, so the same one-line fp change was applied directly to the bare if (spg) block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-scsi.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index f94dbc60210dc..eadbd177e4bfe 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -3947,8 +3947,7 @@ static unsigned int ata_scsi_mode_select_xlat(struct ata_queued_cmd *qc)
 	 * No mode subpages are supported.
 	 */
 	if (spg) {
-		fp = (p[0] & 0x40) ? 1 : 0;
-		fp += hdr_len + bd_len;
+		fp = hdr_len + bd_len + 1;
 		goto invalid_param;
 	}
 	if (pg_len > len)
-- 
2.53.0



