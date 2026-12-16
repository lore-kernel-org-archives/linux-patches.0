Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435937;
	b=F4bEuM0SD1/fYeYTZSphQx50NZg2C7HX0a4yWULflZVlUlXkgnD90d6D/MnzrSRnAukk
	 XhMmA5szMa6+tSXHBxkBzu0czhcxWw200QOq4nTM/Q5MjgcJsnuU/km6FrdypGRjjltZ8
	 3Anam+XW3dAp/BXj0Nlq4pRp/hwrX7XRYFCMi43eVCgHP5SOYne0bK+TbKdA/2HPxsJc0
	 nutfNn59h+F8xxZnzfIt75Ub7O5ZgYHu0G4AGhsQjywwFyuas170GCCJSJ2I3nREUyf8N
	 u++cNZXf+K30iMWnXkVv/U+1hJ5xzUPfgoNVfZcFg7WhXsxzt0hEYqMxGc0kcd9smmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SZBrJ09g0sPpUK7wa0qxm9Qfdeek3wLoOvHIZ19TXjY=;
	b=2qE2JqovMqIbY+jrolY8u/icDeyqAQrFqoncao9uoSd8Jnl5gD9Dyk7sPmEpaHCXoZO+
	 8TNbKa1QCF3kbVZMzV7931JVYVX6G07lNRlH1gYeEuxFsyrjN2+4ftbn2J6m+O7GUiLr/
	 sal5VSWh77ICyC4XiEYjzqDgHqol7uNNRY6jMIm6aR3MqlWkNN3ZmaiKjDmj3QcsYmk80
	 BF/HKY+YGW8u8K1ohSTt4c557JO9rgtlD/r0vSq04I8VAS22WHV/pxNZXXSCudRg8uYrf
	 W6ZduLxiCqIVQFQ3tgeteZtEpMj9gHjAt4eo7CYJPKtQ7Fq4Yuuss/Qy7rRMKmDgKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="v/jXdrjC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932AA606A320;
	Wed, 16 Dec 2026 15:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v/jXdrjC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A371F00936;
	Wed, 16 Dec 2026 15:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435937;
	bh=SZBrJ09g0sPpUK7wa0qxm9Qfdeek3wLoOvHIZ19TXjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v/jXdrjCKx4eewd8ogHa7TQXbN7OQJC9QhD1j22bXKn7Bv3TdbXK4/fuC1VjS0cd7
	 ik/R8HGGGSEEi9DTp7T8nB0NPdEDBm64RMvWNp5b+TgxSxf9HtDUbh6DTe1us147nS
	 aHRDtAGkH1trpFFPQaEROBqnuMdG6ntDhzDE2JZ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 0860/1124] i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
Date: Wed, 16 Dec 2026 15:50:01 +0100
Message-ID: <20261216145404.384495508@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -500,6 +500,7 @@ static void geni_i2c_rx_msg_cleanup(stru
 			geni_i2c_rx_fsm_rst(gi2c);
 		geni_se_rx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 
@@ -512,6 +513,7 @@ static void geni_i2c_tx_msg_cleanup(stru
 			geni_i2c_tx_fsm_rst(gi2c);
 		geni_se_tx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 


