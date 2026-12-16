Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440763;
	b=keWwKOd1M0M5WeoTgpxKklXdkmMVYfKZnBhvYin5Wopb8Yb2XjpFX0l3Aa9wfYtq503i
	 auU4wVYRIOOyMOmtThV0iLt0gLzPO5GuU0W+QKy9bq4N8Drzr5LgLzs4eNk/eZb2UgNeW
	 Ryl32JIb4fv1Ai4FRfDa88wXnxAaYG5GgRoTJ9DR3zDjn3muh1UNbEnxUVXbXYGCJqwuS
	 6bPc5aylyu6yOCs9zqYTaFrLOyi1ZNefpYYQPcutaxUpPt+dI0+a76KpLC7M4X7WLsM9c
	 BOYhXV4Dq314+MaL7XFBOixbAnJFI2eWpSeM6oVUAw9rucIhE35l/BDHHGfeV5A+PBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4nvtOn0QChtvmKMaiz6WRTMvKLe95RVdebc2MMe2HQk=;
	b=hgeL9Dzq73tYkg77elSpNb6N3T3kDJjxq6ifjqVxirO+YdbQlwGUpjKmqGKWYeeuXhLG
	 W3bwkbQM6X/hBQ3YSchlQ61UmUdl1KqGgcTP/QkNqFuOo6q8PNSiJXd4/Q/ikv63D67zz
	 F0YLcrRMzAEv8yUpLdcAQwQW87GNk644A76K8dgeEG/p8Cpqk/Nas/TWZnnQhFLm6PTl4
	 m4jOuJLcJggxVJNB5JzPerrR22blQUVxuoS1QaUUVdWEkpsXekyEESITpK3I6re2f1c4j
	 DYiOHWndeXgHp35kdra6AJt/UuG97KT/7P/1LOGRucGsQ3RoBs2JXAMiHvM1CaO8t0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Pk/f00v6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC91D606A6A3;
	Wed, 16 Dec 2026 17:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pk/f00v6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664651F0156F;
	Wed, 16 Dec 2026 17:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440763;
	bh=4nvtOn0QChtvmKMaiz6WRTMvKLe95RVdebc2MMe2HQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pk/f00v68Ndu7n2JhcXZQXepK6vBQUSo3vrrf2X++aC+vzVQlMa6haXpU0TnoTVVo
	 NuWGt49lHstkQEGXVyLKJzrqJFakG8BmCGJksySnZn/wPgcgIVzC9iQkn65HuNhrEM
	 BgBo4LNkIF7yFemTpSSr4JztY+NugYKFx3TpafPE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 146/747] s390/sclp_ocf: Fix calculation GDS values length
Date: Wed, 16 Dec 2026 15:43:36 +0100
Message-ID: <20261216145309.597056911@linuxfoundation.org>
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



