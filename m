Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438255;
	b=hDnkWsPQwAdsKNMpLTjYoQSivnvznHMcfe4kEmFGkGBIk0PdGG8wrjEmZHVsNNB2Aa5R
	 +w9SGpRJC5j0nOoXuBTpW3WAA28eh5Ltg8HyT6RGtcOKOdTLRxuPdVDPKFt24P3tl2eUF
	 lLDPiIiG6FzXtXWyTzsjJAX/+ippqPTn3M4lVo8qtCqvgLsHGYLOVkIvYTPUl1506XnE/
	 AsDiwzQAUY6KdNg1wLNo6A1rrGc6woMVvDfvwEs7NVdc+Mx6QhNF59E4DwuNj9iuYTXik
	 6e8mUTYn+3Y5GLsSRVQLG5z2KvPIgk6tprT5MOXVP9mrfrZhFr6CmiJO+ID4EM65nlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IEwlRF3vzoiihUgMVCfvGGW3BT41CbLtq+0EqVzDk80=;
	b=F5w6WzcO3b58QtQgLxaTiAFhakliZwaCbPtQAwDJPYATYkltHLNY9Gnd19aoFA4oLmXe
	 bPQHgSXA/FGE9IkGprd9ec+tOCHb5f1hJH7GMjK1pkAvFTPWRFe04SsQAbNgPunnL+Snp
	 oE0Pea0i+oeke38djRE9rh6MFAjZaL1/C0PM2DiBfjQZOVEL5jhvYe5a311g9IVuzE/LN
	 H7Qbu4obBqiiiNUBY/zl7t04ZQg0HIzP7C10iDq5iNCN+zHb5n1p2+H0oIb8EJjoNqLsK
	 qhwytekHFUgCMUqBuDlRtkJggczWZ5AfWbyDMMvsjGbR3EZ+T2bPf8tR2j6bw9MOzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BO9alysZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D234606A31D;
	Wed, 16 Dec 2026 16:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BO9alysZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0C91F01569;
	Wed, 16 Dec 2026 16:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438255;
	bh=IEwlRF3vzoiihUgMVCfvGGW3BT41CbLtq+0EqVzDk80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BO9alysZos9v18FKoR1z2iH2eUbU3I8lpi2izIAxsc8db/oUEVlcbLuBsxWj3KM8m
	 tato9AI3LhvTjnOxk+6HQBMXRFfbcGI//hjQRedGJVlS/RcIDbVj8PwIm6jG9jc88X
	 Eln3rrM5ek+HArKZ7KPCL+nIEKJs1LiVEqkSEhO0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 278/986] cxl/region: Reject a repeat write of an endpoint decoder to targetN
Date: Wed, 16 Dec 2026 15:42:17 +0100
Message-ID: <20261216145336.016872097@linuxfoundation.org>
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

From: Alison Schofield <alison.schofield@intel.com>

[ Upstream commit b8183f9259b55fd79ecd0f2039bb4e9393eac936 ]

Writing an endpoint decoder to a region targetN attribute that already
holds it returns -EBUSY, but leaves the partially populated region in an
inconsistent state. The targetN attribute still names the decoder, so the
failed write gives no indication that the region was damaged.

Filling the remaining target positions can then trigger a NULL pointer
dereference in cxl_region_setup_targets(). This can be reproduced through
sysfs:

    echo $decoder > /sys/bus/cxl/devices/region0/target0
    echo $decoder > /sys/bus/cxl/devices/region0/target0
    echo $other_decoder > /sys/bus/cxl/devices/region0/target1

An existing check recognizes the repeated assignment but incorrectly allows
the attachment to proceed, damaging region state. Remove that check so the
repeated write is rejected without disturbing the existing attachment,
consistent with the documented targetN ABI.

Fixes: 9995576cef48 ("cxl/region: Move region-position validation to a helper")
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Ben Cheatham <benjamin.cheatham@amd.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Link: https://patch.msgid.link/e8235faea3d75dbfd45f197fe657c467b6259705.1793724885.git.alison.schofield@intel.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cxl/core/region.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index e185ed5e1f804..36dc27f94a291 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1653,9 +1653,6 @@ static int cxl_region_validate_position(struct cxl_region *cxlr,
 		return -ENXIO;
 	}
 
-	if (p->targets[pos] == cxled)
-		return 0;
-
 	if (p->targets[pos]) {
 		struct cxl_endpoint_decoder *cxled_target = p->targets[pos];
 		struct cxl_memdev *cxlmd_target = cxled_to_memdev(cxled_target);
-- 
2.53.0



