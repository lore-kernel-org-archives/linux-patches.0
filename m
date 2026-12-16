Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442977;
	b=XHv6icon4QgRAGBYnI8PhrOzFKFBANeftL+cbHEJ1oWNREWLLFpodExV2In1agIIsxYv
	 Hx7SBMiYynHn42rkwI94D7Lu/0bLCRaarxfahj3t9hHg/RzNlIeZZlxDmgoy6eyRib+Rc
	 lc6jcDoiQ5lkmeFlR8Bf1Ijwn4/+jEy/4VBM7yPffgFsT42g/y0g6+VYDlVm8jroXXmIG
	 uASLF6m0sGmF/I6F/lWQ/SbfCBoYcJ29KEPkd+4mxRqZSKVcATs+Y9ph9QXrgwiQIzdFj
	 eO32vQn2Xc7Q8BMYlb1JC2s0vPRsbv8TpncB6I9kEn944vkTog/2kV3yuBYa/etUgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vW6jdqXf1plHwsl2odZd3h5udmkDuEE9dg429VAKYOY=;
	b=10r2eX2Jqp7g4T02ZCmtPH9s0FlJOX4l7/+jxfeJx87wcHISRsU5QaiKayKrmcgoWQLp
	 0VNt2JVK1yn01XnzwnPDF+4r6PgUoB8yCmT+iGKXByZ3r3nZpmBfljr+eYV971Yc9EZks
	 HH+WRD49mh+9UAX9QWVMyAlViXVWFU9Pj6RJDwt/+PNtBpa81DYzV4rXmrEpcqUaZWFMK
	 i5/hcKhEvs73DaZPYqYf8YpYCSRGo2pdOsvbc5K7dHwMWWaYkg9ZuxaM1qtggZ5ZhY+qv
	 qh24Uv4BhYHGFnsoWN9S9G+04/ITbhwh4xBkRnJB/+3PEt05WMe5qRG20Uaks9V85yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ljbF7PXy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AE4606A33B;
	Wed, 16 Dec 2026 17:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ljbF7PXy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117C81F00936;
	Wed, 16 Dec 2026 17:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442976;
	bh=vW6jdqXf1plHwsl2odZd3h5udmkDuEE9dg429VAKYOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ljbF7PXy4d4LylWxphkKAQipeHDeuK+aeJBxllbshVO7c7Wk+0SQfmXwQhSSIQDFl
	 C+07gPswp9bNyipIWpzLlnB7rGHJswQrwBqX0A5xr41nWSGNPLGtz8A5jrag3AGeVb
	 5zsx9cMm6RT/pnuTiJxIeANMopbtTwL2SzC+b6gw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Evgeny Ostrovsky <evostrov@amazon.com>,
	Avi Weiss <thnkslprpt@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 227/631] net: ena: avoid double-counting TX DMA mappings on failure
Date: Wed, 16 Dec 2026 15:46:43 +0100
Message-ID: <20261216145300.169432813@linuxfoundation.org>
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
index 94937bf5d4f48..19b1c47468a84 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -2568,7 +2568,6 @@ static int ena_tx_map_skb(struct ena_ring *tx_ring,
 
 	tx_info->skb = NULL;
 
-	tx_info->num_of_bufs += i;
 	ena_unmap_tx_buff(tx_ring, tx_info);
 
 	return -EINVAL;
-- 
2.53.0



