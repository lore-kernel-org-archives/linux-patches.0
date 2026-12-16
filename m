Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433687;
	b=LVcgaf256DWrnSkKPVOtd1ktXZuTiBFFuXKNGCo9CiNgOFVRBbckQE6/aIXznWdrxgqW
	 p3lFQBGKe0TfYN2+ASbRZXSeLuzczB5tXNNduc5LoKrQR6xQH3s4Jw8NUKezSSHPNJhjz
	 dK2yEHfj7W+VvtYSbcfpaBQM/HNSoVWYZdr/9rQGnzt36tGneURH8MnPpMZYDtbt4cJCW
	 WYsEW0AyMyCbVkEOtZGfX/XLmrviY+OW9Fy/dNOtfEkJf36/zUbQ1sb8Us7IRSL9c71dN
	 Ncql3Gpy3oINSmRVtN2IcFj0aTuaZ9tCdfmp+npY9rJOBVoGjy6IFq4AcO6Cfsxi52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NPfinScjN/MpWuj4fnj3U64263nay3W2k0ffyS29GjQ=;
	b=uqPjoKj2AnCXZBekZ4epbKT++R1lhhv/Alp1zCD5fNkfCP3maqp7yC9t45qGLlpsf55p
	 v1fWNCmyJoA6QIDVkD+tymRiYJB1RaIUzKqnZJAVINnamCGulozw6nnFg5TB5hbZKQcS6
	 gP6ACKsNWLKDw+INz0j1Y/sFrnD7f3qSl3e8gUeoegvZUwSVQzdxf85paiyTnaZvhaSjn
	 ZrJ2sHrsG8vr7WtUCrJpxNLZvCkIpnY69o7nei18lSTfkYApFZl9kFXl5Dd8NGlWJdyMz
	 dMvyTRqdoP7iW9A5aMmCfDIogiI7Y1sCA28bLy/1zYcMKfFpt7gruNmQOEPJrYi5ZRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v8VSR9eJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D73A606A321;
	Wed, 16 Dec 2026 15:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v8VSR9eJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A211F01562;
	Wed, 16 Dec 2026 15:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433687;
	bh=NPfinScjN/MpWuj4fnj3U64263nay3W2k0ffyS29GjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v8VSR9eJCQ5luOvxuVHZSraHb2sjF+8MyslyZrriXh28qqtEQksym35Z0k0giGtpp
	 b33qt1ZFAaIXqjpEdKQ3qxJrM++T2R76NRrUAXh7dUl0LhqWUAKvw+V3ZQ9UHUn7Rk
	 w1Tc+tQoiIDm8Wt4IrhPFlL8UYExlXLsfQUTuIUQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0294/1124] cxl/region: Reject a repeat write of an endpoint decoder to targetN
Date: Wed, 16 Dec 2026 15:40:35 +0100
Message-ID: <20261216145349.806493156@linuxfoundation.org>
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
index 81436150e1f43..66d240c4265d3 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1763,9 +1763,6 @@ static int cxl_region_validate_position(struct cxl_region *cxlr,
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



