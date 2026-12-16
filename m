Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436953;
	b=mRODJkZge4tA6V4ta1ese2nSTh/cb+9TXuBzZ5taGbEhPkfCICk8I/tBH5DMrQl5wT4A
	 uLn/QnE0vOfdDJUaYUPR/lFjSeev/m7YGjV6Uo/dU3jhKNxorCFYp2p9apYSbnhZQVpU5
	 otuZp2rk2K1/1d4jggx3LfkxgPGhEei4R+cinivC3ffagdosAtYtcZO5z6YAlbtnJW4pO
	 FQnex5vEraDSvYho1BYJzyrd5V1gb+pVUNoOTpZa09HnGdP8ahBQz21niM2xYm799P8lC
	 N6SA+larVsG1iLaDSAbFIOf4Ox1S9PO2Y83xZvq0gBmmIcQ6ncJ9kUZGCdPwX9vBoqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fHzYlNVcOinfU9X6cGh0d7MC7thoQ80ad65FPLSVPcY=;
	b=KgM9gmw9sTxd9+/T3V633io2TJSNBYvVf+eDPzGQvOyjv8kwjMxEyHb2yp3+EQQDXCYW
	 o/4wQVQQ2srzosE4664RlTJ045CusY5SppY3wRa7PPVldtk7k05V6shmuKCpSYRCrs4ps
	 NWVdIb7YSxpi1WH007nA96ZJCOcYOOmJy9/2zF7YSCvVm1E/Ec0weN2VfUYUo7sZrpZ3m
	 bRgck16UtKRc39jCtTbpczD2To0pNxj8TU5XdQwcRUtCy17RnJT3IkhDVDy2GqaNWMfho
	 fsOxofBoqzm6ZSOeAEtGadAqz/JD4evGmsFgJyAHsj6dg06NEa9soc75/VPUtGxx7Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IX7IgNaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70986606A31D;
	Wed, 16 Dec 2026 16:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IX7IgNaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81B81F01562;
	Wed, 16 Dec 2026 16:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436953;
	bh=fHzYlNVcOinfU9X6cGh0d7MC7thoQ80ad65FPLSVPcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IX7IgNaTf15GWCBZXz6CTNmjHVmF9jsmTXJLQ2GUP0Oiv9AMy1+wPtPddT1JB9DOj
	 AXEXWoq08t0WavxmzkMTp1GiFiTeSCv6XV+BdhSbxMxzBXyOyLUmSN3JnGFEuls/lg
	 OxnU8qMAWNhyrAV32g6GQFISFaoUhfaykeiW9w78=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 118/986] s390/sclp_ocf: Fix calculation GDS values length
Date: Wed, 16 Dec 2026 15:39:37 +0100
Message-ID: <20261216145332.438490466@linuxfoundation.org>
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
index ae2479b804d86..e28f4bd95b4ce 100644
--- a/drivers/s390/char/sclp_ocf.c
+++ b/drivers/s390/char/sclp_ocf.c
@@ -67,13 +67,13 @@ static void sclp_ocf_handler(struct evbuf_header *evbuf)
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



