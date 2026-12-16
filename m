Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433164;
	b=n8Dp/+Y69BzzKh9foXCEJyAQuHT3muk72NN7RsL/7wp8QMexvGhw99Xf1aEKd2750U+z
	 N/8BtTGNS0a/a2/FLtgi9ThZ1FM+1EfXWYLOap49gP7AdQ1ex+vxAVyeo9WBBOs6gCXPF
	 LuImSvDJkrJK8HNCLmtS2ZSuHhxJn9qy/KQmkcQOZAU2dZ5bDsSgl2G5E09rIx/MYJam+
	 BcFbX6c40nGfMXrwcjoD19T5GhhirTNDPCVJcvvhPMSTeKq2Vfc7nFrA+NZANWvCB7VnS
	 ZlKaHldBG98xbG6fBXQYfQTGF+mNsRGqxh2xwhO2hfVa3H5RyQkbAoV3L0IxL9g3elA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNYjPZcWqvPfs6u4dYXgM4C4ROwukMApclT5vDKAcU8=;
	b=cMIX6256pU1FVLWQ/v0me6+2/vJqsQ+HZh2KSSBfjwgtAV/WVl8AbKL0qt2oD2U04vLW
	 whWwL/a5mY8T0nQB5Ixnyx+HrzNlEUonGSO429T6G0yU0mqp7278NcDXPtf7EusIqTJC3
	 D3hli1hFFGcEbb9yrTju/Yjzd+ZuyAoAena292f0to+qwn+2pDcXZ71CrG331wf+ZjuYy
	 wG0PdXIr5Dqcd+V2hJNNcXA2E5jINsq+embdau6PCUS05A3Z7tsWUXDV57+oAOKeFzPDf
	 0BKUcJyQHoz6oVn/QjFUzUkz9ND5Wr0bHcGRRC0rWuxM2Kbe0vbMI3Y0rIdJDdGNx3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v3KwP9db;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33120606A320;
	Wed, 16 Dec 2026 14:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v3KwP9db
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEC71F01566;
	Wed, 16 Dec 2026 14:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433164;
	bh=YNYjPZcWqvPfs6u4dYXgM4C4ROwukMApclT5vDKAcU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v3KwP9dbB9wwic8nabpCuUB13OwUrnrM/SFX64zxOuobe8i0kPOvp4fBewRUZ6TFH
	 HsUxduKnBstf0dJO0M8pgjBJmk6HddJD1pJ5JepW+j4Oteq/xA6yE3OYQoAQ8qHu2h
	 0CACpOk2DltvpKo4uLGsQYRGDm/WkPgpnrGvMh28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0106/1124] s390/sclp_ocf: Fix calculation GDS values length
Date: Wed, 16 Dec 2026 15:37:27 +0100
Message-ID: <20261216145345.277581177@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 35f3a4a08b123..a71ba7a0188f7 100644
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



