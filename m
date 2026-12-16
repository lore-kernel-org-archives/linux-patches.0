Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439722;
	b=T63wPV97Cfw/5OY8oA4UbBEoYHHEIosK4Vq6fYBPPOMrZjQVtmBPqf2Ah4HO+bcwAGFi
	 rTE8pdipKjLNs7WO4SwsMxil6230f4hfvz37MtC8XIqNFK+pb/rW8v/wXGc9hNgZLjHvK
	 Rtr6nTrKXUSzm3OiRZw7SQkJP4JyMSFGiQFtTr3pEVsXDcJGIfVXYxJlPfpIqCkWBduty
	 33TkqZRm7znuPER5sgE1OGhH424geZSFonSxBfsLTNe3xDcoY4BRqUYora/iotMSvpJrN
	 7nc8nM1eTNyu/SLNKxeJY27PDyq9/5azZ1OA6Pv6OK6KAh05O/HGQN8v7hjEd9bYEPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oSt/vABvVLCdxVq7NogDZCt3ITtiMf3+SnXBjDuy3EU=;
	b=TElfsSQO6rYGiAJulEo3z2YYT7rue8MBrH9C37tfUD1HXebHoQ7pqLTOrjEoVI01qqv4
	 VJd134JsLBpj9S68+PN9/AUnPHsV5vxotcSBk6J0dXi7g02I4SOj2nz/c8+JWvjI6wdMF
	 XNyMr0QqaqMNnB72BDj6bab/WxhIgYHDqQ+Vt0nexGgOCvCyLyLZ7XyWdF6iTAAHI1P0h
	 nxKzXjCPb3WIFOOaW+/NLIaH/rq4ADpHAnMOwpIMNDslf9AGvS0qVA/nfSdQ5O3t2wtCZ
	 plsjhnZBqJFBPmNDQDafcJEFlzEjyVWuTuINRcnIbni8WCAi0tvePy63esoRPnQZsWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WBQR50lE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02430606A31D;
	Wed, 16 Dec 2026 16:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WBQR50lE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5465F1F00936;
	Wed, 16 Dec 2026 16:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439721;
	bh=oSt/vABvVLCdxVq7NogDZCt3ITtiMf3+SnXBjDuy3EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WBQR50lEKVoksJQjOh2Lfn2KDRJrbBw11n9gWQCqUcJR3cqWN/zUDGBkfNdoaS9Tq
	 13JVStPTb8+vZ3KJT3NZZ24Lm14Gk90UEmhHDyA8+EOdDBz4Vjy72CSAcRL+zI4xB/
	 xzmCttegnSZks69kovLKB+XDsLSU59dfh5OpI9N0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 796/986] nvme: trace the Set Features Save bit from the right position
Date: Wed, 16 Dec 2026 15:50:55 +0100
Message-ID: <20261216145347.996998187@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 14524b11b49ff2e9154491a415f78b9f313a94de upstream.

The Save (SV) bit of Set Features is CDW10 bit 31. The trace parser
masks byte 3 of CDW10 with 0x8, which selects the reserved bit 27
instead, so the trace shows sv=0 for commands that save the feature
and a nonzero sv when a reserved bit is set.

Mask with 0x80 instead.

Fixes: a7b5e8d864b3 ("nvme: add set feature tracing support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/trace.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/trace.c
+++ b/drivers/nvme/host/trace.c
@@ -77,7 +77,7 @@ static const char *nvme_trace_admin_set_
 {
 	const char *ret = trace_seq_buffer_ptr(p);
 	u8 fid = cdw10[0];
-	u8 sv = cdw10[3] & 0x8;
+	u8 sv = cdw10[3] & 0x80;
 	u32 cdw11 = get_unaligned_le32(cdw10 + 4);
 
 	trace_seq_printf(p, "fid=0x%x, sv=0x%x, cdw11=0x%x", fid, sv, cdw11);


