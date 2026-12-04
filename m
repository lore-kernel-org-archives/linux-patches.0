Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383681;
	b=1PcNYJ4Zd78zfwgEEH2h9ae5aqIENh8jXmvqRwn8wfKjsxnYMTTueFTkvLnNeL7AYGEc
	 ZgwOS8ChaYjF1uhPnomS6ixdKc8bNayrkhcpctpWZOlrO17k4I9M2IyUtJLXgfYq6Y+IP
	 prrtUj+eIrmPKP3+sYhowDh5DwuN6w54ajgaH1w2UxK5TU1B1S0uXPDHG+7ZI7F3krMyb
	 KIm/JY3xTFo6Xw7Gyr9huhYaudsZMZFU5YND3Q29UsDpBi7Wk/6/aHf9S43Ir3sIWipaT
	 tGheCLpwI+0gTZWgrpDNphTz56n9Eg5SxQTgO9IEeZmaOAz4uiXWizWWwyzRa8Fy8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kA0vqOnpT5S4sTWqnuDGqaaktyaIqdwkMDpzpwjeSZw=;
	b=s2xuuL7AZnpGcBts7jgPenHFMDC36N9vt8nJRI/D7h70VeSClG01RDBy9gbbY3ahG/I8
	 DLL4QbzmMWwiTrMLHPNCbk2IyzAVyVhyS4DAGx1fvaW6Wc0I7Tfgtx6on5GKjsW7X5m5b
	 aqT+6gMh/cTuzn2jZgTQ+dPwCeZFFE6/uC8yHb5j9+bM1dIlyAQXW/0p4wV8MDmkavbth
	 +rReqZDpZR7Sdk0DJAdjx0HT6uIdjHv62VoAPxkn7z6Zb4scruaoJp88adlZnmt5x0S8A
	 DYFwS/3FU+UYtpg8oM+kjdTC80MKhS9VSs7XoB9eTJPpzLbJJIo0/v7FT5U9q0XwauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uk9nEvy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D321606A322;
	Fri,  4 Dec 2026 11:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uk9nEvy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0A81F00897;
	Fri,  4 Dec 2026 11:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383681;
	bh=kA0vqOnpT5S4sTWqnuDGqaaktyaIqdwkMDpzpwjeSZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uk9nEvy2q+J6uivsKHKpwr23/lZBr4xKecwI7f1jnlD7OXO2UsLdsHwbvnvqAeABG
	 DwTdaYCpwT1w3Hdacn5/dln+by5lzk26NI0qu18ty5hGc9s3fNHZbeXozWcxixjRjF
	 L5TzhdcL9X9UEq40jETFDy2IUB/7IvPSj5i1mGEg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 285/555] net: systemport: accumulate the DIM packet and byte counters
Date: Fri,  4 Dec 2026 19:05:28 +0900
Message-ID: <20261204100619.976413956@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 8dfe9bbe8207a..40880d9b5f32c 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -878,8 +878,8 @@ static unsigned int bcm_sysport_desc_rx(struct bcm_sysport_priv *priv,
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



