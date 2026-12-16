Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442979;
	b=htDQRjjIuyBveA4QQAco0UOZj3KGGmPns22F/xYgl7HVTpnUnLn4mTOZyM9hMvdk2+tO
	 Ubu8CRhFjzuUKEyo+PyjhVbofTXS8WA9QwBfLCHI7Ybf4DDB10ccJj5o+AcM/aqPEfLn0
	 W/Otm3xG7iwL7A8arRWEeGI42hbvAUSM+X40ZmbP+K/+9GqBvQkTdjF/wIBSNHkjMr+U3
	 hTwFA28KLftFEVsFzxsYJYzcU9mh6izlQXUkFOUmcYZOfMxJ5yMA+9DHg4egGTOh6tTKu
	 6qtfi42CzZTuB8QGXEgXwN6tIyID9aeblIf+amJAD2Kq1Uot8mregr1uUZSgkyQZv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1oPb6KYhinz0ObUyrhn7bTX1gq7fw25lxdwZQMS0VAQ=;
	b=gTbhGajE/uH/sBHea96eKASC5LSQcimKj8XWPSJ63yW6T8q7RSNlGNcGivQ4Pewv5eU8
	 6efQ+90FuvIkeOxz6eSTf2XD2wSFKXbtFDl494UQEvHJQLZFdPd87JwFDly6swmrt/obq
	 ItAhOsrwZaOmffycu9L4mrvTwRz9nFmWGhnZUrhg3YfsB1tOj7FaFq6c1F2lvV6k2vOUP
	 3HcWPfCGcvF+9+mA4Uo2wCt3AJe/u47YgHujYBINe2HQppzlncpOZosG0653xyQcjVkAv
	 MM+e1lAxlozO+KjL1koC7k4I+d7oN1rPyqVyVjIIFx+72pUwDV4LTMCP8AWFvzDj/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qOgcVPOZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7387606A32C;
	Wed, 16 Dec 2026 17:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qOgcVPOZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32A01F00936;
	Wed, 16 Dec 2026 17:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442979;
	bh=1oPb6KYhinz0ObUyrhn7bTX1gq7fw25lxdwZQMS0VAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qOgcVPOZBrTbOGfXRJ2FVTsbQa19sgtKkC+YG2LBHo4N7lze9NAGyLvxFGrN9f5VD
	 9bI/itArsYnPngdkEmj4SKQRLi7fP/lZpit1trqoyQw3lCPuTGHDtqhyE9yg2LN6Nr
	 h+/3ycc8LjRHomr4LHC+EPoN7w84uFgyQk9RZVLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wajeeh Atrash <atrwajee@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 228/631] net: ena: set admin device pointer before queue allocations
Date: Wed, 16 Dec 2026 15:46:44 +0100
Message-ID: <20261216145300.194813229@linuxfoundation.org>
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

From: Wajeeh Atrash <atrwajee@amazon.com>

[ Upstream commit c5e5ac57b559962498886435394b9cbcef20d553 ]

On the first probe, ena_com_admin_init() allocates the completion
contexts and admin SQ/CQ buffers before setting admin_queue->ena_dev.
Their allocation failure paths log through this pointer, which is
still NULL. A failed allocation therefore dereferences NULL instead
of returning -ENOMEM.

Set admin_queue->ena_dev before the first allocation so the helpers
can log errors and return -ENOMEM normally.

This issue has already been fixed in Amazon's standalone ENA driver
(commit 7d1dc4341d4f).

Fixes: da580ca8de2c ("net: ena: add device distinct log prefix to files")
Signed-off-by: Wajeeh Atrash <atrwajee@amazon.com>
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Link: https://patch.msgid.link/20261115114239.2308017-2-thnkslprpt@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/amazon/ena/ena_com.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/ethernet/amazon/ena/ena_com.c
index a7b98c0b5f285..3db38775c1ba4 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.c
+++ b/drivers/net/ethernet/amazon/ena/ena_com.c
@@ -1725,6 +1725,7 @@ int ena_com_admin_init(struct ena_com_dev *ena_dev,
 
 	admin_queue->q_depth = ENA_ADMIN_QUEUE_DEPTH;
 
+	admin_queue->ena_dev = ena_dev;
 	admin_queue->q_dmadev = ena_dev->dmadev;
 	admin_queue->polling = false;
 	admin_queue->curr_cmd_id = 0;
@@ -1778,7 +1779,6 @@ int ena_com_admin_init(struct ena_com_dev *ena_dev,
 	if (ret)
 		goto error;
 
-	admin_queue->ena_dev = ena_dev;
 	admin_queue->running_state = true;
 
 	return 0;
-- 
2.53.0



