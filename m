Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435318;
	b=rXt2X1n4HZQ8GZ8lAE6XAyRngentxvZLB63YX1Hc6dcjDB7NuZtYlcH49vPI3c2JsOMU
	 MSNoRGdZ/kGN8pFi4T8th+2/V6v2a6uMfZq9HmoHkX7AopgkY3ugZ+5tHNWUZDXAYi0a6
	 sGWDzPEw4Gd9SLU5uDPOqYPbM0XBk35KMcbftR2HACkCmFMdAfm/JjMdUQ9cDUMdG1/BN
	 PtnEHcNS+r6zXxYnR8ZieEVs92YlnEuBouJqH7XXyxgnqThplReslJR/KByL91MBRaHGc
	 Z9Ej4RRbkZXyP94nFRmeU8MxBa5WFA8d48YyycBHMF1IKhhxbhXXpWQEhNjunnbsHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk7wxaXODIEXp1twn++2n97IGK+S0zrv85hVdKq0IoU=;
	b=S/KWCeHn9V/SWwl6CTDdIxY3bDDaDLNieP099ReJV7JitT/r0aSOy9Y0lIK+1mRg/8c8
	 HcwV5Rby0b7w0fMFLfn5nGgDzSL28e5UtpnfCNedmjpoXGab4JFDlcyI3LuOLahQhU0ll
	 HO8ZpaNyKOTseL4xzQBw0oe8yktZbU7dIQJUcC2KLX6qOBkETrpQWNkS+W+Aac52cnmgQ
	 2gn9xFe24lBHDaSpgVIF4+Q4tL2FLtwnfT+TW7e8GokOBlqcZvnVRTwr7sqXiHLNzKBu/
	 vPtcmon9qE+EPEveXjZ1cHaFr6uri/2ANG+/Pt3EhJO+dDHRPeDKKbbDN3om1AYkX5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LGCpUc//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AAF606A31D;
	Wed, 16 Dec 2026 15:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LGCpUc//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F891F01562;
	Wed, 16 Dec 2026 15:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435318;
	bh=kk7wxaXODIEXp1twn++2n97IGK+S0zrv85hVdKq0IoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LGCpUc//bZ3YecIUxJAAbGqQkqaq2j1nUuyKGlSdovO1gH5uDoQrXsNuHBRsVn3iC
	 LMs2Svq1pa34Tdc6bYF9lY2RlbQmExYIx6L1ahCNO2d48IbxznOTi+DFPqDyuXqIoQ
	 cXIde6aOfyIe6lpzgfNPNUAGVWDkK6Pa91yibP+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	James Lin <pinglei.lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0619/1124] drm/amd/display: Fix DCE crossbar for RGBA8888 surface format
Date: Wed, 16 Dec 2026 15:46:00 +0100
Message-ID: <20261216145358.131966794@linuxfoundation.org>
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

From: Harry Wentland <harry.wentland@amd.com>

commit 3024a6cb596a5ee5303d8516af8a13260b4a412a upstream.

[why]
DCE unpacks all 32bpp graphics formats as ARGB and has no native
alpha-in-LSB encoding. Channel reordering is done only through the
GRPH_SWAP_CNTL crossbar, which programmed just the red and blue
selects. RGBA8888 was therefore scanned out with alpha in the MSB.

[how]
- Program all four GRPH_SWAP_CNTL crossbar selects (red, green, blue,
  alpha) in program_grph_pixel_format().
- Keep the existing R/B swap for ABGR formats.
- Add RGBA8888 with the mapping R<-A, G<-R, B<-G, A<-B.
- Add the GRPH_GREEN_CROSSBAR and GRPH_ALPHA_CROSSBAR fields to the
  DCP register mask and field lists.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5339
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit e7ea5fde5017045794a3c91ccc7514605adb2a4a)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c |   41 ++++++++++++++-------
 drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h |    6 +++
 2 files changed, 34 insertions(+), 13 deletions(-)

