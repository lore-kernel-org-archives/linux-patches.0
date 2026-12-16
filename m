Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441073;
	b=iFEQt3ujux7LzqIxaGNS/8gOzO1nkZT2GrI4oDk4IPcfA3RNdtJK8RZR8LeB3W7n69h4
	 I7tCVpcvnZs0IWN2LgyZcd0FO9LzhDtOKTsxkUOPkOeH+1RPEj8sltKZCAlfYam1Ny38b
	 ljJOi1CfTNMmm3SIH70cBnyeuoQXz2P5rC7q3+cf+a1YYU8iSRNS2z8KljJYt+z7N5dMj
	 5Kye792SG65ZkB1LM+CtFr0whLd5OXqdg59+ouqXzh09PCnADZq4UX56tdQEDs1R5Yo9f
	 cQ7w2EQsjtR8g4tAsQ5W3z9QpYIpZZJ5R3C0EyFZ5OeFOGX4zeMNgLmBXm5CX87kF8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=190hLnu5qh/75pYL4LyBGRd7BVZ7wLnyZL4857NmPBE=;
	b=m/Eg14jTmHBJTzNJJ0dYGFZljj64b8g/SxCmNUkkWrrM3amAbGFnedglNyXoZX/XX1LR
	 1RZPFOXEHcCWmvaya6/UM1ym7W8aHfaLhQXiHzY+R3ujOX+RxY5QH7+KsOMVuQuuC5gPp
	 SVOxCse1I6sVzFLJEtoHrFvz/6io1+h/dFEuV0hrtaXklCdYdQXXca/WYKuclBDWP2Ji/
	 KUJRlEksoX8NZqEdV0D1uGbBYLhuNLtTSi27nhzSArOnGSjqISvqUXbJ/78ONqrV97uU0
	 rFaDLUARSw776X1v/Ed43MtSePX8WNySe34YqraOmFCoaY8ib2uESzDpouE+YlNmm2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A4CCLCZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B48606A31D;
	Wed, 16 Dec 2026 17:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A4CCLCZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D0A1F00936;
	Wed, 16 Dec 2026 17:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441073;
	bh=190hLnu5qh/75pYL4LyBGRd7BVZ7wLnyZL4857NmPBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A4CCLCZClbJrW98H2+CuZD3XgE7tAdPkE+GSKV0J2GuJDTmQfjfJenQ+Xlq1ppP2I
	 bbQeUsfcGklRqMipkUV3qstrdr3lleUuKcbab2uorZWwIg9CzHh6gHlf86WjElSBcu
	 TkeFj52mMh5oVmenTFL25oOwO9L4dbSKo8uxG0jw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wajeeh Atrash <atrwajee@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 293/747] net: ena: set admin device pointer before queue allocations
Date: Wed, 16 Dec 2026 15:46:03 +0100
Message-ID: <20261216145313.835843252@linuxfoundation.org>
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
index b23331ea2478a..f887582d2dd7f 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.c
+++ b/drivers/net/ethernet/amazon/ena/ena_com.c
@@ -1717,6 +1717,7 @@ int ena_com_admin_init(struct ena_com_dev *ena_dev,
 
 	admin_queue->q_depth = ENA_ADMIN_QUEUE_DEPTH;
 
+	admin_queue->ena_dev = ena_dev;
 	admin_queue->q_dmadev = ena_dev->dmadev;
 	admin_queue->polling = false;
 	admin_queue->curr_cmd_id = 0;
@@ -1770,7 +1771,6 @@ int ena_com_admin_init(struct ena_com_dev *ena_dev,
 	if (ret)
 		goto error;
 
-	admin_queue->ena_dev = ena_dev;
 	admin_queue->running_state = true;
 
 	return 0;
-- 
2.53.0



