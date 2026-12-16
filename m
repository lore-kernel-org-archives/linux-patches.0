Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444083;
	b=XZM+XKKgxyQVnP5RzjN9FS9s45qq3SWUMlrXQdZKvqQZxeHW49tycq3CUdImKHTgMMgC
	 NAhy1zRhbSWva3RAeje/9w+4HIrMjb8DRaYcS5vkQR52o3R8HftwJ8+4AeFMELj/ncHMe
	 Ix3TN6w6Ady3h2Pmo/xpfSuXJVofCO5XlHAgh9NFm15528uDBZIuF6mPXzyyAACOX2tIV
	 AK2UzDbGOzKcUFU7QsJ9Uyshpwp8MgBGa83TFAWld6PSfK61Tcyk9/3CZbk4vVoPkVxWE
	 wKvNxkYwUuBqrLnc+6D56mQBF9lBld2/L63Lf6hR+Zu3V4gj7LWqagB+vAcNBi5cWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d5xH4POZqRdnNbEPa/KTgyqipLxR3p0XJvW+1yzN24o=;
	b=JfUkqxlgLsTmK2bkqkE6SwWZmZ8hZyk7viaeiiOJar1Qpt8hBZpd0g0yGrGtlhgU5L+N
	 VjQQRsKhmHBdbl2KhEeW+edsPKc6J2nAjE4p0wd+dRivCNn/NXnBxHhAfqTTX3YEOazO5
	 9tlO4H2nxIdnsF61bkiJ7fd5lQVDRuXGTLn7uXxyW0Ykil7qQFpGsUol4DExfhSy0Cu8+
	 KMuDZc+/1ZSOILlkt0phHCQnB1uVsxa1h8GIS8LsxldyPQcscIUB+J/VDBaWmDUv7O1aB
	 k7FlrziW/3FsoXL5NWn+6eIOA4LEBhznhoB2EVRmmHygR4YbLjWuPrKPBLi0KSKHI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uk5sOSqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2652E606A338;
	Wed, 16 Dec 2026 18:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uk5sOSqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1901F01565;
	Wed, 16 Dec 2026 18:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444083;
	bh=d5xH4POZqRdnNbEPa/KTgyqipLxR3p0XJvW+1yzN24o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uk5sOSqCHPNZT3EzgrVZMhgWh77ktRdc56WWHoGx6X4awHjHhYVktMz2E+ApiZkeO
	 MczcM9vm4GydIESdK1C/V+sqtq9/4OELf9xQ3DeFnNcXiMBXKMze5nNmrMTkQtDy5X
	 KwrROWkWqXfAkvOp9XCv8TelbW9TPfR/4kLQujU0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling2709@phytium.com.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 567/631] mmc: core: Mark the end of a truncated scatterlist
Date: Wed, 16 Dec 2026 15:52:23 +0100
Message-ID: <20261216145309.283653372@linuxfoundation.org>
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

From: Zhu Ling <zhuling2709@phytium.com.cn>

commit c4951075e3e0e94ec928f8bd71587840c8c5f806 upstream.

mmc_blk_data_prep() maps the remaining block request before trimming the
scatterlist to the size of the current transfer, for example during
single-block error recovery.

When the transfer needs fewer SG entries, the trimming updates sg_len and
the length of the final retained entry but leaves SG_END on the original
last entry. A host calling sg_last(data->sg, data->sg_len) on this list
will hit its end-marker assertion.

This assertion was reported during read recovery with a Phytium host
driver in a vendor Linux 6.6 kernel. The same trimming logic is present in
mainline.

Mark the final retained entry as the end of the scatterlist. Subsequent
blk_rq_map_sg() calls can still extend the list: blk_next_sg() clears
premature end markers before advancing to the next entry.

Fixes: 6a79e391df29 ("mmc_block: ensure all sectors that do not have errors are read")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling2709@phytium.com.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/block.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -1483,6 +1483,7 @@ static void mmc_blk_data_prep(struct mmc
 			data_size -= sg->length;
 			if (data_size <= 0) {
 				sg->length += data_size;
+				sg_mark_end(sg);
 				i++;
 				break;
 			}


