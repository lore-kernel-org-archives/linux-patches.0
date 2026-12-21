Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869940;
	b=tEjbDuin1ZPlziyoJe2CsKviECiwd0ADsim6b3CzidxaNXZVJGQYqI9DvVKK+ByxVtCW
	 xFicabHgzQYTn+qC36Gee2AbUQNVmB4mtL65bclE4KOgG7eEvRZP5V31LxRl+vFytkpOy
	 YmyqFOLjBUg6s8kcG+6QwbQuEs8AcPT+m1tW6kM6VvWch+mnVDd0rgQbZwfnTMEjlbkLC
	 n9nvTMANpHHPFk37v6RNtDSE/J64xhZ/VM0nIqj+TY4DiTHfkL619oxG1i3qjs/ZILyIE
	 Qlatl9lHbbwxswC1X+e/OT6nmpn2MuBsu7VnZFsHmycYs4uEjhMfdiEWdE8/GvNcLrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3k+GY/xtVA4tbVFJZM4aDBL95YwDIzRcHYyHbVkTGwI=;
	b=oRARORXlE2NU7qOOBw2sEfqDcRz+2XIM9GDOuqWacxGX1//cDdFua2DhII68esj0r7I3
	 Bs3XlC4ffcUmVw/s14SWnLiNQgDJmQg8taGutRfyx1d/yVZojNMGzlWTTvMu8XmF+KP6O
	 SLJfrSOf01ioOS3rswkKJJWXZk1qzFb3EwTmAybSy4DzhYYhyDXUzv3+COEtOkhPTTHT4
	 DaeYzZJlJVLNpb38ECJcB9uwGtS/QJSp1FjWnH1mYBKlpaqk4wuDmm8xTW1DxXnEX83NQ
	 jYAwCF4N6hUVX/xS4jLLHE++m+PK9Dg2uE3OEPOcRWyGcr4VbCS0KTSgF33yZKHn3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="yWsL7C/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2909C606A334;
	Mon, 21 Dec 2026 16:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yWsL7C/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5B01F000DB;
	Mon, 21 Dec 2026 16:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869939;
	bh=3k+GY/xtVA4tbVFJZM4aDBL95YwDIzRcHYyHbVkTGwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yWsL7C/6evmXRwe2Z06/D2ReRHNaw1GOMUNdZZQcL9/fuDTULuP5lqkxI+6Fq2ZKP
	 1hYk3ODmk1GnhxqkZLNovVgpOHZPLhColVw751g44eqAy/FVfrXJMU4zaoEV3TvLl1
	 0ulHUe1TpoQ7gnihsWPtNlXMMy21TVaJlAE5cwvY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun R Murthy <arun.r.murthy@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 238/336] drm/i915/scaler: Prune YUV420 modes against the max source width
Date: Mon, 21 Dec 2026 16:52:59 +0100
Message-ID: <20261221155108.905180890@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Arun R Murthy <arun.r.murthy@intel.com>

[ Upstream commit 4f22cd49c9f476c51005b3779412c23076fccfbd ]

skl_scaler_mode_valid() compares the mode's hdisplay against the pipe
scaler maximum source height instead of the maximum source width, so
single pipe YUV420 modes are pruned against the wrong limit.

Compare against max_w instead of max_h.

Fixes: 3347b55f2c6c ("drm/i915/xe3lpd: Prune modes for YUV420")
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Link: https://patch.msgid.link/20261008041809.3674538-1-arun.r.murthy@intel.com
(cherry picked from commit d5f50c71463af064fe1a092c44c575cfe1c7635f)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/skl_scaler.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/skl_scaler.c b/drivers/gpu/drm/i915/display/skl_scaler.c
index c6cccf170ff10..969923c2ddfdb 100644
--- a/drivers/gpu/drm/i915/display/skl_scaler.c
+++ b/drivers/gpu/drm/i915/display/skl_scaler.c
@@ -143,7 +143,7 @@ skl_scaler_mode_valid(struct intel_display *display,
 
 	if (num_joined_pipes < 2 && output_format == INTEL_OUTPUT_FORMAT_YCBCR420) {
 		skl_scaler_max_src_size(display, &max_w, &max_h);
-		if (mode->hdisplay > max_h)
+		if (mode->hdisplay > max_w)
 			return MODE_NO_420;
 	}
 
-- 
2.53.0



