Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914747;
	b=3R7YSqthzPqRRfq4/VWGmppsirLQZT96JC6a48ChtQWD64cNfKbX3JLdTZ+38gK99qQy
	 q87G1SXnoJ7EVdEGF4kaEg8v5oaqDN4lqfafTUfCPydFzBBFC+MKAAO5DAvahRHpgvBFH
	 ClOtzDpxoUYg4GDTLiGLRQQsiwGzeA/YehZM8WH/koEj0nqUTs3OJUtnwuR0/Q5wbQ4ci
	 F8dXQf8BTUXEOapD+PybWN3fHLwty4/nLbAHTDsRv0E8o4ocBSlbHadTXqzk+gVUTj76h
	 iJbPFdB88bpo5wkFo4oQboOVe0NL/EziNUGZEC4hix3nvTeY7gzM7BeUtRRPiejl87Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OZqYdbU2s87sLN2a1cjI2in6gPulOm+xMI++PLqCgN0=;
	b=DgnXBrYwMq4DaelqAss+2lJwkWk5BkFfov6ICi7wTgg85ocIfOPVZBk6MNcwge7PeI8Q
	 XOByglAGScytYZO1iI0hcJQLPSEsVVCS29PxS/rLSeoin9rJFjmdz5VrMQ4ksHjPZXkFw
	 zU4RTnJ1mTVOqltuzGsTwsIjK6hhWJ4Hv86k86+7znyfGmFlffs33t5aVzIFR31Utq7Og
	 AGHNOVY8HxngIrucRSld+m4JqK/QtMRyMY2zLAVTeTDftDlNay3FNZPk5CRGs5LP0GCtA
	 1TYhXp/RQ0ocM8DJ3Lcic11RgUA8tfSsGd3Th4k65hEhKPihn5Ug9Nsd5+C23LCikCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kRMSaR3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1FC606A33C;
	Thu, 10 Dec 2026 14:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kRMSaR3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991511F00A18;
	Thu, 10 Dec 2026 14:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914747;
	bh=OZqYdbU2s87sLN2a1cjI2in6gPulOm+xMI++PLqCgN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kRMSaR3djDpfXQqmgYO/PlKtUsmkXDgahrm5cAr4z/oDJ6nbft169LVE8+NloiA4Y
	 TSl4KlFuZDUdNfyIbyfuWW591sFic89IeyE4Ef9SoYhjBTMDPLR4dGkX772zUSbFyM
	 oTUHGphIHQYRhHbJF/aLhv427QWymdogWpjZ2Vfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 377/592] i40e: xsk: fix xsk_buff_add_frag() error handling in Rx
Date: Thu, 10 Dec 2026 14:37:28 +0100
Message-ID: <20261210134041.894690196@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the xsk_buff_add_frag() failure path to free the partial frame in the caller when i40e_add_xsk_frag() returns a negative error. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c | 24 ++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index a1892373e9216..c10a554b3fc18 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -404,10 +404,8 @@ i40e_add_xsk_frag(struct i40e_ring *rx_ring, struct xdp_buff *first,
 		xdp_buff_set_frags_flag(first);
 	}
 
-	if (unlikely(sinfo->nr_frags == MAX_SKB_FRAGS)) {
-		xsk_buff_free(first);
+	if (unlikely(sinfo->nr_frags == MAX_SKB_FRAGS))
 		return -ENOMEM;
-	}
 
 	__skb_fill_page_desc_noacc(sinfo, sinfo->nr_frags++,
 				   virt_to_page(xdp->data_hard_start),
@@ -481,14 +479,24 @@ int i40e_clean_rx_irq_zc(struct i40e_ring *rx_ring, int budget)
 		xsk_buff_set_size(bi, size);
 		xsk_buff_dma_sync_for_cpu(bi);
 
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
+			xsk_buff_free(first);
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



