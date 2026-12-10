Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916216;
	b=YBWSFNcvOzukL1q0ZekEwRAbB9n6itZKnXddCmG9SUYF273hUuJ8wrVxEqoIcrPhwj5B
	 AGrd26SRUCRzmun85T41V7EnWVproLImfYLzpC03TgJ/a2T2WOVnvYjHUON/YXsTw9aLK
	 mZQDCAhiCDSouPMCw3LKCEjp5PylIGhcjFxquDT23xIlSgnEToaX2cQR7bQGzb5heQcSz
	 ZNGfyXz+X/WhLv6vwCTTLjGMcKkqKgr24fAJlozbe2KWJgrJWRLRVkSnr7BnEfMv8q3uQ
	 w0QIszzE4STNa0hp+sfjn08SklxjYM+NbdJ0wNvEQKgeKhHXL7E/bAkjWFXaZku5P2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vp6bRWJlzS8fQsyWleBT8h0R93IUFhhIqbKyZFQRrJk=;
	b=esEGitjBTlLq9B+5JViGpJRJY9UZZbPG40JkoXdrs4ll4OyXHfVFEV7ZpaXoV6nxj/XK
	 ElhkUC5Yujqx/j2UU8XeSPexCk6g0DW7Oyefoh180ecdMeADnQK6unuF63nkQ1wVkmYoc
	 hQy70cm/vNO9xnbFvCY4Ipocog5Qb582YWfzvmgGs/GDuOOIxi7h/2ai7CLosQxDQVVeY
	 u2FtIxT1Vp7kHKuUWLFsGbiFd/gEEX2obXAMFB1q5saJAfmpEA/oNl0CyOb8y0OOWxkMW
	 OFM8Nbnts/RNeveANZDH2Jg5RZMm6ProziqH2rRCOCTqsU7P+DD/H5Qc7SjP+fhnJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQCqdtzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FAB606A32E;
	Thu, 10 Dec 2026 15:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nQCqdtzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C800E1F00936;
	Thu, 10 Dec 2026 15:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916216;
	bh=vp6bRWJlzS8fQsyWleBT8h0R93IUFhhIqbKyZFQRrJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nQCqdtzOfPj62g7IqxvQNMFDIRlhOILYuMQMWIcSWavKe3KrDcJiN2Yei/EH2E79a
	 VcViX1v1Us4VRK4DOAHN1Iqp8pN17ON3tNuXeYqypyZ4rCa8Ssi2zgom2dKEQvHvIu
	 57XSkfBPMzlnlmFuWA/36InanCNYdEpr2inXpgJA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 299/502] i40e: xsk: fix xsk_buff_add_frag() error handling in Rx
Date: Thu, 10 Dec 2026 14:37:27 +0100
Message-ID: <20261210134031.108220007@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

[ Upstream commit a259b7ec09efec032d5521dc2eb751a959c11d15 ]

When xsk_buff_add_frag() fails, i40e_clean_rx_irq_zc() frees the frame
but stays on the current descriptor, so the next poll restarts from the
freed head. If the frags array was full, the retry passes on a frame
missing the freed frags, with its head already on the free list. If the
buffer is a duplicate, every poll fails the same way and the queue
stalls.

Free the current buffer along with the frame and move on to the next
descriptor, as ice does. The rest of the dropped frame is received as
a new frame. xp_free() skips a duplicate already freed with the frame.

Fixes: 1c9ba9c14658 ("i40e: xsk: add RX multi-buffer support")
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261102124950.958345-3-maciej.fijalkowski@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Limited the change to the receive loop because i40e_add_xsk_frag() already frees the frame head and its attached fragments. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index b41537c43d678..9baa76fe9c691 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -483,14 +483,23 @@ int i40e_clean_rx_irq_zc(struct i40e_ring *rx_ring, int budget)
 		xsk_buff_set_size(bi, size);
 		xsk_buff_dma_sync_for_cpu(bi, rx_ring->xsk_pool);
 
-		if (!first)
-			first = bi;
-		else if (i40e_add_xsk_frag(rx_ring, first, bi, size))
-			break;
-
 		if (++next_to_process == count)
 			next_to_process = 0;
 
+		if (!first) {
+			first = bi;
+		} else if (i40e_add_xsk_frag(rx_ring, first, bi, size)) {
+			/* Drop what has been gathered so far. xp_free() skips
+			 * @bi if it duplicates a buffer that is already on a
+			 * pool list. Remaining buffers of this packet, if any,
+			 * will be processed as a new packet.
+			 */
+			xsk_buff_free(bi);
+			next_to_clean = next_to_process;
+			first = NULL;
+			continue;
+		}
+
 		if (i40e_is_non_eop(rx_ring, rx_desc))
 			continue;
 
-- 
2.53.0



