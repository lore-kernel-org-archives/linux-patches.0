Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443986;
	b=fVIUgtTWr5CUYpexvNZBVsPx2pJuPIxBndvI4suWJ+uwhTyGd8cyQ7kdViW0Qke6qms7
	 rtG/v6mGztVIh+TxA73TRShSD7mwLcHDSNI//HUYOZBW6c0UHv00y2/npxvGdvKkmRyB+
	 96lBfAlKnVy78od/7xSFKnNK0MFVKYWmFOqyEa4kF+xzHNQq6U2yT3PW5R5jPIvMFiEHR
	 63Mv1I86LP7zNbolEX+iW60xbY4sbhVMfKhT1H6sxOEds9tp8dlNgvnnCV631ECD0b5E8
	 rYNj25FC4Z1nEeqSP8UZJ5cRysNPO/kNjQL8CHhQxOWEJwfTL6J6Q48BHHGVqXvDyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hOuKUuLUbmvGpF5rOgdyGpM2euhi6dl2T6eRnilupFc=;
	b=T1pDQcRH69bWMYI+8oAFHWHHGbozjlhEZmzHfa/frscoQSY/Q6y5EG1FyzecLGgg7pNt
	 yjNxJnW8JM850XbiMM4xjrBBE72t/+Nny46CsHVkVBkfJHrEP6RMeXDZ32D0rlkrHPnpc
	 fm8PkVfMPhYCcnl748lvGx5xg92PBUP5HQTvKNuuynJQLcgU2VhqDeNWexZVn/o0clHgc
	 sPwmNPebK1vO5q5gLgNZrnBIw7X7H3G9ae2Lc3z5VfcoaduFn6TnAP2uf52fsU8oTzTBf
	 u5Bk4ns+bw2FIUcQWfR3/4hWraejJBeT1I27NzZlRUQe1a5eGwYxi++N9iJTsfymdyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U1YtkZNG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082C0606A33B;
	Wed, 16 Dec 2026 17:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U1YtkZNG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE351F00936;
	Wed, 16 Dec 2026 17:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443985;
	bh=hOuKUuLUbmvGpF5rOgdyGpM2euhi6dl2T6eRnilupFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U1YtkZNGwdff450aUJLduztKrTDw5/G4K5ZDRGUx+Zh2L55z3BsRylJBHwNu+1Ssz
	 +j+hPuMnkF/we2w1CN7HMvkChBKqjHIzcMAgBp443P9tlQH15gnq1bUYS8ARAFTTDM
	 2Iwzpm0UQaXHQRVaTNAA/Qx7wFABg57J0AazCkDo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 582/631] nvme: trace the Set Features Save bit from the right position
Date: Wed, 16 Dec 2026 15:52:38 +0100
Message-ID: <20261216145309.689144939@linuxfoundation.org>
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


