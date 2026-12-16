Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442657;
	b=dDRlpJQlJKBwTcFhjSmMVY4Uk75EPbKABPXrND09KCWlVtbfV7pWsZQLLCprS/bZadHI
	 lN1SmNOFXVU/+JFmi2wkEUB8xPzAByqncC4Lzka1wdTY9MaOsC5rK1DMmzIf7xpr1p9P/
	 r6WiE2VG4j+87oPFe0mhKxquCknGNrsnxjWC2DAPTClYareACwGn03Cg0P71v/6Ds93Ni
	 gdemGlLSawx4nrzKGCsGzazc9tBVNLCfuXoXkzf45MTVtlhbb3/MJrW212V02zU1pDWL7
	 YY6A61ZTD/FYVksQ+72yd6TTPCJ+7Y32gsw+dhkVK7jYKsZIzmXSElf4R1rYxh8GAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+OBKnIDi7GGafLbFP43u+IEq67xyjo3IPPLbTCg4oOo=;
	b=1v2Z6lSeuvoaVft83ulthJBZdhgnEs1EShJtBOsD6pBQw2ExnSllFmnagzvW/70ubh/Q
	 uVHRWUH9q/p1lC12qnn5kVyOIWV1XcZUdlYqHN+dCuAkxCvkzmgZ0GhV5b77lbzdUgC01
	 HHgqVV0I5HqDj0L4dztDIAzCAj7uEmuwOauw/8As7XuDCJMW3TQAQPW1PRFfh0VZm71+J
	 chuLwdMLzE9NjH4MrVtav5aOwytuUeXHo8+RMVTeTk8c6xSaC1Gal2jsZH0/kjE+Ef5ML
	 9Jjtgrah7LQV4FoheDNZSBhdCz2c3tqLvVtGDUTMHAN/aNcw/hOuK33IXYRKnoDG2KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2g6OQ0QY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC14606A321;
	Wed, 16 Dec 2026 17:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2g6OQ0QY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C0B1F01566;
	Wed, 16 Dec 2026 17:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442657;
	bh=+OBKnIDi7GGafLbFP43u+IEq67xyjo3IPPLbTCg4oOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2g6OQ0QYT4DDhZm4Io19tL4NNtvmwuc8a6Geix4NZhJDOzQmajhkde9d1s+cn0FJi
	 se1SNZ6Rcv9e+18AlFfuouJk79dG3CtxKWnZ42p86xDu420RfVHtAzC+ngI+5Lv+BL
	 SrCJxh9hHbWfjxic1gKwrW57gDx7UY9dnrKYopq4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 113/631] s390/sclp_ocf: Fix calculation GDS values length
Date: Wed, 16 Dec 2026 15:44:49 +0100
Message-ID: <20261216145257.078523398@linuxfoundation.org>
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

From: Alexander Egorenkov <egorenar@linux.ibm.com>

[ Upstream commit 7c102427a00a2521b5a43bd4c9024de6d90b53c5 ]

Fix length calculation for HMC-network and CPC names in OCF event data
by excluding the GDS subvector header size. This prevents a potential
invalid read access beyond the available GDS name data.

Signed-off-by: Alexander Egorenkov <egorenar@linux.ibm.com>
Reviewed-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Fixes: 7eb9d5bec552 ("[S390] get CPC image name")
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/char/sclp_ocf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/s390/char/sclp_ocf.c b/drivers/s390/char/sclp_ocf.c
index d35f10ea5b521..fe4a071013617 100644
--- a/drivers/s390/char/sclp_ocf.c
+++ b/drivers/s390/char/sclp_ocf.c
@@ -66,13 +66,13 @@ static void sclp_ocf_handler(struct evbuf_header *evbuf)
 	/* Copy network name and cpc name. */
 	spin_lock(&sclp_ocf_lock);
 	if (netid) {
-		size = min(OCF_LENGTH_HMC_NETWORK, (size_t) netid->length);
+		size = min(OCF_LENGTH_HMC_NETWORK, (size_t)netid->length - sizeof(*netid));
 		memcpy(hmc_network, netid + 1, size);
 		EBCASC(hmc_network, size);
 		hmc_network[size] = 0;
 	}
 	if (cpc) {
-		size = min(OCF_LENGTH_CPC_NAME, (size_t) cpc->length);
+		size = min(OCF_LENGTH_CPC_NAME, (size_t)cpc->length - sizeof(*cpc));
 		memset(cpc_name, 0, OCF_LENGTH_CPC_NAME);
 		memcpy(cpc_name, cpc + 1, size);
 	}
-- 
2.53.0



