Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383679;
	b=RnxlbVpJjoFEaOOIWYse0zYJjAQWxrEcrBX1HDHCPh+LJiOs2sE/v2ut47sSuLmv90lq
	 5P1oJjNUKQwu9CJBJ+8mBUe/U84A6t13ssvgpCenQqVzlUkHNIjdRw0aZzMBPkpFtXdCU
	 VPKRt9Jj41jRBGsMNIlo/guvPUUpXgOUWXCHiZk1mmXCftMBz3ThBWK6z2RZc1pJJ5Bbe
	 ieWqv/TFSw1VJvIAj+nKI/QcB/OKl1n5aOlpK6oTTKCLRe6VVap2ks1TrGmN1j2fcuTrE
	 cl7uzYnUMccIjRddSozB6lezdtTy8z/qxkdER/rEmFdRbIRMVPTnXQEEmn41TZAaQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383679;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FfUxPfa2nf3VS0Vr1V0gnYa8aiqX/bCcmejTo5LuCv8=;
	b=m8spBqBlL+iQDWh5e7s5SyI3u+Gih0E6dDUADktzkSBkWU8bbLNNHJZFXDXXm5HUXcs6
	 VF0ceIxTuFcugc/k3q4E1hPoEyVu7ORr0oG0zBVKrqtgfBXCpgwfvmpbvJtdTpOjg1xQZ
	 K26F6SUcDVzIzniImk+3qgcrAbfs+8MGZK8/JXfPBGp9xye6twkTiXHcWT+dXPG5wkuiC
	 MA/De6BjYnhIRdkmb2KAPePMSmVgv2kxHWmBY4hKTWTiaMzQZPf5SLN3FZLFFsZu339gn
	 X/zHCSdQ81+zRNo9Da3SQTIy5C+80D6a9rFmEEzh/64PMhneDkWQEtSHrIhPJpSOOaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tS0lSO9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C120606A322;
	Fri,  4 Dec 2026 11:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tS0lSO9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB78E1F00897;
	Fri,  4 Dec 2026 11:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383679;
	bh=FfUxPfa2nf3VS0Vr1V0gnYa8aiqX/bCcmejTo5LuCv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tS0lSO9vr0MdiVKwYzCDjlvFi5XpvXjxb3ns7zM207ZdmRanymw55UQhUQ1ond5Xr
	 JBy43hqN5xYiub8xynLzhzQfq9g0GoRQWtQrSBDAuu3tavmzNMtsVglkOANc9J52RI
	 RnxYUFSfc/Fr7klwurnKKmww/YhJalzeT/SJZVY0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Williams <porschemad911@gmail.com>,
	Shigeaki Asai <y-asai.0816@docomonet.jp>,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 6.12 323/555] drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled
Date: Fri,  4 Dec 2026 19:06:06 +0900
Message-ID: <20261204100622.027055165@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

commit 0cb7f6d9e4b1d0a411b628ccf78695ad41c66570 upstream.

meson_encoder_dsi_atomic_enable() programmed the ENCL gamma LUT right
after meson_venc_mipi_dsi_mode_set(), i.e. while the ENCL timing
generator was already running (ENCL_VIDEO_EN=1). Writing the LUT
during active video stalls the hardware: L_GAMMA_CNTL_PORT
WR_RDY/ADR_RDY deassert and the ENCL line counter (ENCL_INFO_READ)
freezes, so every remaining write times out (~8s total at boot) and
the panel ends up with a corrupted gamma table (wrong colors).

Instrumented boots on the ODROID-GO Ultra (S922X) show:

  failing:  start: VIDEO_EN=1 INFO 0000001a->002d0000 GAMMA_CNTL=00000030
            stall: INFO 002d0000->002d0000 GAMMA_CNTL=00000000
            (VID_CLK_CNTL2 / VIID_CLK_CNTL / VIID_CLK_DIV unchanged,
             i.e. the ENCL clock is still running)
  fixed:    start: VIDEO_EN=0 INFO 00000000->00000000 GAMMA_CNTL=00000030
            no stall, no timeout

Whether it failed depended only on timing, which is why enabling
lock debugging (LOCKDEP etc.) appeared to "fix" it most of the time.
It happens regardless of the bootloader (mainline or Hardkernel vendor
U-Boot).

The function already writes ENCL_VIDEO_EN=0 right afterwards before
re-enabling the encoder, so simply move meson_encl_load_gamma() after
that write. This matches the order used by the vendor U-Boot's own LCD
driver, which never times out.

Tested on the ODROID-GO Ultra with mainline U-Boot: 5 cold boots +
3 warm reboots, no timeouts, correct colors, LOCKDEP disabled.

Fixes: 42dcf15f901c ("drm/meson: add DSI encoder")
Cc: stable@vger.kernel.org
Tested-by: John Williams <porschemad911@gmail.com>
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
Link: https://patch.msgid.link/20261004-meson-gamma-v1-1-6347558e2bb3@docomonet.jp
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/meson/meson_encoder_dsi.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/meson/meson_encoder_dsi.c
+++ b/drivers/gpu/drm/meson/meson_encoder_dsi.c
@@ -66,9 +66,9 @@ static void meson_encoder_dsi_atomic_ena
 	/* ENCL clock setup is handled by CCF */
 
 	meson_venc_mipi_dsi_mode_set(priv, &crtc_state->adjusted_mode);
-	meson_encl_load_gamma(priv);
 
 	writel_relaxed(0, priv->io_base + _REG(ENCL_VIDEO_EN));
+	meson_encl_load_gamma(priv);
 
 	writel_bits_relaxed(ENCL_VIDEO_MODE_ADV_VFIFO_EN, ENCL_VIDEO_MODE_ADV_VFIFO_EN,
 			    priv->io_base + _REG(ENCL_VIDEO_MODE_ADV));


