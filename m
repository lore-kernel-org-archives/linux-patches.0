Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382175;
	b=g7Lnhcpg1VhtrbtQdEdGlJ8dAzgfuvDP0L0NzicENPU8drv3hkUhZCQ6MXtj6x/g2RSC
	 AB6tAVmkbpKPEcNKrA6YUkC1DRkNNtcz2loUtUknaaUwAmCbcm6gktUgbnAJXYPOjzAKx
	 78Klm5uTgTX/w/vCuC/5N+52/ENajHrSoApgKB5YJdmLtbftygIc14N9+vVtL7y3S0BTR
	 bReO+nq7cE+BisAADNxPxxdhbbLnGAjlL6D2Q4PnHYVmcd9GJJ03ib/gX5HfIbW/Nz6Fi
	 Zo2/O0rIz3ocQTR2JRvlxnp0NrgiCDRjpJ3T9w8QyN/Qk4D8MsjDthrZAMms9TGvFOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lkav/DVZeqomlMt5kXNrxaMH+PSSl6CQOIJf6LYne0c=;
	b=2oobT3i5ebg1R6oq5UgncsGeMjQNTACZZ7SXcHLwo4gmRU41hasGwQ/73UpwozC5Rylc
	 azEQ8NXEt02BqJYWuO+JPQIsNdBWeB1AJr7knyKe90KE14JWus48lYkVirp2DptBWgUA0
	 8tJdPqzz4l7M9eICiDlqshW9/0PAzGDaNG2sAkgojE9IYBoiXrq0Ul9snU9dnbw7C5fOw
	 zFzxkN5a3sJO0w6joc72xgpCl02bQzNSDHS+3X8WQL4L8o6ugYlsRDXh43l9IQKaHi8dA
	 5ENG/Bb94mPUBlmH81eM7DzLSUw+ui5tmMeO07xfoc1lz+s33iYaXQOiPOQDbuR7iDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sFCU2SUp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA59606A322;
	Fri,  4 Dec 2026 11:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sFCU2SUp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003F31F000C2;
	Fri,  4 Dec 2026 11:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382175;
	bh=lkav/DVZeqomlMt5kXNrxaMH+PSSl6CQOIJf6LYne0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sFCU2SUp7P7pBrb6GbxLQ6Ro2J+pXEYHf0wIvU/uD6RPQQmHcfA+HkWVXnB4098/k
	 1pTtmVABr2NqJ5ISJ6Z0yQph9iOayJthp4pKou/2Xv8kXTRJh9tl+2ZaNIIXUkDVQP
	 SjwjmRkMNq5YYlIQmqxXDeQswirC//zsSq5Vyk8w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.18 341/703] drm/i915/pps: Reset PPS state after TypeC port init on resume
Date: Fri,  4 Dec 2026 19:04:00 +0900
Message-ID: <20261204100636.858408410@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
@@ -4611,10 +4611,10 @@ static void intel_ddi_encoder_reset(stru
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


