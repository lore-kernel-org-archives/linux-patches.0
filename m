Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913522;
	b=myk8MB6gHZ/jcLyCKdPf7aqhGjTv7iMCrCEQSq5T0l9aLuDEAYHgEdNXFXlVBKe7RzgW
	 oNIMfxihID/kdbUgGTIFzCJaT0B0MZ0YngmOIkJvxmcKRVfEvm8Qqnh4pUsI6ANLAwnw5
	 lW61aDJB0R6kNjyQ3Mo1MK3qUfdunOczvKKfxtwyAoqGQRg6Uw4atEzB6R1X3A9iBFJMx
	 2UnpvpNc4oipZOlVxR/KQpGu4oyeg5GqqWO9rxvcHAaz8DaWqQr3EwRpH886QupPRfJxp
	 hYrjz8deG6sBz4uu20n6BBE2PTn84nOb4BcUji+QIloh4qEpWuuk8UPoPnuvI7UWn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nsb3lKm+RIaH+Dep7/uPDM03fZxmY3R2K31Oi29f0UE=;
	b=LlWyBHES1K14WlnbQz4mlOldwbthR96TRICFDBR0QWzUHtRVTBKxHTt08kCqeM1qnP7Z
	 /6fAiFW4s+Swaj55S/0Y6IFNr0phoc7DQ1qWnBMDN+pBFb1R6RUMAFwQgoKAhwn+IIm07
	 keY9/ZbBckQITjn31V/wKmvqvAN5HcqHGxeKudgpiq+je66WW7wdJavww6OtpTvcQg8sY
	 LSOimaH6Ez2huIAAI5oypQYDEennBckIqeLuQ6Gmo9jJSGjv6EMEHOWiODcklhF94Nkci
	 FWF3Utn4ZrOcldlkLUnSZL7lXDBSA1FIuS/2pCWkEeVPWITx729ao9dhfRhmNFPmM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XoVl6jVO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC12606A680;
	Thu, 10 Dec 2026 14:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XoVl6jVO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F97F1F00A07;
	Thu, 10 Dec 2026 14:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913521;
	bh=Nsb3lKm+RIaH+Dep7/uPDM03fZxmY3R2K31Oi29f0UE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XoVl6jVOYxyxx2oVFH+3WDAEyWzU1XvCDL/VAZ9VJd7kc4Wi5xU7xFKmkOqtPrgpH
	 +Ls5daqhbkuaEJ3t7YwlTKXVOPNJnlVMt8DJl2AQi6l4m/nKCjWAm+PkKWJ7mcsDB/
	 gY2g+9/SIXDojzFW32FVgaXa13OmF2eMahG06U5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.18 528/588] xfrm: ipcomp: account full fragment pages in truesize
Date: Thu, 10 Dec 2026 14:40:00 +0100
Message-ID: <20261210134045.330453246@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Zhiling Zou <zhilinz@nebusec.ai>

commit 66a8ea84d849423c832910f3be3cabe1f2dd0d56 upstream.

ipcomp_post_acomp() allocates order-0 pages for decompressed skb
fragments, but on input charges truesize by the decompressed byte count.
When the output ends partway through a page, the unused tail of its final
page is not accounted to the receiving socket. Repeated IPComp packets
can therefore retain more memory than the socket receive-memory limits
charge.

Round the decompressed length up to page size when charging input skb
truesize, matching the pages attached to the skb. Leave output accounting
unchanged.

Fixes: 7d7e5a60c62e ("ipsec: ipcomp - Decompress into frags if necessary")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Link: https://bugtracker.nebusec.ai/f/13830
Assisted-by: LLM
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/xfrm_ipcomp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -67,7 +67,7 @@ static int ipcomp_post_acomp(struct sk_b
 
 	/* Only update truesize on input. */
 	if (!hlen)
-		skb->truesize += dlen;
+		skb->truesize += PAGE_ALIGN(dlen);
 	skb->data_len = dlen;
 	skb->len += dlen;
 


