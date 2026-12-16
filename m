Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439710;
	b=Ft0+ETQyo0aho5iPpDdd2gYEDQH+5qJFdn2TUDUdj6IWi7XlGtvHiFM0foMtNh7h5/tX
	 KZJ+plxcyBwabmkIjh8it4b8m6NVPzU+XfNUqfug5dN/ML0uKWSwvluReXXb5tbY3aYm3
	 RGwuqaQ/Aq69OF60xuQVvA4QNXrkNWg/1TwI/8pJKKv80gf2DWhZ3ATOwcruw1ZpU7HFy
	 UybQbRESlcEMbN6+di75yEM2VimmkitWnKVL9/RPwn7tNcp5Q6l8JfTbKruFunk9uc2bq
	 6Nw3I3H0CxCwiluXK6RljdG7P1frMa+VOj9pYItDwgTZwngOALX/0bwAS0q3IuyjwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KhobIGGNIRMIvY/1/xA/2FHu047ue036h/jwRk+WNG0=;
	b=oPLrLZtKT+v3G0jJI1569aCQskYkUlk4r/RbXSCd7fIxsv9GGSvtV7ZRbhVfswh8Z39m
	 Lc9uxDuj+ubjFz8HbWJ/5yEpyewdUiyp33f3GW2/ImC7GEi7eGfCsVxjk/h3XXBZokjmJ
	 ZUGTud8ipCOJ7d1sQIOoPstm6IW/ybaRjdelZNw79u1Zi1/lUykKdn9QA70BdHdKeKUvj
	 s9Obuc8/XaT1St0srCYbjGrVlEGDtMM6iKyrF8V7PQeyAKc2WCWbWsElBokC69rCH1TKP
	 lAeiTixPd1C0CUCoCB2Yw/5fJOqlHBetHiID36JwKyANLRXJAd4it/SmijZJs6mkhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cvJdWIMY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3D6606A31D;
	Wed, 16 Dec 2026 16:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cvJdWIMY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0E21F01562;
	Wed, 16 Dec 2026 16:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439710;
	bh=KhobIGGNIRMIvY/1/xA/2FHu047ue036h/jwRk+WNG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cvJdWIMYqPrhJXdShhHmsG5nrZRMht1hYWW2V34+pqdezr4J1D9pnqvztOxCLYTRk
	 wS/rj/qHUjXJtfmtj/AlPCc9caUXUg2Hhp8YiKNxI6I14drdVAWwqpJ4Md59e88UwX
	 DSGjj2GLrrkcd0bzFtlMnucuGXHbCg3jwHjT19mQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 793/986] nvme: guard nvme_strlen() against all-space strings
Date: Wed, 16 Dec 2026 15:50:52 +0100
Message-ID: <20261216145347.927520049@linuxfoundation.org>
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

commit 5819086dff9a5662425f45997fc95ca0e62379be upstream.

nvme_strlen() strips the space padding from Identify Controller string
fields without checking the remaining length. A device returning an
all-space Model Number or Firmware Revision, which the NVMe spec's
space padding rules allow, drives the index below zero and reads memory
before the start of the buffer; with an all-space serial number in
front of the model the walk keeps going into the preceding fields. The
negative length then reaches dev_err() as a %.*s precision, which the
kernel clamps to zero, so the field also prints empty.

Stop the loop at the start of the string, like wwid_show() already
does.

Fixes: 2f0dad1719cbb ("nvme: add bug report info for global duplicate id")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/nvme.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -706,7 +706,7 @@ static inline struct request *nvme_cid_t
  */
 static inline int nvme_strlen(char *s, int len)
 {
-	while (s[len - 1] == ' ')
+	while (len > 0 && s[len - 1] == ' ')
 		len--;
 	return len;
 }


