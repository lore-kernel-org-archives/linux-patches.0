Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445574;
	b=jRQB7cVdMxG4UeddqWM2Q5foTh3/wDeS7UN2A1N/KyLVEYNpOxDjtn0frGEzxWQ8X70w
	 TLfLTCaoJBQJbT/OuM1CVdzrXZKjf9AQOPLpB4/wlsLHI/ibTmhnkLhwk5a8K+mUANXkV
	 WDWm/Wza4uZBD7fhJWK6zM7jcrb73vFRBMnWG/pzlV5tEivJ/azJSU3XKJsGFYcAETpx6
	 z5zzeVw4jQu8OuyMBuwWkI8A7JLDC2Xl61gxj30hTAlZkcotUtbT1fV1PLFOnMwVgH07i
	 dNnar1hXEb9v1ExRU0DhmTweoioWfblLk1tvfYNtvrD7EiGNYHpXmQWwKUqsCJE0cNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dKCsI0wVrXtRRioFUD/4iR0FBa6Kh0e4EzmCgq7xcnU=;
	b=iDVmawqfz3ZCKhw1NLcyh6hOm9hnNCB/J2dGebLgdQJxLT66kE3YTO4AHfqUPIOCkk/K
	 FA9ldz90LUed8iveNgsMIkSIk09KTTkdZgaKimREPswEi9eVpZ+M7yGUYA/jY2iiob9pe
	 HLfChZFuczUIjlLFcK2NfLJRoWmFbtMAbrN5epVo7oeR7CL5e0N6DnQGyISLwIx3dMKKp
	 EmaFpwQP3JzCSUVlRsO50fNYADymbojJY2a5D3VOX9mSyCYOeXF724jMZefFcp11BSQXx
	 D+eDozwELI64jYIS1hnSS+HaH4uc+sNVZF4WS3tF8dX8UAg5Wdvr4CYtvyQW54Pwq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aAFI72G4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3476C606A31D;
	Wed, 16 Dec 2026 18:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aAFI72G4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AB7D1F00936;
	Wed, 16 Dec 2026 18:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445574;
	bh=dKCsI0wVrXtRRioFUD/4iR0FBa6Kh0e4EzmCgq7xcnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aAFI72G4quKJLwEVX4DFYIyvNW6EhhCTQHb60c9TbyHEkqJxN33Ed3KaQL/qN+axi
	 5Ox6hdu5y3KMUuTCHnk7m7NF35EKo+jEItF2g8TXwkA8leKiYwscTBlHbMdVI4lq8W
	 fbkXMJ9BZd+YA2NXc0VB397dLXo/vyyQoxr+PdJs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 510/540] nvme: trace the Set Features Save bit from the right position
Date: Wed, 16 Dec 2026 15:52:47 +0100
Message-ID: <20261216145300.298436184@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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


