Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869139;
	b=2UEz992BFMaGyY9OQAndW1ZdRXbkvbpkNPWnBP8/G+k+4bExqn1zkTtrE3nDSxUSfxwS
	 0VyuyzGJYR5GP65y14wXMTP/HZaTFLal+6lGa0LMOz+JDYI6pAwgp9lvAfRso0JCdc2qg
	 kEnGFFx7Qjksxf+kUlsn8UAvLygehrJdgaIm8KMxMHbZDGnY4S+gHdjLCWIgeoTF+3ceg
	 KE1Yz1Gpgir3QKRjMlvo0SC/nMAw0XuT+qlLc/TjbkyH30LoS3ZZDX9Z5V/aA/4NCJaAI
	 E6pjwl209+i/vYaNPc+9Oyw7TxItcXfvfN+lJuyJGX01slPhiSAaeM1wdvb51U3wIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rmisT9EnN5P1cuojvlSR3CtFQMEkdAtWZdGzi483c0Y=;
	b=uZOr1KpFW0gSuIk2eBLdDq/fgdclsAQi22Rr60xQS5ACq8Bbq647WW7i2n7boaH6pvlu
	 moL9n+RV0fO9/F6DAOKmWD+AE8+QWAm9QhAevJwuGHMfnbiyHC99G1TR2SPrxEezceY3k
	 hCFyT/EpA6yTAURe/mX6gW0v7N2SLFT29ZXaTd5xCdERyBnUBZwQNfpuqwsT2Qfcmexq+
	 KPhsvrggSBgwIqPKc5GHZ22tWrWhMR1VBIKZn/OL/KbhUVl1jUxLOq3CdkQExxAZSb+n2
	 WWeLLAptQgbSaOS3+2r3YTzx2nQlJA3hTPl6H7mk+gQofufm7pGfczkM5h4iYDMUGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i2vayjz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD9F606A31A;
	Mon, 21 Dec 2026 16:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i2vayjz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69AA81F000DB;
	Mon, 21 Dec 2026 16:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869138;
	bh=rmisT9EnN5P1cuojvlSR3CtFQMEkdAtWZdGzi483c0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2vayjz9EO5jCA7e98BAD9XLhAT3y+k3t1bTSp1/r6X1fYWezidIltgJRXE/le3FA
	 Q8ATYTT9iSWRhMOGw4GgfRq4ykGPy7uyOdxuuT70aHL4fOhjmXtOKzmMP9Jk39d/CA
	 cBHUxYDEN0TU/ywvwQRfkC8YxK8Rx7exo+WGpSI0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun R Murthy <arun.r.murthy@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 278/359] drm/i915/scaler: Prune YUV420 modes against the max source width
Date: Mon, 21 Dec 2026 16:52:58 +0100
Message-ID: <20261221155112.506110137@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 7994b983d509d..7e65c4fffbc0c 100644
--- a/drivers/gpu/drm/i915/display/skl_scaler.c
+++ b/drivers/gpu/drm/i915/display/skl_scaler.c
@@ -145,7 +145,7 @@ skl_scaler_mode_valid(struct intel_display *display,
 
 	if (num_joined_pipes < 2 && output_format == INTEL_OUTPUT_FORMAT_YCBCR420) {
 		skl_scaler_max_src_size(display, &max_w, &max_h);
-		if (mode->hdisplay > max_h)
+		if (mode->hdisplay > max_w)
 			return MODE_NO_420;
 	}
 
-- 
2.53.0



