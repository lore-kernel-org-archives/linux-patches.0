Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435812;
	b=YqW8aqOdyQPRuEg3q0B6JI7JDYkyV6xw/9Xo7sPjcKxVky5Fj8QUvPbzifGWx9WJirwq
	 OoBK03AxRCMWb5mulaYoNxmJUz2TgvLEmrpVQx3m8HtRJahCHwOoqHvdN2TeWt/kaJNb0
	 A8vHSL2TTZoNg7yRPkodbKGtqkgYUNKqFM/s80KuJUyKmCP7zScll5czbrtT26jecH2hX
	 Drp4ghH/I+fTHwC9uwTyn675owJD9zyCqu0sg2ZKuw2dvgCfFYnsIE7gfizDOzoZvrT8r
	 Cu8+b6ccJYPY9uGMCuONk79eeHXkZ7QBlsMedtKIFuttxlFfttSrclXFEeCi9CY+hBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KSDfHNBGjuISkF01izF/NA8zY2O4iMF9+ljheZA9o8I=;
	b=HTG+nKKZ/nf1OrStVufRPw8lej7hyfNo2LJcd29/PtFZuoLW2NhXGZxOWRVUjvIxUdfF
	 vLfMhTgPHl8v/bnPJyg1XbKxHJDaxYSgtrZtvkFuzZlF0wYG9tMM1lXoY/DrZ9LXCzoAO
	 IZ9TbO46Qo2fP8QxuTrhnuf0gmpw09YvnQHSIc5IE13MqyCaC2HV0ssGr4imErnRp+8LU
	 xIvl09sYVTyuPOyrLE+om8cOlOQLEqDOjv2F78kR3PLfVnI0mGwPaNCaJxN2HwRT/y17Z
	 3fKmyL/QwCMIeHKaBAjSaRBNx3LgD6yiGx/mqQvvPAcELr2/vA41hg0U+KbU7DnoP7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XitFZL2c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3446A606A320;
	Wed, 16 Dec 2026 15:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XitFZL2c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893ED1F01565;
	Wed, 16 Dec 2026 15:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435812;
	bh=KSDfHNBGjuISkF01izF/NA8zY2O4iMF9+ljheZA9o8I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XitFZL2cy1WhK08Y744qJmqKsF7vNPuXOVXieh9D6Rqu3U0JHtNyaIJ5muoHYQSpm
	 vf8DZ6wM4H+jXvKmT28TONDlvcbgci/L8T5tQaZR7kzYFpcT3klF8XLn1x0A+XhLLh
	 gELV+HkY7WkQXaeuX2WL3FMexsRBEp0wQCXl+GvA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 0833/1124] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy
Date: Wed, 16 Dec 2026 15:49:34 +0100
Message-ID: <20261216145403.698163079@linuxfoundation.org>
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

From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>

commit 5a3d7fad06b5ea74280f6b14ad837f45d1f19d0f upstream.

dpaa2_xsk_rx() copies the frame into an skb and hands it to the networking
stack, but never returns the UMEM frame to the hardware buffer pool. The
frame is neither redirected nor recycled, and ch->buf_count is left
untouched, so dpaa2_eth_refill_pool() never runs: after
DPAA2_ETH_NUM_BUFS (1280) XDP_PASS packets per channel the pool is empty
and the queue stops receiving.

The non-zero-copy path does the same copy through dpaa2_eth_copybreak()
and calls dpaa2_eth_recycle_buf() after dpaa2_eth_receive_skb(); the
error path of dpaa2_xsk_rx() recycles the buffer as well. Do the same on
the XDP_PASS success path.

Not tested on DPAA2 hardware: the defect was found by reading the code
and reproduced with a userspace harness that extracts the real function
from the tree, compiles it against mocks and simulates the pool
accounting.

Fixes: beb1930f966d ("dpaa2-eth: recycle the RX buffer only after all processing done")
Cc: stable@vger.kernel.org
Signed-off-by: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Link: https://patch.msgid.link/20261126151816.173729-1-pierpaoloiannelli18@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c
@@ -142,6 +142,9 @@ static void dpaa2_xsk_rx(struct dpaa2_et
 	/* Send the skb to the Linux networking stack */
 	dpaa2_eth_receive_skb(priv, ch, fd, vaddr, fq, percpu_stats, skb);
 
+	/* The packet was copied into the skb, return the frame to the pool. */
+	dpaa2_eth_recycle_buf(priv, ch, addr);
+
 	return;
 
 err_alloc_skb:


