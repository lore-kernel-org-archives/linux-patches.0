Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444728;
	b=iPTT7so/A3Bub3CoHNMBjOp8G5FqnfjgBaTg8UDwktGnURv0mGRqC54sDk8+cdq1DwLi
	 5R0G9Yxtj+c3QjDbYlK9owShUw7snaQy1F0LfRI83vOz3QK2124/XBoc1fTSV126cjUaS
	 70+oD/93EHa4/D62SHYzPsQxJrTfbS03j2WLG7l5Zew7TCzwwZFpH4TscBPt4bSB2avnv
	 p50Jo34JbHQIjfDaShFA6VrcFWSXbLXCBviLVGZnfv+7qJIeuA/WaxqClIp53nWOJJ6t+
	 nI6+Vh+cceK14yco9JzdMJUusxY447G7uo4dNv0zTIefuEGNa+zK/ED6cpnVD97gChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ePtGbmSrGqhcXNDrmayNY5AB4Gtx+aLHTabZBjzDnKs=;
	b=Odo/FQocl83sdBIsEvJ6ZY95mGXJZvWn/QdU4NREFLDM44jnXavkyq4JT8lAvY2KYCCi
	 H8uKb9PpdhFBotQwklyEkm85b7FxPUlWbWdHQv4LFcCxjVA5q+VpfTqN8+Cmlbst+G00K
	 qLhKgQax5Id2IkR5bGR9bbmT3iAPrvG5Zcr7p2gnggtEExhF4qsYKCZQCSwZg0bNCXoPy
	 4eU7Y3REElDxyA7u+51754WjOVdGfV/MAK0aIKXutwKhWxV+CTuVr0muYMLuY1aPehi5f
	 DZk4A9FWDxqNUbWouWdaSBjdOH6q7xIhSfsJNYtDiOt46vuV0zewX70ZZBDIX+RJMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oDqkmKZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D47B606A32F;
	Wed, 16 Dec 2026 18:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oDqkmKZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57BD1F01562;
	Wed, 16 Dec 2026 18:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444728;
	bh=ePtGbmSrGqhcXNDrmayNY5AB4Gtx+aLHTabZBjzDnKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oDqkmKZJteHJ3BZt4CAy1+tJw2ROxq4AFy6jvXdMMATr32ztQamtCgqWKcTHcgaZZ
	 ySiv+FiRm/SxabFW/PKcn2PZ7iseBuWZk7T2tUm0b+QATMguuT9VUpmIi8Tf90+lib
	 DDQkG5svKgiJlisAA2ltQ11+v3AHmqA9RLQ689kw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Evgeny Ostrovsky <evostrov@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 211/540] net: ena: avoid double-counting TX DMA mappings on failure
Date: Wed, 16 Dec 2026 15:47:48 +0100
Message-ID: <20261216145252.014834022@linuxfoundation.org>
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
index f7c440276463b..a312acf22664b 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -3135,7 +3135,6 @@ static int ena_tx_map_skb(struct ena_ring *tx_ring,
 
 	tx_info->skb = NULL;
 
-	tx_info->num_of_bufs += i;
 	ena_unmap_tx_buff(tx_ring, tx_info);
 
 	return -EINVAL;
-- 
2.53.0



