Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442129;
	b=lF97CwuAJmxhO7Fse/2ycZbtloIWm4eynrmZipkHJ/uiXThnSV/2C56IYi7Lv4kbxEF+
	 FHxwoXBitFxUVwHACOqq6V0Wy7PIyXhpDm0nY47IZBjWk5O4qa0gtkac2+YoRS6fqnk5+
	 w93O//69Qv8aP1LW7e2ov2O3DtwQ0AtMUR6FuuruPZKWBnLXKyiKQVeY5ZhJaWIDw6+HS
	 zI5x7phvTxETxA4rgqoMIrzTWoEi2sRAGi+oZrmNvj/h8gkq1pndfzFlcZmKix2OBaFZP
	 0DQUyyMUVMbRpOEMSCeQnptBNBuxuDVYQYv5wFff0vrAVxn/vA59OZcWR56N776eBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3W7JxXpzwZOHZ8J+99qPJCU+M/6wBJdYvJQui63PP60=;
	b=4pIt4S03JNuL0j1SiX/KzasgAja59oWSf6Xwse6fHwt1D9FLGYJhdLJfzvJ8kUd2NwGY
	 H9zNN0RqLLugqCOpSbF3L79R6rKNCIcnEVuq6G4mSnKuGIYG2Az/oB5D3fRHM6MrzXW71
	 epeiGQaZSUHMDw5S9P4u0OyiQiraFxsbHnqRJeB+P9OINUaJR8pk7ZhOuBGe96W+kyE7d
	 MgjGhMokPojzskxonfAPFG4lEjG0XtaAp3sAKOcu4icsOhyhYCMG3GQm8SAhHcgx5ay2W
	 8mFzmfWlVT7+K5jxx5veYUQINwcyTpPVSzcA8Tx3Ku32/uEX4BUGftVCVcf+XvObapg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8Jqr5bu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD168606A31D;
	Wed, 16 Dec 2026 17:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8Jqr5bu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2BC1F01562;
	Wed, 16 Dec 2026 17:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442129;
	bh=3W7JxXpzwZOHZ8J+99qPJCU+M/6wBJdYvJQui63PP60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q8Jqr5bu/wugylv24KhCJI+OlltjnYsJe7GggAF8dUgn6rZ5tcQ4sVaTlfKXFqp5S
	 Jhhe1Qrmjda8FGVHd4QkkWM1s6uYMBIZ9N8J8Q3I8jwYVwysg2xQ875+/Mh04s9jOv
	 2nHzGD449LDyciOcD9eLfy9EQmC2Oi96+dNRLmFM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling2709@phytium.com.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 669/747] mmc: core: Mark the end of a truncated scatterlist
Date: Wed, 16 Dec 2026 15:52:19 +0100
Message-ID: <20261216145323.429623159@linuxfoundation.org>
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
@@ -1545,6 +1545,7 @@ static void mmc_blk_data_prep(struct mmc
 			data_size -= sg->length;
 			if (data_size <= 0) {
 				sg->length += data_size;
+				sg_mark_end(sg);
 				i++;
 				break;
 			}


