Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868901;
	b=eD69/FRRhmLO/Z93QqDMkDJbtLLFt115y6tCYt8VJAVxiAXP0/+kyec8nA1b1DkMLGs6
	 7Gv6NB6mVTtXbqZIk8bXGBSozQSel/aWxTjg9lLKzQnrJFiTDI5ur8+JurcGAPn4Imyeq
	 YFomcTpVw/JXCTFEe4j9qFQyks5Z8vTqUtcSO17PO9lzUOggRHwomMA01eWbN2Yk6jdPW
	 xEV8IzwTNcXyC5NzD4j5GB5Ww84sx6KIjpvrQQwMZA1tD/fBrua3mH2a7OJ+n7loVbXNK
	 wTuuLyC0Blfk9VJJMfH1ztg6Eemq5Q/dbOJtZZSGTjhQ/zWZgyRRPZ6JT6P1ajFQ9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SZMpmOauargowY7gj4KbHclI/Y18WBAwCVFQROW8lIE=;
	b=0sRh5qPRiVkA4MBbnklbt2lO6CStkuMpvf4qUkdbxy9ZdJ0UKUgOxxlnR+CxKezGLLKy
	 BzNKYITEl5O1yK6/nJFHCJf48zeOSU+tIWhIhCKy0c15T6t9aCInK3/AUSG1a6HXi/GQ9
	 RdGnN4aUW7G4STu0mC1eME8FCPVdaaw/7pGdxDDdrLmoJxriJ0PayqEKTF9HLqwVjemtg
	 gn9z0+t8PWsQAg5j9zzF2Fe+tlNHZhkSjgTytHDmP8Rkz0LO/jwUsSCa2Oe+tgR6Ok1rT
	 XmJbckWynM6xOVhWZWZ/yWj6IrYAMsS+s4oWSJwvAPo/v/kvPPpztabUQH8d4SNQKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CYZkcIpG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABBB606A31A;
	Mon, 21 Dec 2026 16:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CYZkcIpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C6B1F000D9;
	Mon, 21 Dec 2026 16:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868901;
	bh=SZMpmOauargowY7gj4KbHclI/Y18WBAwCVFQROW8lIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CYZkcIpGKbXEnvtWT05bLC8un5WY+M79JxPZvqzkGvrjdt4RG+Iao+kGWSzHgefpg
	 vyUAHTYddB1wVz/c1ETs9oxKsz1DPj2LHBsFM55dYzYmsDZ3cbhw8HjxyBHgbuYqKM
	 Ans3ivxAG6zZKXrQ73XFEIOV3yelib+Agj6Ik67Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ray Wu <ray.wu@amd.com>,
	Tom Chung <chiahsuan.chung@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 183/359] drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
Date: Mon, 21 Dec 2026 16:51:23 +0100
Message-ID: <20261221155110.326252572@linuxfoundation.org>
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

From: Tom Chung <chiahsuan.chung@amd.com>

commit 2e0648021cf937bdcf62a3f3b1b62fbbfabef8cd upstream.

[why]
build_frl_mst_dsc_params() computes the DSC bandwidth range as
(bpp_x16 * pix_clk_100hz + 159) / 160 in 32 bits. The product wraps
for pixel clocks above about 1.68 GHz, so 8K60 RGB behind an HDMI 2.1
FRL PCON gets a max_kbps far below the real bandwidth, and the MST DSC
fairness loop can allocate time slots for that value.

[how]
Do the multiplication in 64 bits with DIV_ROUND_UP_ULL(), which rounds
the same way.

Found by CodeQL (CERT-C INT30-C).

Fixes: 5c9b8b27a883 ("drm/amd/display: Tie FRL support into amdgpu_dm")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit d8ef5e689f38cc68b45ea428b4d2d4a0b03723fe)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1282,14 +1282,20 @@ static void build_frl_mst_dsc_params(str
 			// with all supported bpp within the range limit
 			params->bw_range.max_target_bpp_x16 = min(stream->timing.dsc_cfg.bits_per_pixel, dsc_policy->max_target_bpp * 16);
 			params->bw_range.min_target_bpp_x16 = min_bpp_x16;
-			params->bw_range.max_kbps = (params->bw_range.max_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
-			params->bw_range.min_kbps = (params->bw_range.min_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
+			params->bw_range.max_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.max_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
+			params->bw_range.min_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.min_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
 		} else if (!stream->sink->dsc_caps.dsc_dec_caps.is_vic_all_bpp &&
 				min_bpp_x16 <= stream->timing.dsc_cfg.bits_per_pixel &&
 				max_bpp_x16 >= stream->timing.dsc_cfg.bits_per_pixel) {
 			// with selected bpp only within the range limit
 			params->bw_range.max_target_bpp_x16 = stream->timing.dsc_cfg.bits_per_pixel;
-			params->bw_range.max_kbps = (params->bw_range.max_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
+			params->bw_range.max_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.max_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
 			params->bw_range.min_target_bpp_x16 = params->bw_range.max_target_bpp_x16;
 			params->bw_range.min_kbps = params->bw_range.max_kbps;
 		}


