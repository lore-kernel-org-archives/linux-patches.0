Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389482;
	b=jQPYwPtZnAthYTQj1DrF7QwnvToK2MRykd+8AE5Eza6kDylJR0D3h4mishaGNjbiDB7B
	 MqR6lbB12quuKeYizwUh00hEaKHZBLE2ileTW6b0qE2NWm82aKABwT5CRS7pIcwVDzhIr
	 Y+hwMfdRSpuhvZdEOmRdQ+ZZN1DeSq6blJdhrK3wM3FzV31IqGlb5UAXY92mRxMK6XoUz
	 lELHQCoDbBqJCB4XAQjaVqIrDE5x19bofZUxUQsjjLxHX22t+0dpUeCx3zVydKffjXsTE
	 zjrcNGE1s32yT+fj2ZpaU29Wox5ZlVTssUdMsVUuc3G7FVZRuQZ+hegtRiWm6oLb5rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lk25LMiR9Z3g4vPp1Scn03Jg31772Cly/fiFqW+mK+g=;
	b=l4KpoPnQuqOf9NGi5jodfNQYL4wFgJ/UIypoKMb9EEAxOC4pgdM0Xa+1zWVb0QnWs9Iw
	 9tbhJ5JDkd2Cow0NmHbyGVEKcp1cXQmDx3ZaqZiJ4cl/RbcKWhHwetoU1Pes780gSCIbz
	 g1QXg5FWHFstcljvZzBSy3kOZa27uNT9+950+Mmpaz4OmndaQm8Vb8Xcrlw/toZqdhA4M
	 bc4hWBdmkeXG3VTla8lJu2qnaYrFU4l9Yz8j4dsJftzF/PDehwXrfG7Hw67Ho9kn5vhQi
	 s/eCxiD1QEkLgZNzYD4Noths4B0JmGIWhEdsUesBj7hhA/tudbdrfo9RMKdx8CYUlaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="JN/KU8RB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A603C606A322;
	Fri,  4 Dec 2026 13:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JN/KU8RB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3251F000C2;
	Fri,  4 Dec 2026 13:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389482;
	bh=lk25LMiR9Z3g4vPp1Scn03Jg31772Cly/fiFqW+mK+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JN/KU8RBy/17K/+QlmdpT9Jjs+jZr7oFPNdEZDLvofgenuby/1mrmoak657flIm9U
	 EoL3q05FdPTUvL62J62eqYorZWZ0DZxs79BvQj7H0zYxwuqsa0Ke2GE45VBU/vvbNW
	 COKNtvFD0GzB1NyG7OJoESectVL/Nw6ZK/8jjt6Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 1007/1059] nvme-tcp: require the R2T offset to match the data sent
Date: Fri,  4 Dec 2026 19:08:58 +0900
Message-ID: <20261204100710.069688693@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 347d50d92e25d4b9c50c5f5c1d8b727b9c88d12c upstream.

nvme_tcp_handle_r2t() rejects offsets below data_sent but accepts
larger offsets.  The send iterator still points at data_sent, so the
next H2CData PDU carries bytes from that position while advertising the
larger offset.  A target that accepts the PDU can place the data at the
wrong position; the Linux target rejects it and fails the connection.

Require the R2T offset to equal data_sent, rejecting the invalid request
before transmitting data with a mismatched offset.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/tcp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -733,7 +733,7 @@ static int nvme_tcp_handle_r2t(struct nv
 		return -EPROTO;
 	}
 
-	if (unlikely(r2t_offset < req->data_sent)) {
+	if (unlikely(r2t_offset != req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d unexpected r2t offset %u (expected %zu)\n",
 			rq->tag, r2t_offset, req->data_sent);


