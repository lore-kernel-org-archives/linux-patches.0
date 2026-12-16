Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438330;
	b=aavnbvgaApndjWhw+eellzQynZH9PLshoQK2YiuHqc53FERCMG0SfL1pd/IuefzMlbNb
	 PCU6z5gI5pImuhgRhIHFLrMCKKmncrf7oifkPHnPjlQbq5OW2hNPoaV9r93VePC1tGH8m
	 +BcU4mP2qVCMI2JZgpeE0EwCk4la9KvZaux6yKIIlvZTqcaxLfnbKgmPLwohFjQ9YDKxl
	 84s6gSdlBtypwTHp8a4B5xnKNnqNDCRzmGBH+bw95DRDvk56+MgbklWZg6IIt9cSYvRO6
	 iJaPVE0HjGU2l1J0I+HNL6GKATMwnBqW49ETxqvvJ4XJc4IbUrp+0bbkulIKWoE+J2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KHX9iin3/oXNJJS86Cdz/qc15tGCbKs/gPXZG3ugVeQ=;
	b=v1F+c7c4GG6rz/lztp9DugM8+5Z29jXiE4vDYwATQS0ITDVNYPhf0A1QyaY64WZq6cp8
	 SxoZcxiAR8ScATF/FMIyT/D5lcLkaSKt3cE+sYhYrGJIaXXbEJvPatvks2Kxle3RkfXMC
	 Vr8yG+zrFMugFubAsHDFvZLA+ddjCiEeFSLjbJTxKmc/q7PyGVhJh7A54UXTahbV/atOS
	 +23ICe7Usq4cY4lacsZ1cPNDPV2yTORBpSGJMZhVB9ygLBNjyyxJjv2pklqpqP9sZse6F
	 Hs/798WOTLsXVjTdD9rNBDO4bn/zulhlMGoiBrt+DhHDXTyoqnJ36NJO4ii2TCUZS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tLGCii8i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD27606A31D;
	Wed, 16 Dec 2026 16:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tLGCii8i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5EA1F00936;
	Wed, 16 Dec 2026 16:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438330;
	bh=KHX9iin3/oXNJJS86Cdz/qc15tGCbKs/gPXZG3ugVeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tLGCii8iRmBfixvNXPJKbtdVuoZt67ETh1EgAzCBnlbGhxFvE4UMMFUJBvn/YZDv5
	 N6HpMilfOaR70N6i05Od+uHfIIw1CFv5FQy3wl4zAcU74nIh9GnofhsWQwduJ0kaKz
	 wotAVTrq5EL7RtGQnKkGUAMMBbm4FaOyUVCGwcF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wajeeh Atrash <atrwajee@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 303/986] net: ena: set admin device pointer before queue allocations
Date: Wed, 16 Dec 2026 15:42:42 +0100
Message-ID: <20261216145336.626942956@linuxfoundation.org>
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



