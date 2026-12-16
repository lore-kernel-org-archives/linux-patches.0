Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445478;
	b=TJliQbSXbrvogX+BttevLDhhFQ7JnicDZroJYYDdwXHxl8Q0BnQDXovv7okiVe6TgYKX
	 ctgforWQ/2LraaIxHdbICnkhfy5yP8QtA3pQ19QJXnJ1a4CbSE9fEYFWylyLBKF1SG9ZM
	 1Uf/5vE81DBYn4B/SoMp00rm20kswiECY9g+ZgYdn/eNXXI4kfwPMu6A94SuglbFIXcbl
	 WazW5Y/Cc0DBBDXno5s1VUaP8VEoBTt8QSUTH6so3ZcxB6RmDlfN590CxYiY68Nri1tc2
	 9le37Zt6FltDW2CytZWRlQ1U45aSM1WjG54h0WPpvAFkIOYWd+7jFdO2AsvjM0EQ7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=diiwuh6fV2RG9E7q/QnCyHsyEngsFZW3lBQwY0+jwIE=;
	b=fXewbdk41JmUbUcTmuA4G1x+/QcNg5dmbDw3sgPoHk1d74Rx2QQs15AQZE4AYBl4FJ+d
	 uN9gnSaiDKstztOIXlGHv0D7HTsAcmXGaSVYGu5LAZa+s4Iv1ugDg/wjLMt9sCdYflUJC
	 h/CSyk3VtAsj/4MrzyIDAH3tiLb7FRCcUXi/j1CLFIgR9J6xpCshrC11sUx3K47qRlRqF
	 TjbSwoAQsphHf+YUBzytB3RyOBwsxRaDLkBSetI61EtzweAw+5Nmjwyg5FYKWbxbjn1SX
	 ijqGFILBNXJGqKytb2q4GVhI73pl9SWSonR5Ppp66b6ls+FP807nCW4eOq9thJobZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FcWFos+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C002A606A31D;
	Wed, 16 Dec 2026 18:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FcWFos+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F77F1F00936;
	Wed, 16 Dec 2026 18:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445478;
	bh=diiwuh6fV2RG9E7q/QnCyHsyEngsFZW3lBQwY0+jwIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FcWFos+21/JpKw01bgzNHy3RXql10knBEyn8A250DpPMvfNVNLwzNpiaF2htlRN5H
	 FOSHcbj+csgm97lg0bow+veG/QIrlx6gGBMFr7J00h0oHEqpARdCjlfv/couvl8GGN
	 GlTQ3KzXzArLstzH2btPT4jHbBIqe29/Oy6jJCG8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.1 475/540] i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
Date: Wed, 16 Dec 2026 15:52:12 +0100
Message-ID: <20261216145259.374777395@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit fbfde1cf74356d8f400ca672c4930f475a9b3fc6 upstream.

geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
gi2c->dma_buf without setting it back to NULL.  If a subsequent
transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
gi2c->dma_buf retains the stale pointer from the previous transfer,
causing the cleanup helper to unprepare and free the buffer a second
time.

Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.

Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
Cc: <stable@vger.kernel.org> # v5.12+
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208163248.1658285-3-lee@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-qcom-geni.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -386,6 +386,7 @@ static void geni_i2c_rx_msg_cleanup(stru
 			geni_i2c_rx_fsm_rst(gi2c);
 		geni_se_rx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 
@@ -398,6 +399,7 @@ static void geni_i2c_tx_msg_cleanup(stru
 			geni_i2c_tx_fsm_rst(gi2c);
 		geni_se_tx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 


