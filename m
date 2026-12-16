Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439526;
	b=tlNSup9D+S15FGwxw3PwBfgGT7BJsoHvFKxbAvMXFisCYL9CE2xVWmv+3IWUxKkTuW9g
	 +pkpCKEYJtXovvWkhehTulP7AGaUh1oVolmOzi8Ss7eslPVEOobGMHDu0jAvBLEi/eKxf
	 uzkEc7P86huSS1edb2lawZOP9WvK1je8kUUSwvGetan1VHV2zfNMu4FTvSilWLLFXaj2j
	 UO8zxitDPKS5sByuS2wN7hRUeIDGzze2u47NVeeeKs9Jhh/wYlyleNkSiw4tScI5igyL2
	 wOqWbw7r6h95m0Q7uwPyqcGYgZzMxZ68eh4gefnRXxuGwcohj3QwlctRBMGakNk/pYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DU4prELY0EuCcfnHyJPA5snk3pVGNcFnr2OSzthma0A=;
	b=XBizZSwTa2ZI8vExkR+KAjwrqpP0cUYNZQG/ZNvgH+lwHSeZoCUHTU9g9R9d9eOuZCem
	 Cb51QUX7kDHngNtb4x8hgVfwRIelr+pOKsL/w4YJhb/TBkyZiCS8fQ/p6OYwOLslwgDET
	 GDJENCdpxCGTYHf1J6KcVjcnmWSwsaPXU9EXBRk/sEMV4xRW0WNOo1EcjzoJGso8M/Pc0
	 6gLT8xX5naX8xunclQfAiigeJUsyAV/ondToZPle0r16Cvcvq42QOqOlIrYVVocazgpyV
	 INLHt4v9arX+2oT49Lz/xyCEiXeqLKt0d2y6m6vYs2AiVJZDfVQVJjg0LSPANMqCqRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iV6XJQsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A42606A324;
	Wed, 16 Dec 2026 16:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iV6XJQsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3B211F01569;
	Wed, 16 Dec 2026 16:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439526;
	bh=DU4prELY0EuCcfnHyJPA5snk3pVGNcFnr2OSzthma0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iV6XJQshNdLpc9Smy2NaaVWcEdpQlW8VTrMaBAOBipJtJ1xBFtp1eivv0dhUerDak
	 PoJULlIZ83UybidO7o9zHxkGyC3psu3vaxoDHpO7Htbl8M+PyGR7AO2b8r8Kg1ReZK
	 fSMvZSckxHjJwce17aAChTY5NdB53XisBf6YcnA8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 729/986] i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
Date: Wed, 16 Dec 2026 15:49:48 +0100
Message-ID: <20261216145346.390351578@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -433,6 +433,7 @@ static void geni_i2c_rx_msg_cleanup(stru
 			geni_i2c_rx_fsm_rst(gi2c);
 		geni_se_rx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 
@@ -445,6 +446,7 @@ static void geni_i2c_tx_msg_cleanup(stru
 			geni_i2c_tx_fsm_rst(gi2c);
 		geni_se_tx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 


