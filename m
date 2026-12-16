Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443977;
	b=rt9k0NSjTrGtgdS2CI8DvS0G/SOLC36CnalHHVr4WAFWOc2WtKpvpWglCL+0gNkuhgh2
	 BKe6tfhZM+M5FmEvyMqDuV6PXKHMZaPpK5vCBF/j5fdmunShdCoVYXerYo//AIQphfG7V
	 RFHLmS2VyaYwH2vFMtlOtL4inRWKj1qBMdKiwnxuDSmjyBcLO2aqH5M7m6JbZnWvsXuXN
	 XfS+M+OnNcoBsivtu0vp9OcwdwBhwdSwakt9cA9zW+T3qhYLRM49EH43OoZS5FsrrDhk9
	 py3/Hb1HLwRBT8YyUP0tpN4NzJSe/VTy0h1G+CA8qwBEFsCSat7SydTE5uZNC8wGDmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nm8irwg7BE9BnfzgGbqvxmkunVP3u+DWs9fNmkJtVXU=;
	b=BjRxc6r4CvEv7+4WsTUjRab7m1dz7B6Zw0FJNFViI6zeHt8bQHRkwq59CNYA5uebwQnq
	 EdSAjAQcxxb3USDHtLWWZi1ni8xfDj/Jc0JkDsoHFLRbrxZAA3Qi2m6a2vZoRl2DQLZXD
	 4qaI3NkpTD3PmWpSH1g6+RA4gdB5NCKkvmM9TZjL0ZbtsQrGgf2qREJWxycBPPe4o1vST
	 zBBuSkC5UZ3wl9FK4nq1h7v+z26qIHfEUaKk00leX1crE3O7bNAKU/9zqLOKYTn5xHs7Z
	 RUIk17j4KVyr3c42CB5YajXobnVji44nPnCHJDolwxVNhBvwEXzC8wJedO5UwGd5e/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KA06OFoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEBD606A339;
	Wed, 16 Dec 2026 17:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KA06OFoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44411F00936;
	Wed, 16 Dec 2026 17:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443977;
	bh=nm8irwg7BE9BnfzgGbqvxmkunVP3u+DWs9fNmkJtVXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KA06OFoLkV7zyBZY5bueXqNrr8ZWY9cK44zqZ1Rb+3N2h9VasLcR3x3KuufuWID68
	 TIt/EfcVMvMFMZxBT2bu6VGJhqkmm86mvHF16ZLkjQwNne0EfF/6Rgk0dMwdGiRxpT
	 w6h0d3KUd9p4aLZJkcQVNOX8IZIALdTD54NRcjlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 579/631] nvme-tcp: avoid overflow in the R2T length check
Date: Wed, 16 Dec 2026 15:52:35 +0100
Message-ID: <20261216145309.605768682@linuxfoundation.org>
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
@@ -745,7 +745,7 @@ static int nvme_tcp_handle_r2t(struct nv
 		return -EPROTO;
 	}
 
-	if (unlikely(req->data_sent + r2t_length > req->data_len)) {
+	if (unlikely(r2t_length > req->data_len - req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d r2t len %u exceeded data len %u (%zu sent)\n",
 			rq->tag, r2t_length, req->data_len, req->data_sent);


