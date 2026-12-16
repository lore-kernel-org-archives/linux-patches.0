Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441615;
	b=22JxChGHyVvwL+Teih33qM4lrv3iUoA9BZk0/l5xSUGRE7s4F+p5ASHDV9tQ4VX5yDOG
	 9a5EfzL3lAfUSAQ9UxCTXcLXPtdZAJDajhnYFp92Yqnw1eSfHrzChpDCp+XKPPmHVNzVN
	 AUmfWg0EOLtCW/KSLrXCRFCN3oorORVY+xdN0mGAchnsfKJv1XGtPBVlUdHn/7mNRIgMG
	 J0XU2de3F07BQbMqf+UKb2LVE1W7JABSvg+Y0aLBBRbeQreEiO9/x3n5r13Su3svm7Wh3
	 xhd7QRt1CUd/Tl1Ygp21n232L+74DYEqauWS/ahWl+ozaf+PBHjVo7OChtu7rPnIWEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Zt46b+/Tm19Y3M5T7+e8zzyXU+SfBkjVuSY7yl05CM=;
	b=DHiGEmEZI2lsMhCsqepWPbgGAyrA18jU64GIgx8l2VqIIyuKbJArj79KCiohyKOSyjF6
	 e08DqEcrlyj7HF8f+rxbTxjbFKIWHcsfG2HNs3nQEsUfnjEXBUFzMMG82w6BCP8HFeZhC
	 HUd4oogut25OTy6T0Fm9pzKUFlLNmjyvIVPlzK4PNcwJBsslipm5yJR5KrMl2iC9hCcii
	 VNR8k0RW8bNxaGLDsmh9plB4evSd4fT856WlaPxtOTSNNrTqqNmG0enCiK+jzxKASi2zE
	 PiJQ0kIgLol1aZN5CiCwIicCE4N40ukQyhsMhFPHeew5AU9UYZUaBT7Jqh/FaUTHC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bep2GRPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03CF606A31D;
	Wed, 16 Dec 2026 17:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bep2GRPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7811F00936;
	Wed, 16 Dec 2026 17:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441615;
	bh=4Zt46b+/Tm19Y3M5T7+e8zzyXU+SfBkjVuSY7yl05CM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bep2GRPa5FxGw1XzxrFkjtYkFkKaV9PxwProE6fpTf+CnXXcN4CAHX2hhPx3IKhFr
	 1Hf3a1nRLxabxUdu6nsQ+c0Ki6Ex3uLnMy9sR49e/3izEIXZCU+zCVYdLix0R84Y//
	 utI9aQdU8ahZHrNn4JdrY4H3OnUc9Lxk4GjNvPsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Aric Cyr <aric.cyr@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Michael Strauss <michael.strauss@amd.com>,
	James Lin <pinglei.lin@amd.com>
Subject: [PATCH 6.12 487/747] drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable
Date: Wed, 16 Dec 2026 15:49:17 +0100
Message-ID: <20261216145319.135466724@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Michael Strauss <michael.strauss@amd.com>

commit e821744927c984a9dba75c1d78e959ff8374295c upstream.

[WHY]
A frame-lock reset trigger sets OTG_AUTO_FORCE_VSYNC_MODE. If the bit is
not cleared when the OTG is released, the OTG keeps forcing vsync on
every trigger event.

When a display stream later reuses that OTG with DRR enabled, each DRR
manual trigger forces an early vsync and cuts the frame short. The
display then runs above its programmed refresh rate and underflows,
leaving the external monitor with no signal.

[HOW]
Clear OTG_AUTO_FORCE_VSYNC_MODE in the DCN31/314/35 disable_crtc so a
released OTG is left clean.

Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Aric Cyr <aric.cyr@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Michael Strauss <michael.strauss@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 87bd02dc5b98e57fa305081680382c8c3a8ecaf7)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c   |    4 ++++
 drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c |    4 ++++
 drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c   |    4 ++++
 3 files changed, 12 insertions(+)

--- a/drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c
@@ -147,6 +147,10 @@ static bool optc31_disable_crtc(struct t
 			1, 100000);
 	optc1_clear_optc_underflow(optc);
 
+	/* a stale frame-lock force-vsync would cut every DRR-triggered frame short on reuse */
+	REG_UPDATE(OTG_VERT_SYNC_CONTROL,
+			OTG_AUTO_FORCE_VSYNC_MODE, 0);
+
 	return true;
 }
 /*
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c
@@ -146,6 +146,10 @@ static bool optc314_disable_crtc(struct
 			OTG_BUSY, 0,
 			1, 100000);
 
+	/* a stale frame-lock force-vsync would cut every DRR-triggered frame short on reuse */
+	REG_UPDATE(OTG_VERT_SYNC_CONTROL,
+			OTG_AUTO_FORCE_VSYNC_MODE, 0);
+
 	return true;
 }
 
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c
@@ -164,6 +164,10 @@ static bool optc35_disable_crtc(struct t
 			1, 100000);
 	optc1_clear_optc_underflow(optc);
 
+	/* a stale frame-lock force-vsync would cut every DRR-triggered frame short on reuse */
+	REG_UPDATE(OTG_VERT_SYNC_CONTROL,
+			OTG_AUTO_FORCE_VSYNC_MODE, 0);
+
 	return true;
 }
 


