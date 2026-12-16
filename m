Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442132;
	b=FK+jEjf3Hl/GJQiJ1KpnxRxMU4GtpjADls079lhKUKDHrC9KZbfIkF6kC4lhPCTR0N9f
	 Qoq8N8klWZfgktChSk43FoXxXl9tEGn18efAdnpBO+dupPcS8eyVh1ffX54cKugF0xnLA
	 PC9NEe/r86s1A/xiv17gzkPk72LFHOT9QNt8fPL0QLcIReS1/NKjQrHrYRUnMKUk5JKzj
	 gZGBDpZFnEfahAyU+GI2DfVrLMb+lHKm0tu8X/ExSiqgWNgb7Z7QCu9BK509M3xFA1mew
	 K2NgT6a1YAqTsizrm0i1VvCL3x7UUX4mozZAmohb6sHyGM+9mjez/54339e9/ULaTgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uIb/t06vntawWxWbMMBdfq03IA1NRbz1/Cabo7WdXV8=;
	b=yUmMEOmadlE0vUMKelqNlCUgWEL7gZXdAuDue94a+nL71OB6AXjEp6fl2c+DP7mq69oP
	 jSQo1G1P0E7m4VkP/2yUbaO4nyUv++kNZ0zMLIhbIgvI0Y8zC3ceXxmimGIBBQ3MoCz1d
	 z45jdxMMz8aHDiTkJzPKCEwYJ7tcCztc81Ha0gXjmMBAIiGlyZSgBcfJpJae4t0iI+mvp
	 oVhZn7C+x/xNasrgYUso7r0ZOhsNG08kWNJ8/81Vjkw5TuEFmYPs6v36HEaHBOQWGZovF
	 lYJSQQCGsvsfvwponTaDD9BQMgxGvxEn4LxcYwu8M+2645tXMlMAQVvcdbUZl7qFUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="yly0/2CR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E96E606A31D;
	Wed, 16 Dec 2026 17:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yly0/2CR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14F91F00936;
	Wed, 16 Dec 2026 17:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442132;
	bh=uIb/t06vntawWxWbMMBdfq03IA1NRbz1/Cabo7WdXV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yly0/2CRFL8YY1q5RyG1K2Mp7WdfhVsVmbOhZC1BuZvzR2cUwDFdsfBbFgvblgmAj
	 9igCE1EjiTOb7IufsIt7Kc42jwVJT/Y5vKL/47in4AMo7gQZ7O51mrLdaZTD7B8DFy
	 6/VRSC+IN8+0JCdS58IUgB7YUpdE9t2Y5VPej00U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.12 633/747] i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
Date: Wed, 16 Dec 2026 15:51:43 +0100
Message-ID: <20261216145322.581251030@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -413,6 +413,7 @@ static void geni_i2c_rx_msg_cleanup(stru
 			geni_i2c_rx_fsm_rst(gi2c);
 		geni_se_rx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 
@@ -425,6 +426,7 @@ static void geni_i2c_tx_msg_cleanup(stru
 			geni_i2c_tx_fsm_rst(gi2c);
 		geni_se_tx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 


