Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869213;
	b=Q5ZKBnikcNJO0n3bNhS/pNaEKLBVIW8NnlkaA6Z9YbpdEElE1qv165ffQDq9POjDPowU
	 wrGdfakRKfrXClTNnLKUCYicmr64p7AUOPrJ+UvtQ92ls/V1HZt7nupUSfjPGc+eWpxzM
	 MPe33um7b7RHxHZfzoQuOKtKdint12aOTyo8K6/RGneR1IRhkveuOKCioDT5FpFOS2ymh
	 J1TmmnTj/gThQ4ZKbq50tGgcn5s9xmSmXbizQ7Nnk6ePjY/mJdJf+pNCMq5MGaS3HZneM
	 7saeB7hr6xS4874J54FMd0vL+hPzcWPUVUQorFjIEfu3BsG7BXWn04cRJNw5TAa/+Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q5Q180bX1+BEJ3BIv4P923qXljnJOMIyjtB2n+rFG6k=;
	b=L8PBgEHMeqmU+w2k8dYrCeojAYiCtJjBOKMHK0/3RmVkmQWHud6ZERW8/+OLxRm1EJQP
	 l2ecnG2Ytfor1iXAhtPmdjBRQ5TCi87Ued5Xa0ahWpK9VnmqyOTZmZDY90Dp0Iv+UK7tR
	 9gY5bFfXIsVwecNhqj7ixKeVoooeckfB1pNRoXawMkLqsrnCaLOsFIsWLWrm5fj1kclND
	 ZqkH2BWvzRhsf4D2ZrROsCQ4LNqe+aO/Jr+WVXTaCHsWtCVL1wg21V53WtpA6vSgOWHy8
	 BVUM7dVeaYtaLW+1B5mVGzjYqZ39VibwPqoZ2wUEbH5U5c34+701vokuonT3WmxYYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMB6WUqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43AA606A31A;
	Mon, 21 Dec 2026 16:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMB6WUqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126B31F000D9;
	Mon, 21 Dec 2026 16:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869213;
	bh=q5Q180bX1+BEJ3BIv4P923qXljnJOMIyjtB2n+rFG6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMB6WUqw6S6Mg4w7s3BOiufBeMVrwFOrTI8kF1cUKVxyZ/0X4Miq0JTYPYvkyZSF+
	 M+F/sHu0CGX70Nug4pZblqyT4xGexLNjP54jJquf9+gOueoIkuLjEFfajuloxMOPfp
	 R5ZuwyjzOtC5HPLSz5xedpsZJ6HCXe2WLBQvFHzQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 270/359] drm/edid: Fix sync polarity of DMT 1920x1080@60Hz
Date: Mon, 21 Dec 2026 16:52:50 +0100
Message-ID: <20261221155112.319948913@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jernej Skrabec <jernej.skrabec@gmail.com>

[ Upstream commit 255ee011cba95e035e7184d4d1c212913f490788 ]

VESA DMT defines 1920x1080@60Hz (DMT ID 0x52) as the CTA-861 1080p
timing (VIC 16), with positive horizontal and vertical sync. The DMT
mode table has both polarities negative instead.

Since drm_match_cea_mode() also compares sync flags, a 1920x1080@60Hz
mode created from an EDID standard timing doesn't match VIC 16 and ends
up as a separate mode next to the one from the CTA Video Data Block. When
userspace picks it, the sink receives the wrong sync polarities, and
because the mode isn't recognized as a CTA format, the AVI InfoFrame
carries no VIC and RGB output uses full instead of limited quantization
range.

Use positive sync polarities, as defined by VESA DMT.

Fixes: bfcd74d2aeda ("drm/edid: Add DMT modes with ID > 0x50")
Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Link: https://patch.msgid.link/20261114180711.207722-1-jernej.skrabec@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_edid.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index 85d1b4e849768..2b620c197346e 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -578,7 +578,7 @@ static const struct drm_display_mode drm_dmt_modes[] = {
 	/* 0x52 - 1920x1080@60Hz */
 	{ DRM_MODE("1920x1080", DRM_MODE_TYPE_DRIVER, 148500, 1920, 2008,
 		   2052, 2200, 0, 1080, 1084, 1089, 1125, 0,
-		   DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC) },
+		   DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC) },
 	/* 0x44 - 1920x1200@60Hz RB */
 	{ DRM_MODE("1920x1200", DRM_MODE_TYPE_DRIVER, 154000, 1920, 1968,
 		   2000, 2080, 0, 1200, 1203, 1209, 1235, 0,
-- 
2.53.0



