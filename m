Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443865;
	b=ZAzhD/TNOrrxX3atXbmSIrRDMt7cIkRrxI5mDIFwjbxJVtdoRAq+zHJRjjT2tzsBfGbB
	 tPA4R/3u1x2t55xSyXXKXehcWDoI+P21PhP68+njyZILbdCHkHifofGP5dm2QV0qb/MaK
	 MC8NCB4vwsG6L8NOETIR8RLUvOAsxhCKQNbwOWLxGG9tSyQeuo18RgBvCttCCWomadG7h
	 XBPLD/Uhmn4O3abJWGMcPD/uHJS8ugBUqRXNn5pcvLG8USGrv9APWZLwR+QysNkxPjTQV
	 uZXyrvqZmyAAHKOkEdkpAcGCR8EnhDQBgB2NfyqW9VgNqp4ZnhTYpaOvb/LhO7kaBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W+i4AKThXaQVkpxKXY+PDmhQal3HwQYIflX0rdLdWEU=;
	b=4H3A7KjgF8c4PEKMygfINDdJxHY/9KgIyQQcuqrDMJ8gAjE2tfoWEcfxWhkizdlGdZzG
	 0Q65hDBZj/gwMo5hIpCeeq5vB0BmfLFq6H5EDlzxzI8Whh+SHFglIjclxQcRMdGOPoKUF
	 Lq3uqkPBT0X3qH/rRtLF/I5KQHvrf71pWDoAz9tJPlfL9gA4Z7BHX6LxtZFsAfJ0pkNUg
	 mRis2IbYQmCDtIuOrn/Lh3RUh5YDQyY4b+7zNq5jMr++7tyC0pT7YRX5PPm+0d3sPWsE6
	 MsJraMNHBfwxVNv5emKuMFWSWna+VPuIzdbMgtUHRI3fx4QOIQ97CrHE0+h81FzvTZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jZcpZZtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC2F606A336;
	Wed, 16 Dec 2026 17:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jZcpZZtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528961F00936;
	Wed, 16 Dec 2026 17:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443864;
	bh=W+i4AKThXaQVkpxKXY+PDmhQal3HwQYIflX0rdLdWEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jZcpZZtTpZrsphGvVT6JxlnJ/FZp/ye9tz4KzceVa2YVcuP960G/dMSLknvyVwUrQ
	 2vmRTrHDcDWFBv/OiewGX09aVSU5FTA0SqFRAj/U+WMwe2TZd34GMg3vQe1xrGXDF6
	 KcGE5oWQONkDG54UufU1X/ySxhCdR9/JM6LaTY5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.6 539/631] i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
Date: Wed, 16 Dec 2026 15:51:55 +0100
Message-ID: <20261216145308.526950315@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -387,6 +387,7 @@ static void geni_i2c_rx_msg_cleanup(stru
 			geni_i2c_rx_fsm_rst(gi2c);
 		geni_se_rx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 
@@ -399,6 +400,7 @@ static void geni_i2c_tx_msg_cleanup(stru
 			geni_i2c_tx_fsm_rst(gi2c);
 		geni_se_tx_dma_unprep(&gi2c->se, gi2c->dma_addr, gi2c->xfer_len);
 		i2c_put_dma_safe_msg_buf(gi2c->dma_buf, cur, !gi2c->err);
+		gi2c->dma_buf = NULL;
 	}
 }
 


