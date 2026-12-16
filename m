Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441071;
	b=c1rMUcAlKXjrIUet8wRRJxKTTYABiy2e0y3vRq+QqViSsjtwZXcEcIz8+wFsn5Q7Rohx
	 csNaMczL+AYuf3jA85vbPMX4azG3za2SW4rp5SbGf5VTQ4bhbwVVUtEs7cIKhHXNE4w3O
	 ROccxu7u3SH+bge0/V00RIujXlYr1pcUvZb61D4FJwYsWJMWWp74j4YvQbIvg+UzP7Dxy
	 /mAje1+TkXhdjDmQ8zXNNtWqMgtiS+fC1ihNgoGa3cnVEqFngcEiBeat0bsamaXBRpylN
	 zMALmaUEFzDp8SjH4QjiadLREWByyP1d3ZIiYj27rpJsnuxuB2ptQ+V18WfgaYUYtJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DHvpfv9IH64oUFyPfI0QHSRjff17g19T9rczrFGxI6U=;
	b=x2V1tA8rHlQ8ZysMPF0bqRmyWyswYazPFJqZ2YWbOzkj5CJ4yShkf9QwNAyW7OWwtmjm
	 MeprUs0knJBvp69lv1qpOp1bXDIyrD88YjgKUSad7L3UdvgTRxXAReciIulEUOSnJm70x
	 3yi1Vpf66YuiZMqUJnF4WX6N1BwylQEzeJviB3pxQOod9oN0uMmVWLsUH0J09NO4Lgi8R
	 BBl7MDeckVwNa0uFLJSzroBilLk3zMt9Gza7SUh9vz9UXnYgc34bZ37HxcEXr0AlXPtnr
	 k0kHSu2aJKBeLFdEwM1f6f7TVH+iVnD7P7kGtHja36DyzpmKq24HINXU8/dwDAYsASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AsSnL+P/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD63606A320;
	Wed, 16 Dec 2026 17:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AsSnL+P/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AF321F01565;
	Wed, 16 Dec 2026 17:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441070;
	bh=DHvpfv9IH64oUFyPfI0QHSRjff17g19T9rczrFGxI6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AsSnL+P/OrKu7+agvlFBJP99s1KDr06fIZyt5tOMSQDvR2/1NhwMTzF3UNEl3QgEn
	 SIx16OYE4ymuGOYLeQt0qCA9e7k0JDxLYCubNa/y8fCcSuy0+lpJY4WEEzevdBZnw/
	 moKiV47fdDIpknUv7P1VAsZY4LOkPmr44dnVJ5uI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Evgeny Ostrovsky <evostrov@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 292/747] net: ena: avoid double-counting TX DMA mappings on failure
Date: Wed, 16 Dec 2026 15:46:02 +0100
Message-ID: <20261216145313.810093000@linuxfoundation.org>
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
index 6253b86c52779..55a1e28dd9c22 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -2609,7 +2609,6 @@ static int ena_tx_map_skb(struct ena_ring *tx_ring,
 
 	tx_info->skb = NULL;
 
-	tx_info->num_of_bufs += i;
 	ena_unmap_tx_buff(tx_ring, tx_info);
 
 	return -EINVAL;
-- 
2.53.0



