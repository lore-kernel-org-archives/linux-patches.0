Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916222;
	b=IcyiUNJbFaznyB/h/n/P7BNN6I9CZbIFpkACDo6jexm0g3x230fVlfZOASI1FgtVi+r7
	 ERBTH1ILp3ll+UEGI+5c+k8uXgivQzNJmFcmRIwfL68nI1hWOqdwlmSfvLrza6wD7P1Lh
	 fVVITkElgPZWSXoQWQBYWzg0/VJFpufwj6uY3566u3dwMQRequ03VlxDG7gv8SNJu8yni
	 q2qKDfq3WWDXs8jYXwebC+p9r+Fldd11QzI1EYzvgdxrdHQsIcBX0M0VF6Vdqs/sVJqmA
	 rqKw8wi7PNca/gyPeNxoaXoRPAubeYTOJmD6wVLJt2BMjF1SC0hmKppQaoTwwjJKUUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GQayx731gwpFipoDTuIsPxtXgRxx9KbAgeK+UbvzDtY=;
	b=tRLlM9LLZnD76VM/8n8QXMR5cHWy9JwKZvFLEPP8yLERv9IaStWbJTA/DiHetK3PlpLP
	 yyP31KEsNIP2gwxi9b8/0cxyJ+CC7FyKytjW/HOdLnfK6+djA+owBSU+uEJm39S+qD5JY
	 YWQrxCHq2sUweKPcmuL+tKsJg5XvFudQdIYTQLb6qqHnKZHX2uPnBLItAjb2/Wwyc7peW
	 7ck6kLXrenINLrBep3Q9r8B1nVKKS+r1wWdJZo8glTqpe6Ae+0MQ/lfhSA68dNPEYCweG
	 UiEfjBJsaomfrlMbTT2fFI1J+K9bgaqkt5kEMX6SQTMPZMhXBhbsjT972NMTqc2smFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GWTRRgMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A378606A31D;
	Thu, 10 Dec 2026 15:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GWTRRgMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DF651F00936;
	Thu, 10 Dec 2026 15:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916222;
	bh=GQayx731gwpFipoDTuIsPxtXgRxx9KbAgeK+UbvzDtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GWTRRgMl/uPKSIM+VGt+4SVZj22MgvYxmKvox6vPKYtl5teKyAKcWD/JytdYvysWO
	 JwIRD70CWBd/wR6Zmft9z+yQBInWg09QGLlrcHfG2JA6xcX79997cURPQ95o4dXkDD
	 How5Lq+YTDtIkyk+QmVO+WusLvt+ZMNDB1pXL0u8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 301/502] ice: xsk: do not free in-flight frags on XDP_TX completion
Date: Thu, 10 Dec 2026 14:37:29 +0100
Message-ID: <20261210134031.162035129@linuxfoundation.org>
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

[ Upstream commit 5a9b5e315e101dfa02af5d8d3b27d893ba3e5566 ]

ice_xmit_xdp_tx_zc() takes the frags of a multi-buffer frame off
pool->xskb_list but leaves XDP_FLAGS_HAS_FRAGS set on the head. When
the head completes, xsk_buff_free() frees whatever is on the list at
that point, which are the frags of a frame still being received.

If ice_xmit_xdp_tx_zc() completes such a head while cleaning the ring
before sending another frame, xsk_buff_get_frag() returns NULL and
xsk_buff_xdp_get_dma() dereferences it.

Clear the flag on the head once its frags are on the ring. As
xdp_get_buff_len() then covers only the head, count Rx bytes before
running the XDP program, like libeth does.

Fixes: eeb2b5381038 ("ice: xsk: Tx multi-buffer support")
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261102124950.958345-5-maciej.fijalkowski@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adapted the xdp_len change to the existing vlan_tag and rx_ptype declarations and the four-argument ice_run_xdp_zc() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_xsk.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index f0bf9db8d374d..75f96d02cf2c3 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -742,6 +742,11 @@ static int ice_xmit_xdp_tx_zc(struct xdp_buff *xdp,
 	tx_desc->cmd_type_offset_bsz |=
 		cpu_to_le64(ICE_TX_DESC_CMD_EOP << ICE_TXD_QW1_CMD_S);
 
+	/* Each frag is now freed via its own Tx buffer. Completing the head
+	 * must not release what is on the pool's frag list at that time.
+	 */
+	xdp_buff_clear_frags_flag(head);
+
 	return ICE_XDP_TX;
 
 busy:
@@ -873,6 +878,7 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring, int budget)
 		u16 stat_err_bits;
 		u16 vlan_tag = 0;
 		u16 rx_ptype;
+		u32 xdp_len;
 
 		rx_desc = ICE_RX_DESC(rx_ring, ntc);
 
@@ -910,6 +916,7 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring, int budget)
 		if (ice_is_non_eop(rx_ring, rx_desc) || unlikely(!first))
 			continue;
 
+		xdp_len = xdp_get_buff_len(first);
 		xdp_res = ice_run_xdp_zc(rx_ring, first, xdp_prog, xdp_ring);
 		if (likely(xdp_res & (ICE_XDP_TX | ICE_XDP_REDIR))) {
 			xdp_xmit |= xdp_res;
@@ -924,7 +931,7 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring, int budget)
 			goto construct_skb;
 		}
 
-		total_rx_bytes += xdp_get_buff_len(first);
+		total_rx_bytes += xdp_len;
 		total_rx_packets++;
 
 		first = NULL;
-- 
2.53.0



