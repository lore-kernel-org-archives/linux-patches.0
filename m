Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438992;
	b=BKkqVLYwlLNItMY+DpEy0tXJ8vLjpx8ktuefZWa5ATLBZIgBUxJdtPCyTf7v8mfMHKqJ
	 G1ag+ET5v3snIDrjB6n7fLyBuD/okau+aqnxIa5kIJOYeBravLuHmdRIrjACVoBdtinkN
	 +781TOiRDiU6KMCsriGkFTl6gUtnxFE81WFALguSymXasgeHMw1trq8lmMlZ8vlbk8VM2
	 ztMllyXb9rJT3C6KSylCx+zmFhwcVyJxLP4+zclv4r1eqly/efXi+5mrJfqNxRXCpgIIj
	 Wv5vowCMqf4SZPzEMDdWGnafCMHVxCQzAa8AVE6RZHUmvil8DL1b+xLKfSRmRNvnVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fkzZ5Exnpijb+w6thM5ie3HS7CoZCp4hPOkIPrenysM=;
	b=ynUo5balokwrouwxuQOCfabdHKUtb6Pq0/0rzE+LqX+mNGj7a2OwHU9SebGjDO5tZml0
	 qrRtfR5fRg4FrK+GPOnDM9E6edDVuiPrEHCeaxPuJ5+J6oXUCAWBYsMZQC3uiChuBXTyd
	 NIb20RAMR1Gqt0zHJ/rVU/uVwQ1oRzx80hnITlCzH904gmQ/kNJb9Wab7xTtTPSuPWEjU
	 j+Cn841cf5VBWBp2Kq5xCHuy+VuKwMI1+BQmE3HDTFPOgCxE35kPREGQkH7oJvSgaINYW
	 QCFCND6utsIIcGjYDfJxCWKrKrpITrgy0Q9c+P67Dy+tLG640Awi9ltoh/T18VJ5qUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mfFhevdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3947606A321;
	Wed, 16 Dec 2026 16:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mfFhevdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439F01F01562;
	Wed, 16 Dec 2026 16:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438991;
	bh=fkzZ5Exnpijb+w6thM5ie3HS7CoZCp4hPOkIPrenysM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mfFhevdVPEqRBEkMDy8H9NRMWSJhdxzh76pab2ENH6Wq02TvhnYPxs4yQvTJ83YxY
	 QF0tmoTe3tVkw10comoxwLjuUlamkS1Abkp4yWw8xoJbKRH1iADWOewGy5FwOg4ept
	 ROMxfE9naREYvz5wG7fSzPYEzTnicsZuR3OYWPHw=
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
Subject: [PATCH 6.18 539/986] drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable
Date: Wed, 16 Dec 2026 15:46:38 +0100
Message-ID: <20261216145341.878645607@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -166,6 +166,10 @@ static bool optc35_disable_crtc(struct t
 
 	optc1_clear_optc_underflow(optc);
 
+	/* a stale frame-lock force-vsync would cut every DRR-triggered frame short on reuse */
+	REG_UPDATE(OTG_VERT_SYNC_CONTROL,
+			OTG_AUTO_FORCE_VSYNC_MODE, 0);
+
 	return true;
 }
 


