Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433768;
	b=VlxYuJe/tUQYC0PRrlYg2Naz0kug0eTrui/dvPY0/B55cz3xT3J0MYxEeZcMIKP4P8Dq
	 ers4Me8M8pyraHky007pd+7DZUgj89zK11mF8OEYQsXYI/cO8ub6jYdT+HloqXbjMmhCz
	 6fKj0ENuUp9/F17BjtWNBFuzmdFOMKDQaCXl3lakEB8rclzHwe5S4nQDgpKqTETucYJkH
	 GXDcJpi7Z5AI9vNWYuqGlIzz3GFntWD8IWf+jnXVo2hi86DsGKlCXFnjbpDhbwb1T+K1U
	 Fy9LOKRCJ+7b0/wcGpatJPpq+8c8LH9TQbB+96DvQK2mHA+s1JV6TFmaKjHQcJKl3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ihNxLVgmiGtn4GD9Rcm3FISogM7wZimIKi0c8em2I4=;
	b=uaboCUu8l0AMpVVVJnQYjjAilL2xzZF2UTIZjG2ifrERbuemoPVUEvPe/o8TNgxirjcj
	 sSttBrdGP6hyZ44XbwcBrwDyRaZ38+Fh1Vac3XeNiTtliw/gSJ2dpbbmfgAhH9T/zWXcX
	 ekwsmGmu3l7I7hKZHE8AQo+b2EF2nxd2mZbhdjJvhUje6UH5+oilOPe6J4RStz9o90ql5
	 xovbYqiITyU4UyeFOqJaQqkbXhZNSTsqzHY1cMmGNH5TFICFzoh88U0Qws/HRJUbs/nTl
	 N7HmDE3qloECxfnPLNkbfXTKEuF/7Yqi/dC7DjTUIXSHFgANhHpxkyOEOJTSjnXnjIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f8r7AzwR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0074606A31D;
	Wed, 16 Dec 2026 15:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f8r7AzwR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F2A1F01562;
	Wed, 16 Dec 2026 15:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433768;
	bh=8ihNxLVgmiGtn4GD9Rcm3FISogM7wZimIKi0c8em2I4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f8r7AzwREAq2E+Vc/BTrdW1+7RbiOrgVu1LtjzPfmQq4iHErhKWIodp0lHW91+gV/
	 Si020atCbjxaW02BK22VX/rmJ1W1YbUzzgWrfxdB1bSuvYe6/bQXLVpm73y8ZWZnZq
	 iV9YoEpNvOmD9AVqON3ntzqOHMNkjJ/cJRYOf2hk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Evgeny Ostrovsky <evostrov@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0321/1124] net: ena: avoid double-counting TX DMA mappings on failure
Date: Wed, 16 Dec 2026 15:41:02 +0100
Message-ID: <20261216145350.491013688@linuxfoundation.org>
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
index ecc6f1d827f9c..560b20a5861c8 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -2609,7 +2609,6 @@ static int ena_tx_map_skb(struct ena_ring *tx_ring,
 
 	tx_info->skb = NULL;
 
-	tx_info->num_of_bufs += i;
 	ena_unmap_tx_buff(tx_ring, tx_info);
 
 	return -EINVAL;
-- 
2.53.0



