Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442168;
	b=DFKzANUHMOTGCT2Oue3IZGxfkz8905uJfRU71TFpgj0Nr5wr9ASEKuXyIQX/uUyvBLIx
	 0SL13K9FX5vPmtILYfvM3r8zJaz8qkZKSdwQDX189ezW8dBczaY3EqnoRKrPDD+3BVVWJ
	 VbR5vjoVfcU5rGqRaFqXeyK3eNdtS/Z2GHsBwzuH6JZkJIX88y01K9lpfsuK8D2xUaDxg
	 XCgwBoW30AaaOD8dVlO4JnsS/RGWugbVmAGzQVjavNoa05qQFzImBGuZ7g4aY/8k+xFac
	 EwYp9Trw/j91iBizYhOEV7J+2yNU/sYwGgkN9NsROiB+BnrYrWj++UNtfJz3ARwhUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WZUCWpLkhk3zaj2gcqOgllm5GHQYhT+UommY+QqHi4M=;
	b=t1Y16aExzFsroXeJPnQIg+h7lvzMCWEDnHtsSXkxlT+jbCa50zAMmGewnK7N8uK+cWRQ
	 F0u1JvtUYPZyTA1DUQqLs9oyX7mjlT2mX6K/RE/2CdLmStkws0OV4acgtQN3r9VDpKa/m
	 mmJYwAEF11PCrpFzFfEWe2iAwBEfocE3cidwSbSD65v84ZQbrntW8vi8yyolib6LUH2no
	 z3sXFnvvFFx2fKwr/0juKgTOIxA/rDA2kXp5W9r+IEfh8b0CkjNJ7YIbYemoubaNJFlbw
	 cMzrIgxk+UlEQGAMpkt1zlAkLilmXNTxxYJIxAajdcLnkg++M/ep3wNB6tXpRdxP92w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tUGOCSv3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDE9606A31D;
	Wed, 16 Dec 2026 17:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tUGOCSv3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8761F00936;
	Wed, 16 Dec 2026 17:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442168;
	bh=WZUCWpLkhk3zaj2gcqOgllm5GHQYhT+UommY+QqHi4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tUGOCSv3gudfzdbzngc5jxZuLAcnwoJPbcA6ECfW7AXYwzu9QRpZe8efyo7r+ixhc
	 2P3eu5xoAPCKKRszX1FX3vOtrT5YHNGuacBBALIumdkCqpEF36TT3qeXqKbC4tU4Ov
	 SkF1In76+mnZyqZJy0m88mBL3DAL9zV6ona7E9YI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 686/747] nvme: trace the Set Features Save bit from the right position
Date: Wed, 16 Dec 2026 15:52:36 +0100
Message-ID: <20261216145323.823168086@linuxfoundation.org>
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


