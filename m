Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380408;
	b=eYkE2k76PqX3pfPvM9WF9QLqC3+WvGF4hFAq4D0L4uhVuuIbASLWN7iuXDx/VwTUY/fF
	 AVt/wkWKOGLtS1FbxllmCVmXHD4WpQyprYpPdkWnd2GkPrB8JCPsJlRASjGChw2vG7r8I
	 ok6vLSa08K/rdq2U/Hp1OGpXM504rs/osYzqAwZVSqI3YJCqQ9t1os5uoN0/0tI0m0yI+
	 IlrNXMJSG4X4ekXO/eTWkpb16iaWnui6MnaOfAwMVZ/nOFVQLzDU8hq1dMrI7KkOV4c8R
	 Wm6s1TYoVzY1MRRNqeU0IG2MWdkoKvZEND1tBdkfzm/RtpSPMwdFpQ4NoUTtAFi4BfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kq4DKiV2IqOphj0UKJCkn1ibUxwCEhC3C+Rz/CMlG0c=;
	b=SbuXIprj8d3ABRIhMdK2F2jwwwzO9xkjvMiaiRu+hoKNCrW1V80Tq45DjEmuzTlXA1kw
	 CyTgP3bFUs2P/J9tHRPVY9ux7iT26p8dUFp6S0/QD/4muUQOWk/mk5RFu0k5Xm007sXDl
	 0hMmIswIodRwfvVVnhYVBRXReYR1QT+BxTsvypfUf4AV935LbDQb+bsNHSMkG5ekd/hzl
	 TvfwITtCAx/lDTl/02gsaDkhJv2V0H2W4zH+oVO40LH135tptQkf9d3sXwtriUCHdGzU2
	 knPxhDnbISrTZNS60UgcHcpKTfBdU9S30j/KHz83i0hHvUvqmJqGR6oTfSZKefavgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UankI8ns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFED606A338;
	Fri,  4 Dec 2026 10:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UankI8ns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17C831F00934;
	Fri,  4 Dec 2026 10:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380408;
	bh=Kq4DKiV2IqOphj0UKJCkn1ibUxwCEhC3C+Rz/CMlG0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UankI8ns9jmzXOfmb6g8QoSOYe+Ihl6pPjuo+CoX63vVkzdc/tT+Q9/YYoIx5cARN
	 5vVZ3POcMfQejmtmwag3jALWotFdxiSLlpqfBCIEfuWxgCsilGhc7txZuJ2WikCLFx
	 K3mycyxFSvpZu4IsWSgHefD/lxWsFqOcro/iS+QY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 259/742] net: systemport: accumulate the DIM packet and byte counters
Date: Fri,  4 Dec 2026 19:02:03 +0900
Message-ID: <20261204100641.942695634@linuxfoundation.org>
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

[ Upstream commit 3e7e20beef4ec04f7601e92e78608333f2ab3904 ]

net_dim() computes rates from the difference between two samples and
needs running totals, but bcm_sysport_desc_rx() passes the counts of the
last poll. Adaptive coalescing then picks profiles from wrong rates.

Accumulate the counters instead.

Fixes: b6e0e875421e ("net: systemport: Implement adaptive interrupt coalescing")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcmsysport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcmsysport.c b/drivers/net/ethernet/broadcom/bcmsysport.c
index 4593fb0058549..38918aa735513 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -844,8 +844,8 @@ static unsigned int bcm_sysport_desc_rx(struct bcm_sysport_priv *priv,
 			priv->rx_read_ptr = 0;
 	}
 
-	priv->dim.packets = processed;
-	priv->dim.bytes = processed_bytes;
+	priv->dim.packets += processed;
+	priv->dim.bytes += processed_bytes;
 
 	return processed;
 }
-- 
2.53.0



