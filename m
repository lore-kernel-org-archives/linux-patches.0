Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385331;
	b=Eup10RnsV+LXZ0mznWNIJ9gn9DmFg/j7uIRzmjbnS+RFafHRhnrcX3KA35GvaLifVCqs
	 8fGwpOMT2egBo2mCAjzhG7816aULH2mlWo8mKgpCOZZSUv2UoHjNqz2iTx+W41Ewsn/ks
	 AWk+FdNGYGSnsbXl3klxIWZbgTBSc/7jcuZ/qZHXFGyiqumcc49nrddgZdOBlBkV+Pw4P
	 pkYtlpRS+Kg+i6e4bq5P4mm2jtvdX9zrTXCDH8MTxsX7xRZly9NkscbcFxmpJy3z315Up
	 iD0xDr7O4swmsv9ZWMI7MhKLmkGzx8tbRZW1x2Wo8ORHVPrBFeL/DqXZYV08x3Y/mPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385331;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6O0lCFcwMxlEVPL49nKEidZ2mIL+0Bzfntc6Cv3Nutw=;
	b=Yqkq0WAxn+p8PXCzirgrQKuTvUnQyLSW+uYv/fnHqomdt5MmsYg+Visa3GMXVp93ncCM
	 5hHasIDMD82FgvajMz3k3hRY9s2Y69cTHDqYru1fRtvg5WpkSc7uf9frwzWjrKeKgWbVn
	 cOilSTQ5p1iSHVxIoz/z58qCusAI9p0ODoUYVIMqVXMCsZ54zEdU1BRjkVgpJljdK/86L
	 /xlgf5cJ9SJ//NoAAI/ZIJv92pmPVDbkTXLFsLx7BcZaeIS6LUSQNeVZRWQFWGwz3m/o7
	 IhzD+QeMyoMenPWfx7Ya4kSSfs2Wg4Bz3rVtTzLQ4dnYaF02aWhSJOhKwmI3tlwsdRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VYCqv1Qr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7A4606A32C;
	Fri,  4 Dec 2026 11:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VYCqv1Qr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999891F000CE;
	Fri,  4 Dec 2026 11:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385331;
	bh=6O0lCFcwMxlEVPL49nKEidZ2mIL+0Bzfntc6Cv3Nutw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VYCqv1QrO5+lBrfpJqqJQkHJrAuT3fqnKFubE2ji8wmomSaEL4D+NBUDgYB7UzB/0
	 ogqWyVvVKzS/2cbAa6dAdYw/vOoPXcc8WSd+cwUNyH7+KR+hiCJMuJ5TxXmgXVRVNC
	 wzBihG9KWPFXw0+pT+yTQrhWSq0skQiVI6Ecs6zk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 0513/1167] net: mana: report RX checksum offload for IPv6
Date: Fri,  4 Dec 2026 18:59:00 +0900
Message-ID: <20261204100715.429700002@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>

commit bbcd02741c4cfbf9e1c59b1906f21ef772bd15eb upstream.

The hardware validates TCP and UDP checksums for both IPv4 and IPv6 and
reports the result in rx_tcp_csum_succeed and rx_udp_csum_succeed.
However, mana_rx_skb() also requires rx_iphdr_csum_succeed before it
sets CHECKSUM_UNNECESSARY. That bit is only set for IPv4 (since IPv6
has no header checksum), so IPv6 TCP and UDP traffic is always
checksummed again in software.

So, only look at the L4 result. For IPv4 this makes no material
difference since CHECKSUM_UNNECESSARY only covers the L4 checksum, and
ip_rcv_core() always verifies the IPv4 header checksum in software.

Between two Azure Standard_E16s_v6 VMs (VF enabled), IPv6 TCP and UDP
packets (including VXLAN over IPv6), now arrive with
CHECKSUM_UNNECESSARY instead of CHECKSUM_NONE, so GRO no longer
checksums them in software. Calls to __skb_gro_checksum_complete() on
the receiver during an 8 second iperf3 run:

                               before    after
  TCP/IPv4, 12.2 Gbps              23       28
  TCP/IPv6, 12.1 Gbps         8728419       25
  UDP/IPv6, 1.5 Gbps          1071380       20
  TCP/VXLAN/IPv6, 10.9 Gbps   7934373       18

Cc: stable@vger.kernel.org
Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>
Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Link: https://patch.msgid.link/20261109142856.779955-1-hamzamahfooz@linux.microsoft.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/microsoft/mana/mana_en.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -1554,10 +1554,9 @@ static void mana_rx_skb(void *buf_va, bo
 	skb_checksum_none_assert(skb);
 	skb_record_rx_queue(skb, rxq_idx);
 
-	if ((ndev->features & NETIF_F_RXCSUM) && cqe->rx_iphdr_csum_succeed) {
-		if (cqe->rx_tcp_csum_succeed || cqe->rx_udp_csum_succeed)
-			skb->ip_summed = CHECKSUM_UNNECESSARY;
-	}
+	if ((ndev->features & NETIF_F_RXCSUM) &&
+	    (cqe->rx_tcp_csum_succeed || cqe->rx_udp_csum_succeed))
+		skb->ip_summed = CHECKSUM_UNNECESSARY;
 
 	if (cqe->rx_hashtype != 0 && (ndev->features & NETIF_F_RXHASH)) {
 		hash_value = cqe->ppi[0].pkt_hash;


