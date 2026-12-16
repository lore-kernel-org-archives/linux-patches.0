Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433771;
	b=lGV/pHIRIfEv4HLQ+3BqBPuO+z9SSQQqEbchPZKRgYEQIa0D8tcqQP4pbVxQbduNLhr1
	 q187Z1S/W2zOA1zxSsuoKsEDmJhzhU4swyL4DiZQvVij881ghDpt2E6isFZZ7vi9PpYGC
	 W1qD+54k/ZlXNOAmnvp0+Uiy5m8i2bziB6stDI81O0FoBxVaR9SG988HN+1CUuggUq9xa
	 IjL7ZfJyra1Hl0HXDBJdDyZHHhB/wVO1xuMQtS+pR/IA3sUxMYPh4J0oKArioWxjUPNsg
	 0nKTwmJHL/2nA5aB/usxLuAn/eMxH3ppnsOB3ulq7ZL6Fu0vUz9lSjNZ17AnwMyb3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kXcky7RILjouBS1pGEZ4idEMOKfo3aTtJFec0KbQvzI=;
	b=AW6Y74xoOLFI57G0BU7VHmzfBzlhnda+KA7iaSUthrRgomcsrnSIUPwkwo3c/i3iCvcL
	 caVRYovC61+4yRRVj8M83BPgf9qXXk2zWW82MpTc1Oen9iolWZFT/UEwUlL4yKk6x3Ss/
	 RdJmj/IcCMpaW/5a6kyV0NmN8kmePMmL6jh5izpeH+kbGXjNnyqphqM1GL2d+kq3oQUGW
	 jx53IpFJ0oJZbJn37ZvD/6zuifAA8GVTSVOkc4Xi7y7L3f0cuDr888vhCy1dU8XGGvoJw
	 KqQ95DTikyY1UM6moYg5JyN1QOusQ4sQyaeqCmBPpW5bewSEVZO30rdF/wJZ6dJb+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z0XNRyKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F54606A31D;
	Wed, 16 Dec 2026 15:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z0XNRyKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63681F00936;
	Wed, 16 Dec 2026 15:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433771;
	bh=kXcky7RILjouBS1pGEZ4idEMOKfo3aTtJFec0KbQvzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z0XNRyKXrxbpEerJ+7CqY9I6zJj/mDmZViujIG3GxYzjgdnUX8GqfK0wZnUwX2FaN
	 dVpwWi6jx+45yIpHTHWZyb88csTRqQfxvqA4k+HWpOR/RURYJ1eu/2A4aoUvqbX14k
	 Rl1LVAtVwrCRKKrsuHKH4XytcIi2aWN9XYul+wiA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wajeeh Atrash <atrwajee@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0322/1124] net: ena: set admin device pointer before queue allocations
Date: Wed, 16 Dec 2026 15:41:03 +0100
Message-ID: <20261216145350.513787907@linuxfoundation.org>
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
index 297fb36ab8c16..9b14cddf4432e 100644
--- a/drivers/net/ethernet/amazon/ena/ena_com.c
+++ b/drivers/net/ethernet/amazon/ena/ena_com.c
@@ -1992,6 +1992,7 @@ int ena_com_admin_init(struct ena_com_dev *ena_dev,
 
 	admin_queue->q_depth = ENA_ADMIN_QUEUE_DEPTH;
 
+	admin_queue->ena_dev = ena_dev;
 	admin_queue->q_dmadev = ena_dev->dmadev;
 	admin_queue->polling = false;
 	admin_queue->curr_cmd_id = 0;
@@ -2045,7 +2046,6 @@ int ena_com_admin_init(struct ena_com_dev *ena_dev,
 	if (ret)
 		goto error;
 
-	admin_queue->ena_dev = ena_dev;
 	admin_queue->running_state = true;
 
 	return 0;
-- 
2.53.0



