Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380602;
	b=HbvHdF8i9k/mkkJBP+S+AXGEBio4ZNkmaYY2XwJwa283vq8cjMxFLv2rH5KhfvE1Mt1p
	 pRzCZElbfW/WsIvgoKngHuK2g21s5nR9u5XSjdelLn0mmBLRESQxHHoSr4un9hhG/PrEf
	 Z3cOoLF6GTVN/S6QIKLP4rb8P4tpebVYST/xEvgP3ViK1xhEADSB6tL+nBo5ihIe3Z9pG
	 4KQLKNkeLSLcfKsr7z1cNKGTH7zcvpBYHLd2AVZU/ou+VvQEjWCUaK2K0Y2TQVbBGf6wQ
	 zR4oYuxfoliwu660+pFdj+YC5VpAhjXGkOEd2j275ypQuJEYtUK4VN3XnfB+gwV8I8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sXAAenFfOIkWPoQymyt+jsQRsp0OYxFDcWLjqrvHKEY=;
	b=l2BPS1dtZxM18t7GixpQBJVwMmVXy8o1uwcrd1xa41Yp46f6aErma9VwUGyUB/JWEJpQ
	 jUMA7iwHbYEdka/AnHZvIs+xO8nng4TatTB9N/Dg4db7Gue1VNHnRJbAy0UfVC7D/We+Z
	 bzLIoyQdZW4dkEl/XYm4s4qegnxoL/Zz63dOqKPu1t17Eh06HhovHTzmwQWH6Ix6l+IhE
	 yxVQcGMzBceeZtiKCNMMtxnVqhB4zrPPzt8sEXCa9di0SiKpx98ZLmQ72mFL5yntGKnyc
	 vCwxz8sXN5bAzK4wVwTqzzuzTVgyuK4YKaLp4U5kJME6rkh56+Q5RJVY2Xm5Z1qdiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iam14BFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD77606A688;
	Fri,  4 Dec 2026 10:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iam14BFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0305F1F000C2;
	Fri,  4 Dec 2026 10:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380602;
	bh=sXAAenFfOIkWPoQymyt+jsQRsp0OYxFDcWLjqrvHKEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Iam14BFvWGCGueqJ1ndaA05+C9qhqhDo6rTNSbO4FRWJPLehPMPSSUhWPuEjXgRGQ
	 WGyJqZ8mSLm2VkHYn1vYHQiAGohwxWhHnlL/CMOLFKz0EImtyF4SkLnHg6Rl0Gkj3F
	 GpA3LeNVQf5rw6KlGKU9A5gCWOf3e7mlbS5MvEtc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 344/742] drm/i915/pps: Reset PPS state after TypeC port init on resume
Date: Fri,  4 Dec 2026 19:03:28 +0900
Message-ID: <20261204100644.197142196@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Imre Deak <imre.deak@intel.com>

commit af8b4d4817678a255ee310dbca983193cc09a075 upstream.

Resetting the PPS state involves acquiring an AUX power domain
reference. On TypeC ports, the AUX power domain depends on the TypeC
mode of the port using the PPS.

An upcoming change will set the port/PHY type to TypeC for eDP ports on
PTL+ platforms with an eDP DDI mapped to a TypeC PHY. Prepare for this by
resetting the PPS state on resume only after initializing the port's
TypeC mode.

CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-4-imre.deak@intel.com
(cherry picked from commit 43eb42b332fe48ab8649bd5e4e0ef351473d8a4a)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_ddi.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -4688,10 +4688,10 @@ static void intel_ddi_encoder_reset(stru
 	intel_dp->reset_link_params = true;
 	intel_dp_invalidate_source_oui(intel_dp);
 
-	intel_pps_encoder_reset(intel_dp);
-
 	if (intel_encoder_is_tc(&dig_port->base))
 		intel_tc_port_init_mode(dig_port);
+
+	intel_pps_encoder_reset(intel_dp);
 }
 
 static int intel_ddi_encoder_late_register(struct drm_encoder *_encoder)


