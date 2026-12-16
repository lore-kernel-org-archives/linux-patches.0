Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438327;
	b=Se6fBYKMmgJqv/dvX3upDfAd2aOQkktbgeV+TmnRGu6e5K5isEYXZl1uGYb5AzaEeb4I
	 qabsQ0uDNOKYfoqpktSX+5ugIXahXczjotnvZco2stb+uMfZ0f7G561rOvKpLNQaKA7JD
	 wWS8ImYNeNYQZi52PDqDcOWS+lGeHknYEHTEyFYqCd/7Y00Cs+KCFd4Xh96YdUun9oqYM
	 72yA5vJ91YQdY6cQhgSO1B75JCOlMe6c0StqAQxO6KUdIJJ15sDng0/c4Q8HJzpCPAh9A
	 apbxijsyhnZ7+slXg9qWzfU1UfiMU3/njTqReiV3bR/Ktip+NudUgkH6y48krfFTIOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67spQaaT/g43pEESXC6nSyl97ANVVBQLyqM+HNhDFTg=;
	b=DeRN7jm5LsGAr0PfNG7Cg8rjLQEgY+4tmsklgNJNqA7Rwgrx8tanJnnAvrE2NP4B8TUP
	 G7fAXHYo6uHk6/U3RDlobi279AH7oTdPpNV7QxRd5e3LCYCBMa1BU1RmliYChp2FxAUlz
	 MR54H/PiFOsZlZbkpxtPVy0k7n5cC451a1tmM/PciEEi2S0rCS7E0N1vtyxwFC6sahBV7
	 npn2Me/aJ0eLGpBYRiK07QEH592gIGfiPUtNdiOcS+f7ySmuV36W7DRoTXl+ePLHj3imh
	 jtOIcMS8bQWxbiMcRRF9aJ8a/J38Po7e9gPRV7wATYkc1swyoyAc1TabPYMDKBBf45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zs1bvqoo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75F3606A320;
	Wed, 16 Dec 2026 16:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zs1bvqoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7C41F00936;
	Wed, 16 Dec 2026 16:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438327;
	bh=67spQaaT/g43pEESXC6nSyl97ANVVBQLyqM+HNhDFTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zs1bvqoo24d12t5zDcFRtu8Gz+ziPT0FdUTl6P6Qse8JktcZZgk77bOHtRbAGmsdT
	 dQnwJmw5Gq+CWnK2JbFW2Nfb8FmEobJuPPukqnsv6hXybRTZ8RoCTE47fRokRO3iRZ
	 ZRME7TxNn1zESs6RXVVHabGtJsU0F/v2UWB5cWYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Evgeny Ostrovsky <evostrov@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 302/986] net: ena: avoid double-counting TX DMA mappings on failure
Date: Wed, 16 Dec 2026 15:42:41 +0100
Message-ID: <20261216145336.555523470@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 6e9764591bcc34705d1c7bb13b31b7e161db4110 ]

ena_tx_map_skb() increments tx_info->num_of_bufs after each successful
DMA mapping. If a later fragment mapping fails, the error path adds the
fragment index to this count before calling ena_unmap_tx_buff(). This
can cause DMA unmapping of buffers that were never mapped and
out-of-bounds access to the buffer array.

Remove the extra increment so that cleanup uses only the number of
successfully mapped buffers.

Discovered by comparing the in-tree ENA driver with Amazon's standalone
ENA driver.

Fixes: 38005ca816a7 ("net: ena: add functions for handling Low Latency Queues in ena_netdev")
Co-developed-by: Evgeny Ostrovsky <evostrov@amazon.com>
Signed-off-by: Evgeny Ostrovsky <evostrov@amazon.com>
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261115114233.2307630-2-thnkslprpt@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/amazon/ena/ena_netdev.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.c b/drivers/net/ethernet/amazon/ena/ena_netdev.c
index f5b738ddb49ea..8aab4ec77633e 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -2613,7 +2613,6 @@ static int ena_tx_map_skb(struct ena_ring *tx_ring,
 
 	tx_info->skb = NULL;
 
-	tx_info->num_of_bufs += i;
 	ena_unmap_tx_buff(tx_ring, tx_info);
 
 	return -EINVAL;
-- 
2.53.0



