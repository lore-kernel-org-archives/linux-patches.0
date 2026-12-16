Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444731;
	b=h7L0TIabecrXUrJ8IwkGhmi7ne/7axKRv+qn3Fi3MsjqzFl/cZUdgeEGgk4KFPogz4UU
	 nbgIoHmAqXT3teFuoHwNQ/W/7gDggbj4o7qOFdAnY0NL4LaWqEWXEmaqG/7toGxT+aKTn
	 Ww2IKPJkQNBZJcauZnHGW+cSe2fHtKXsusy1vDhtVP3gSUko/G8otGqZJ57BDjvnoBuKc
	 z7QIjK2hXg6++UUqIHc3PL/q30LLQnbarMdpNwVNbYnfzHd56E42ABuku8aejpb4dBGpy
	 U33ghMRWJJ/vhMII1xz6rzoR9Q3nipgp3A8BCMQfeZhrK6LdTkka5evaRm7d8Y0OvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XEG2hsJF3IG6Ps/FIF+MJitRThNzz+CR2s70wG5KHqE=;
	b=iafoB0W8ef6jYotG5fCkOZHCs1EK+dXutGUP96O8jX+F5wjt71HZTwbfPGAXRcWW04qA
	 3wD7UCQPwXLbMEhf849j+9ZPazjC5FEmVRw9JkbTfSjlN5VCfAcKfxQo2z6s7aryaF26R
	 3g25f7+09TOjzGWh2NhIWnWW9KQ8KIswPRY1ePc0obDoAeYUhfToFBFAUC/b6715TozDe
	 raApBQAYPTlV8wTfOwqbwtQLG9q6a2i0YvgcnduVCbHeXzJND0H74XjmZwoYVHFGu/sv3
	 m3s0UHihuuVGGwH3Y9DbsEv7UK4Q18Cb2yQndb7VyuEYFr1jnspJ3Uswm1dFNVREqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aExSl9Fy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49315606A6A0;
	Wed, 16 Dec 2026 18:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aExSl9Fy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8BD1F01565;
	Wed, 16 Dec 2026 18:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444731;
	bh=XEG2hsJF3IG6Ps/FIF+MJitRThNzz+CR2s70wG5KHqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aExSl9FyUySM/YCh2771Caak+ypeLskF7YKaYIXiY8BCWuMTes5yEfu4BoCGKXtNa
	 mQRZ7dr3RXgdblC8xSMMwSWNNcdTYSQZsEh9udOdxtLlk6AvCOrzMkcYKlIg56EK6I
	 6wl6KMFiktpCRWYFGOvxvt9mql12NtA9mUI51zHg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wajeeh Atrash <atrwajee@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 212/540] net: ena: set admin device pointer before queue allocations
Date: Wed, 16 Dec 2026 15:47:49 +0100
Message-ID: <20261216145252.039073955@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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



