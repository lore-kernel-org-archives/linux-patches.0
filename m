Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384247;
	b=VuAA5wk5TrIf9FkfuUT2IbajSgZBJuHKIoVbpVuqCosTjlxqvDhysuF0DkfiKSTxHTPe
	 k+DCaOvGCtBeHWgILrnqLL3Oj7poSMS77b0uhW2oOtJqAevaJ4zo25vWQu6KRABAIRn2C
	 bv8yowcPERG9sHY8FoHzXKKjExlGWPt8BZ6r3kFRePVHRh1JRzrNsfCy7tV7mO/vGfIAy
	 Tp//FekA5jlddrKj218ildBv+rXZp/UGHQroUgas7tiKvo6bzH6AOZqc6bHU8a9t1GYEI
	 Gpz5Zvz9jC10Or+B6PTuu9zjCMFQp0Mqg6JbRTBCOCQV28b6tNQnjavpHpxxs+J6mzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ZrvotM3ViOSrY4To1vRO9WMc33IByFHkAjGfIdEfhM=;
	b=hxEURCGNmdv3Mf2kqX/63z0oUoBu5lKOCtAP+Od4aQDvdCP9esp+TvGMLPSD6tWDRqYD
	 YpXUyJU2Ul7MdMgbwELiG9BrGUQ7IJ4/FMLfcZ9hMRZlAhRZd3NA25M+2ubTi2Ye1KjoQ
	 7NiO3Yh51wNUMeGQunYnxx7I1ZddVLEj2g0CGnrQXlWsPDJ2jHQhHsguI32DHK2MZfRow
	 +axIBumi/eENUiTegcDoLRHUUKcwYxmVot+XbdErulnaVkrmadHpXHLrdqSvFaMMElunH
	 yUZP0AR17zoaN6+oe/3ZYgaua1TneY9rkmX3b+mLfm33DtSWR0/Vbw9fGZaoYhKb57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I74BzNj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A52A606A32D;
	Fri,  4 Dec 2026 11:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I74BzNj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993FC1F000C2;
	Fri,  4 Dec 2026 11:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384247;
	bh=9ZrvotM3ViOSrY4To1vRO9WMc33IByFHkAjGfIdEfhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I74BzNj8dI6R6NcnrDo5ZFHT/8yPnkuWt2ZZN1dZ72VRDcsGANBJ+TnXGI458goan
	 G9YY1GQOp5k2kZ6CmT1nMNYkdx8o5GoaQ3I5ZduN8GFI+AA5VRI0rbpycjg3ZmJre0
	 Wtb7EEnOJHeSpxWGk1OOKXvvPrAknA4JjJpRCRzo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Harry Wentland <harry.wentland@amd.com>,
	Cooper Morgan <ext-github@cwooper.dev>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 550/555] drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets
Date: Fri,  4 Dec 2026 19:09:53 +0900
Message-ID: <20261204100629.499374730@linuxfoundation.org>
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

From: Cooper Morgan <ext-github@cwooper.dev>

commit 76850a457474a629dc0ceffaafb3aed78ff5f469 upstream.

The v1 and v2 FreeSync infopackets carry the minimum and maximum
refresh rate in one byte each, and build_vrr_infopacket_data_v1() casts
the rate in Hz to unsigned char. On a sink whose range goes above
255 Hz the value wraps: a 320 Hz mode is advertised as a 64 Hz maximum.

Sinks that treat the field as authoritative misbehave once the wrapped
value lands inside their range. An MSI MAG 271QPX32 (48-320 Hz) over
native DP looks like a ~720p image upscaled to the full screen at 320 Hz
and runs its self-test pattern at 305-315 Hz, while 300 Hz (wrapping to
44 Hz, below its minimum) is fine. Capping the EDID range at 255 Hz, so
the packet says 255, gives a correct picture at 320 Hz.

Saturate the fields at 255 Hz instead of wrapping.

Capping v1 at 255 as a fallback was suggested by oystersuki in the linked
issue.

Fixes: 98e6436d3af5 ("drm/amd/display: Refactor FreeSync module")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5988
Reviewed-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: Cooper Morgan <ext-github@cwooper.dev>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 8f91c13d9a14085216725f60b55546fce5c2dd19)
Cc: stable@vger.kernel.org
(cherry picked from commit 76850a457474a629dc0ceffaafb3aed78ff5f469)
[ Cooper: Dropped the KUnit test hunks, since 6.12.y has no
  amdgpu_dm_freesync_test.c. In freesync.c, resolved a context conflict:
  6.12.y still has mod_freesync_get_vmin_vmax() and
  mod_freesync_get_v_position() above build_vrr_infopacket_data_v1(), so
  the new helper goes after them. The code change is unchanged. ]
Signed-off-by: Cooper Morgan <ext-github@cwooper.dev>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../gpu/drm/amd/display/modules/freesync/freesync.c  | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
index ab62a76d48cf7..aad1959f3f1d7 100644
--- a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
+++ b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
@@ -575,6 +575,12 @@ bool mod_freesync_get_v_position(struct mod_freesync *mod_freesync,
 	return false;
 }
 
+/* v1/v2 packets hold each rate in one byte; saturate instead of wrapping. */
+static unsigned char vrr_refresh_hz_u8(unsigned int refresh_in_uhz)
+{
+	return min((refresh_in_uhz + 500000) / 1000000, 255U);
+}
+
 static void build_vrr_infopacket_data_v1(const struct mod_vrr_params *vrr,
 		struct dc_info_packet *infopacket,
 		bool freesync_on_desktop)
@@ -618,15 +624,15 @@ static void build_vrr_infopacket_data_v1(const struct mod_vrr_params *vrr,
 	/* PB7 = FreeSync Minimum refresh rate (Hz) */
 	if (vrr->state == VRR_STATE_ACTIVE_VARIABLE ||
 			vrr->state == VRR_STATE_ACTIVE_FIXED) {
-		infopacket->sb[7] = (unsigned char)((vrr->min_refresh_in_uhz + 500000) / 1000000);
+		infopacket->sb[7] = vrr_refresh_hz_u8(vrr->min_refresh_in_uhz);
 	} else {
-		infopacket->sb[7] = (unsigned char)((vrr->max_refresh_in_uhz + 500000) / 1000000);
+		infopacket->sb[7] = vrr_refresh_hz_u8(vrr->max_refresh_in_uhz);
 	}
 
 	/* PB8 = FreeSync Maximum refresh rate (Hz)
 	 * Note: We should never go above the field rate of the mode timing set.
 	 */
-	infopacket->sb[8] = (unsigned char)((vrr->max_refresh_in_uhz + 500000) / 1000000);
+	infopacket->sb[8] = vrr_refresh_hz_u8(vrr->max_refresh_in_uhz);
 }
 
 static void build_vrr_infopacket_data_v3(const struct mod_vrr_params *vrr,
-- 
2.53.0



