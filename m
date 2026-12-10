Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911149;
	b=2rEwYcoUndDc/E7yRq3+9on4vFOLdX+rbTPLJvIoFSnnRF0i9KA3ywE/E94ovRYPWmOe
	 KDUGJx3JI6g30yTF1zP/IzQ0pzQc9dDydSAoYdJkvLi9R5tt1LsRbBuGC1ppxosVwfakT
	 ATX69BsWUwJ1sc9wzC6xlDL9xOZSns40R12hpfGRd5CP8vgbUnPA7mg4FSbjflch+AUKH
	 PHuW7hsYawKQ5iYkHG1L7N0PbqTw1F4htEsAvzD2697RZFCXX6WO5TywGQzvM2yTEmEXr
	 O+1NpYhrNV+Fujel2StSbbT6H3sjRxehUtK3oktwAc+ybmQ8Bf2e2Us3BM5+2xrzFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kotCXwStz2U20RqaEfPiIIcxXaQEtLDh1AhF5Q83lHk=;
	b=eKhxW2pDDIbrNAXSG7OW4ttygMeJ6EIQb26rjMrIhtOzfaVPrI1H9hDyU0+74UqT64Al
	 PuFUK3Rp8o/sEkgh8fSm+wNviTPQQ51bMn+AQbL/1dLlx6NzoMljI92/caNlcwO+L6Vet
	 atnP3cew7Sz0qjYHLzTBPuRckJGuGZMxwfhGbiliRwgk/qYLYR7gJ/snj4QX/ma3CQxwp
	 mA6u/5ows3jZ18EWxKua8HsAknLlrklbGPYflfJvPUzrmlyoPE0GzMAIZrj1WWacMtKsa
	 s2OVs2e2sDys7dWo7J+v89qtdAz01tBib+725Gh5tTlHcGfynJMKUQFRqepAtKHswzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L26bbqP5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158CA606A31A;
	Thu, 10 Dec 2026 13:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L26bbqP5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69A751F0092B;
	Thu, 10 Dec 2026 13:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911148;
	bh=kotCXwStz2U20RqaEfPiIIcxXaQEtLDh1AhF5Q83lHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L26bbqP5on1SPsnBTwoTbAv5WHdyt+ckm1i/Fg2DfhbJXvc+W6ksESSsOqJrVgAV1
	 LvQkJoWlHBATF7j5OZxKZpzLjtBRQ3T+ZBMQSvIIwFOMnyGka52+4EM/BjQ/ApcunS
	 CQ5pTa4B0mb1dQ4BAGuTnIcOj4gaU1JDvduBB+jg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	"Michael J. Ruhl" <michael.j.ruhl@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 327/509] drm/xe/vsec: VSEC requires soc-remapper
Date: Thu, 10 Dec 2026 14:37:54 +0100
Message-ID: <20261210134032.015511236@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Michael J. Ruhl <michael.j.ruhl@intel.com>

[ Upstream commit 90cdfd6f1f6435aaed7fe4f629bccfbfd9bae3bb ]

Survivability mode includes xe_vsec_init().  VSEC requires
the soc remapper to be initialized.

Add the correct init to allow correct VSEC behavior.

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Fixes: 32eab46a6160 ("drm/xe/soc_remapper: Use SoC remapper helper from VSEC code")
Signed-off-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Link: https://patch.msgid.link/20261124020752.30551-24-michael.j.ruhl@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit 404abb4f2496e778be20a0225e638f2bcc8ad702)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_survivability_mode.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_survivability_mode.c b/drivers/gpu/drm/xe/xe_survivability_mode.c
index 732d784772548..1df4c5e2392f4 100644
--- a/drivers/gpu/drm/xe/xe_survivability_mode.c
+++ b/drivers/gpu/drm/xe/xe_survivability_mode.c
@@ -18,6 +18,7 @@
 #include "xe_nvm.h"
 #include "xe_pcode_api.h"
 #include "xe_printk.h"
+#include "xe_soc_remapper.h"
 #include "xe_vsec.h"
 
 /**
@@ -333,6 +334,7 @@ static int enable_boot_survivability_mode(struct pci_dev *pdev)
 
 	xe_heci_gsc_init(xe);
 
+	xe_soc_remapper_init(xe);
 	xe_vsec_init(xe);
 
 	if (survivability->fdo_mode) {
-- 
2.53.0