--- a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
@@ -558,25 +558,40 @@ static void program_grph_pixel_format(
 	struct dce_mem_input *dce_mi,
 	enum surface_pixel_format format)
 {
-	uint32_t red_xbar = 0, blue_xbar = 0; /* no swap */
+	/* Crossbar per output channel: 0 R, 1 G, 2 B, 3 A source (see
+	 * DCP_GRPH_*_CROSSBAR in the enum headers). DCE unpacks all 32bpp
+	 * as ARGB, so alpha-in-LSB layouts are reordered via the crossbar.
+	 */
+	uint32_t red_xbar = 0, green_xbar = 0, blue_xbar = 0, alpha_xbar = 0;
 	uint32_t grph_depth = 0, grph_format = 0;
 	uint32_t sign = 0, floating = 0;
 
-	if (format == SURFACE_PIXEL_FORMAT_GRPH_ABGR8888 ||
-			/*todo: doesn't look like we handle BGRA here,
-			 *  should problem swap endian*/
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010 ||
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010_XR_BIAS ||
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616 ||
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F) {
-		/* ABGR formats */
-		red_xbar = 2;
-		blue_xbar = 2;
+	switch (format) {
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR8888:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010_XR_BIAS:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
+		/* ABGR: swap R and B */
+		red_xbar = 2;  /* R from B */
+		blue_xbar = 2; /* B from R */
+		break;
+	case SURFACE_PIXEL_FORMAT_GRPH_RGBA8888:
+		/* rotate ARGB -> RGBA */
+		red_xbar = 3;   /* R from A */
+		green_xbar = 3; /* G from R */
+		blue_xbar = 3;  /* B from G */
+		alpha_xbar = 3; /* A from B */
+		break;
+	default:
+		break;
 	}
 
-	REG_SET_2(GRPH_SWAP_CNTL, 0,
+	REG_SET_4(GRPH_SWAP_CNTL, 0,
 			GRPH_RED_CROSSBAR, red_xbar,
-			GRPH_BLUE_CROSSBAR, blue_xbar);
+			GRPH_GREEN_CROSSBAR, green_xbar,
+			GRPH_BLUE_CROSSBAR, blue_xbar,
+			GRPH_ALPHA_CROSSBAR, alpha_xbar);
 
 	switch (format) {
 	case SURFACE_PIXEL_FORMAT_GRPH_PALETA_256_COLORS:
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h
@@ -189,7 +189,9 @@ struct dce_mem_input_registers {
 	SFB(blk, GRPH_PITCH, GRPH_PITCH, mask_sh),\
 	SFB(blk, HW_ROTATION, GRPH_ROTATION_ANGLE, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_RED_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_GREEN_CROSSBAR, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_BLUE_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_ALPHA_CROSSBAR, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_SELECT, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_R_SIGN, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_G_SIGN, mask_sh),\
@@ -213,7 +215,9 @@ struct dce_mem_input_registers {
 	SFB(blk, GRPH_Y_END, GRPH_Y_END, mask_sh),\
 	SFB(blk, GRPH_PITCH, GRPH_PITCH, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_RED_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_GREEN_CROSSBAR, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_BLUE_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_ALPHA_CROSSBAR, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_SELECT, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_R_SIGN, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_G_SIGN, mask_sh),\
@@ -344,7 +348,9 @@ struct dce_mem_input_registers {
 	type GRPH_PITCH; \
 	type GRPH_ROTATION_ANGLE; \
 	type GRPH_RED_CROSSBAR; \
+	type GRPH_GREEN_CROSSBAR; \
 	type GRPH_BLUE_CROSSBAR; \
+	type GRPH_ALPHA_CROSSBAR; \
 	type GRPH_PRESCALE_SELECT; \
 	type GRPH_PRESCALE_R_SIGN; \
 	type GRPH_PRESCALE_G_SIGN; \


