Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444703;
	b=AXZueMbmfcjam6oPsumpOSKFPXs1Fvv+YGOyU9EYN6+LKgslBCJSjeOiBIYaRj1ZroXJ
	 NU6BQRhuS7BsJstTe8azeYOcpJ7lVSigqzoun2C2U4ZTL3tpG7OfQulX92ejoIjS7aD79
	 T7Bm24Gm7xOTl55inYhuXHHvNpo6G+puJHTJjqPDV0A4X0udTdWPPVe1BN0Z6pSijYanb
	 LoPvPxjQhzkq1A+BAvhlIxmH3VNEw2P7nQ0e+6Dzc6O3U17I90AwRMpdYwXOxuCkCFo5g
	 4Mab9NT9la2cq5gyDLCPajI0fcI1HG+1+GKK5vhPt3QhN6BvloRHapmfn76Z/CABPBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R0MUP/IInquD5V8+5uKSums51TQL2DM3hEbkIeGkzW8=;
	b=XwodbK9UVbfVU0+1pAxNDeHH2Ixw4spPyCBW5bGUqiT6PkgNGIBUQK020/uopbrflKXd
	 ccUHahKj36aoY+jyEK/8JtfHri8oqvwwvh9yea65fMJxLJ9VOIJ4UkySp7m/VZQ7UcJ53
	 uCPY0zutCXodNSaZj1TbKXSoxJUHjLEVFNbSZ+jOTykLm4RPLnXmP95I0AgXmRYWcJkM5
	 C1Gk9kuPD8FWp+CrkUkRdwzIgXP3r+4ROLqpf1LqOsImYru2JPPk+dLpJaa0bYnrGf0hZ
	 XvK/UK9KZdOpuLpB0OjgLEhf9+6TPxfwnp3E1vmTR0yONZuhngm4LHpPbgoyf4pgZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dMZMgh7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14711606A69B;
	Wed, 16 Dec 2026 18:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dMZMgh7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619791F00936;
	Wed, 16 Dec 2026 18:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444702;
	bh=R0MUP/IInquD5V8+5uKSums51TQL2DM3hEbkIeGkzW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dMZMgh7Hf5i2VOI31Z6R/P5ZbA1qnCe8OObHT2ZlhUyi6ND00+gHb8h08ccaW8JMK
	 zAGi3U9tvjBSpB+OuNlUUNztbN9W5t0ZarafQFx+jzaSO5XsJ522Z2J8Dpl94vCrqr
	 cn0GaE/2RBCIYao+Ey79HMLauarf2av+Q0J3d2ZY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 199/540] cxl/region: Reject a repeat write of an endpoint decoder to targetN
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-ID: <20261216145251.660761657@linuxfoundation.org>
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
index cd53738a628de..1dad5c43aea1f 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1206,9 +1206,6 @@ static int cxl_region_validate_position(struct cxl_region *cxlr,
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



