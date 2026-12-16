Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442157;
	b=4snpK08sh+ZAbxJeTGQcJw5teYDYVWy+IXTsQcA+M/a6oTbg5PnuEpBDWYntsiZUPFvE
	 F2eYTi9NUL6aXrSuZDw1PQnjjoelhYT6YFfFhftlKoR5DXD7zy+OrXzc4J2NxkqbD8Q2z
	 NPcABnjL/BJH58Lv2U1xW/KbbGQ/pZTL4+aRtI32U3LaOu0yFFSyvoOYOlON4bJZWYC3R
	 zF49Mq2eZLyJp2sXtgcUH8Sw5QJO2qKJ9dTGPZ+AKK5/vKwNfy1v6VXvrXfkxYOpQFfd1
	 F00ftyzEP/3Ap78sU0guTsMvpl7YVhqzxoKvK91fw1fhfljCOXJfqNUmD/AgqWXxpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VvKmaXTWl/e9Jg9Xxgf6OuZ+lVtEqdyD0O0RElrSCQ=;
	b=dW76FnHAGaPbmbkqPcnexFS8bVQgkPboRKQNoGnFHVl5Zt0Vy+LeBKIBS3zrDpP5W2kp
	 6FAOrNGPshL89y//yziFi37Sq+juhNqox8hbtV0kMHNi339HSleN/Yu2i8YDFJBwiPpEg
	 iFfGtAkpfmcmukvXxfWcSS8GMIM8U15XbklTG3O7eRRuygE+7oP0w+/Xjok8vVxOcXMs9
	 E9KHcda3srtarmNwPds5tR5+qB+sKmV1anB/bg/oM5bBKDgt+9eiP3wcd81dJKKcu3V/C
	 dJ/PCGOX+e3cxQaC4+YQQQ5lHDOMbVX5HkRaUiud49YVJmo60ISXX+jUX1FsG18cYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t3mhDF2v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C584606A31D;
	Wed, 16 Dec 2026 17:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t3mhDF2v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C869F1F00936;
	Wed, 16 Dec 2026 17:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442157;
	bh=3VvKmaXTWl/e9Jg9Xxgf6OuZ+lVtEqdyD0O0RElrSCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t3mhDF2vpftndcFHWAn2uq3tuh0hXccPaRxLKZ9cRMx6nftfEoEqYPhRGYviiQUDo
	 Ndl32uI92FLmO3etki+o7feMkmlQeOHXEHYw3nl+b4Hw79o8QsFuGjh5nSgXw9TUST
	 olaGq1KJksTC+n7T369Rx0Ea+9DVHQWfLItxIU74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 682/747] nvme-tcp: avoid overflow in the R2T length check
Date: Wed, 16 Dec 2026 15:52:32 +0100
Message-ID: <20261216145323.727732316@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit 08be423d20e892e2606172cf69015d34ac170786 upstream.

nvme_tcp_handle_r2t() checks the R2T length with

	if (unlikely(req->data_sent + r2t_length > req->data_len))

data_sent is a size_t, which is 32 bits wide on 32-bit architectures,
and r2t_length comes from the controller. A large r2t_length can make
the sum wrap around and pass the check. Compare against the remaining
length instead; data_sent never exceeds data_len, so the subtraction
cannot underflow.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/tcp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -839,7 +839,7 @@ static int nvme_tcp_handle_r2t(struct nv
 		return -EPROTO;
 	}
 
-	if (unlikely(req->data_sent + r2t_length > req->data_len)) {
+	if (unlikely(r2t_length > req->data_len - req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d r2t len %u exceeded data len %u (%zu sent)\n",
 			rq->tag, r2t_length, req->data_len, req->data_sent);


