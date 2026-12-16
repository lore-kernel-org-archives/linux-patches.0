Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441012;
	b=swmEjIVqgo/9Z5YPt5Hv5+YTKtcVJu1wQDLlMIMTD862jcnPtpY2wzsgm5tVU/j1367X
	 kMvgANoY3r+ZK3gM/dLOtKaGAGGJdM6INwRCccXEyMYz4rR6tjHs3zK11RHeyAVBZza6l
	 +Bx+cV6QFjRpf0cAU4wH+qkGO+QRP5dZ97F2MRMSqbbDjXWh00Ud5e3WwiCz2EuPBcV2k
	 JINgOpv8I2LDX3azyNIXVP8w6HdORBF2CutZ1omO31nhmwz3eb1bsQdO1BLdZYXEH3+yH
	 5mjc2LpxHZLXWCWvK9Jd92ZI9kd6Uf26sbTfyUAuIxnqeICuPglM61AjfUI1/OfXQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CcW383gYkBYFLWp7D8/s8BS3i1LCO2Fnzm0f8g96Ro8=;
	b=zMwLSpcBcd0DuFboFPYx4dIGhVYtq/J9ULvw6eVuNZRCtzrxKF/+VxI5HEf7Hp8ZT9sY
	 huQWbRv+atHhGcAMOM45kylRXwaAZHP666+IpQRRVDpi6J1tzFSr33LdU9FYqeRUkS7wk
	 gLLoJgqSYtOwIcUMUauJFF4JFLg4USetffFrCMPiiL6Ia9pPgfvyjVKJKgea7jz5TIctS
	 kCxk5rQuUGUdW7h5rGwdMM8cR02d0w0FvjWKgn0Ms3WIQyMyD3EeQCZGOIXkva8wrSb9X
	 UBUi0JWC8w9Tjotzr7DPOA3WMRP9IAozN8DcVazUOn5ZP7xbkk1cQJh/0p3omSmZ3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tFm2kvCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26237606A31D;
	Wed, 16 Dec 2026 17:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tFm2kvCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79B291F00936;
	Wed, 16 Dec 2026 17:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441012;
	bh=CcW383gYkBYFLWp7D8/s8BS3i1LCO2Fnzm0f8g96Ro8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tFm2kvCAGc44SA/Rst+x62SyCVxIGajosEaje2eZe4nDwRawKiL1A1sICYTTqWe9h
	 S2Ofh9Cq+PeVvCM2+39hKKI6KnrlngRiG3hYfnzz/O2Vq0d247tBG8C4iRpznFY9tr
	 6/v7jq0XmQHI9Fx9TTpFPrr4CxceXVcdB1swR2/c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 273/747] cxl/region: Reject a repeat write of an endpoint decoder to targetN
Date: Wed, 16 Dec 2026 15:45:43 +0100
Message-ID: <20261216145313.272157285@linuxfoundation.org>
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
index ae056ce394e09..4794444fac134 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1613,9 +1613,6 @@ static int cxl_region_validate_position(struct cxl_region *cxlr,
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



