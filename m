Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442935;
	b=bcM1BFShjMNPX0oBnyZpgcnjb5yzvM5vJpQ8+UtpayNqe5xyrh7nVBd7qAAFj33P6RD0
	 AuSVyiDZORGqUPsTYUcsiEA9+lMUYuscn6PG9HmVibeTeDihprKjVpRaFyDdTiKR2jXhn
	 RuRlI/myJQyqmG7C1PSauvLAIgiSeLj7jsL5Ry7sfs+Pi6rcnmyjnYJQnFrFYaZJh2UZG
	 uzYqQQuaPxBLVx7LrJpBlptc9lm7k+G2Xd+A3JpXBOV3Yne0OEn6XAFGKsOYEoeXyFXJU
	 +ICOGN0FPmO/lBRowI/OrpKX2Rfv2p61vdZtuFVouAFsz3RK8wPeCBh31uGWLQt0ZAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIdV+WYqVOaCur0FszLk464p9zAMzMzNigG6XxtuU0o=;
	b=KxvnM1LjPTNpF7coPVZRBDBT1Aqp9kDI7ceLf8wKVkKy4xuGAl33/YkYjVMQCJfSiFRS
	 ml5rA2WdwY8Efug+Ogz8qwLWqsYqD4BadEWlpWCgIEANxcCqQEtdb8B10DCjty8bX60co
	 Vd5em5mIjDPJah7ozAWr/PtW2lmF+qu6JRhYF8H4hPG9fTo4Sflungx4yFi/tSSmgLGzU
	 bOYOfJKZY9Z/tZHuBTLN1DErFcaYTGbwvH5Tilskk5eaSH9AeFsGNmKG8iDilgHtTj8S5
	 2q8LoKsE88RiU9MPyANz2+xy6kOD9ivmf58B9QjinR1ioxWfpVfLtVjPECKgy249vdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ftFkb3HM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60858606A320;
	Wed, 16 Dec 2026 17:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ftFkb3HM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5BD1F00936;
	Wed, 16 Dec 2026 17:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442934;
	bh=ZIdV+WYqVOaCur0FszLk464p9zAMzMzNigG6XxtuU0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ftFkb3HMz6y+xVSe6RIKs/8G75oeaxdmCpU7VMEWgSCr5FVDemRwegJRAUU0zitSo
	 AxcLrRX1ebkNaN1Yl/tPUpZvPSCSgjs9ucMwh2QzxpeWspfpwlWuDsFLDh9HKP+Uat
	 ohrOYnXhc9pVLBImWo3MiAHARtNajIAWJGiUHigs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 214/631] cxl/region: Reject a repeat write of an endpoint decoder to targetN
Date: Wed, 16 Dec 2026 15:46:30 +0100
Message-ID: <20261216145259.812520350@linuxfoundation.org>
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
index 6effaf26bac6a..9d584ffd482e0 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1483,9 +1483,6 @@ static int cxl_region_validate_position(struct cxl_region *cxlr,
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



