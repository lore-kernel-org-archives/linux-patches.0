Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380404;
	b=K5znyCwy17TEFxRC5EQ+91IaKwLgtKaE7aTNNOrBgLyat7dyprBQlcf62tLN7wWV++V2
	 mATIS5GL+sCjY6CMBV4VJ85xOJxiv2MFdkkLBc6/q6bcKg2/CBOHXTinmbWjQ8r6iwEeQ
	 7iLdjGvgFV5eeh87+x0LR8AVEhFD2Apj9mbMiEsHZkvySmmdr0qIg85mUUMqlbaEM9aHK
	 78NQN0h2bEvpVwcKgbqXFuECtQyr7wDhTWhUoOuCGMdUDRCNOgMeLj7z8IGl5Qjnn9tN5
	 tTZD2x7sWVRvJ3Ln3E08YNMut/qv1W4Fd3yGMs54UROAYOjQNFAWck58Cfs3GQbcOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NmtnBfjBwf6viNj642U1HsjaLn2tKvY9BkLZQ+4zDQ0=;
	b=BJ2Ga6Upe+zt5YD1VcwHsVmIU4gOzvxPnEsRokJBcI1ns5ILKCKUN0DghgRk99BoAIdH
	 xoxBjZEG0G6syNUJSgL5ZbRR/1bksnYXFVVX1e18xVJECoE6XjK951ifhhBwR+xt5D8mv
	 MgWIYfAtkZNYqybmoIvdceI2ui0U7TkoykfdlDERmveLqpuhBVKtr/QA3f27X7AYm4st4
	 G5HiXeTObdasG4P/X0OQkvVCkA0hVfv3tnTFTBnOMvi0SIlloYv5bSkPi6AajqXIKx6pi
	 V02LvzAy7acpAIvYwMB9mg8RQMqDjDfGg42HvZgsCNzvSVMFTI2E3FBuuVxhR+RrFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MQDq+tH8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468F5606A322;
	Fri,  4 Dec 2026 10:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MQDq+tH8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AA5B1F000CE;
	Fri,  4 Dec 2026 10:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380403;
	bh=NmtnBfjBwf6viNj642U1HsjaLn2tKvY9BkLZQ+4zDQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MQDq+tH8sEymWbKL8ixpFAqYQBobTFFOJuIZP+QSaTsFiUTYrlFoyqaIBYz4EKkgp
	 DTABVBfZDS5cSp5W7CzmpenDNAirphsA/XE/8C+4iOo78GprYCBL3GX1nsjEfwNY62
	 vux2vHSQVvawxW+WZS9Yl8HCuXaFfXLG+OgSGzFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 257/742] net: bcmgenet: reset the Rx discard count with the ring
Date: Fri,  4 Dec 2026 19:02:01 +0900
Message-ID: <20261204100641.888434592@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit e99faa3a16209ea5d0b83cc58b64785efd2d9045 ]

Ring init clears the hardware discard counter but not
ring->old_discards. Discards after an ifdown and ifup or a resume are
then missing from rx_missed. On a CM4, after an ifdown and ifup, 3666
discards showed up as 0 in rx_missed.

Reset old_discards together with the ring.

Fixes: d26ea6cc48da ("net: bcmgenet: collect Rx discarded packet count")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index c43535af02051..dd461721c6085 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2831,6 +2831,8 @@ static int bcmgenet_init_rx_ring(struct bcmgenet_priv *priv,
 	ring->read_ptr = start_ptr;
 	ring->cb_ptr = start_ptr;
 	ring->end_ptr = end_ptr - 1;
+	/* Zeroing RDMA_PROD_INDEX below also clears the discard counter */
+	ring->old_discards = 0;
 
 	ret = bcmgenet_rx_ring_create_pool(priv, ring);
 	if (ret)
-- 
2.53.0



