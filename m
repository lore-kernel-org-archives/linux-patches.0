Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435315;
	b=X3mQcoAZ8BmCHEu5vG/5I5wfIXqtxwc3Hj1H+r4IYPyim/llZo4u3ys8OvXx40lUUnbe
	 C+c3/lXRDu9XCqhzqkIeC6qYnMfjK+JzuVcQyJOU7YLSawbfIdnq0tYbG40enVicJU9IU
	 WZpo8VET279Uw5LcNWBnmYIJs9QpxYq7T0OkVpcnagNiDnyxKt0DBoX7voLmIdT7uxPkG
	 qr0M9mmZaCVGZ82WTZ11yXRTSq2bIJwG2iMf/VSJS+s6A4bXtswZTAg+lHlT91lAZGElv
	 TLb2X21WYjZL3D69PeohoG56KUSdlxV9KcjFYGhvJc+rPLaNQKFHIeYll7NluPG7XrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PBtXfqysPNB/jvX+i6Jryp+6wheWEsi2NlgnYKa7Ngs=;
	b=MqNy3q3W6Ls8QrJNSHtSyBc1XXmQgp3eKj1Xr880ipsXrwUgvcHCs07pmmYKnsfqKCj0
	 U4CnWdc0zHdxSMtxYCAxxnXH/ooPUko5Qgr/JA8XuY+JIxP/Q1IZBElI5bk8F4YRqWM1N
	 w5NOM0+9gvu8TvrVpARFZEz8BlVQPR+Cn9K/h0rwRr0sjg19bnPDlcX3P/eKezv9a6v4G
	 +vK5wqg5lTCn2y0Rw7HtzeCRC4s7W8KAllrF87J4fIaJJNmoB7wlEYhToDuIUOQXK738j
	 grzDLHydoaCA4qtFyTzBVoEbt/Uv8BDSg2Qi21d28uQoxnc8BzvQvAtXAa0zSgn7dKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqujwzrt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7CF606A32E;
	Wed, 16 Dec 2026 15:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqujwzrt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14B7A1F01569;
	Wed, 16 Dec 2026 15:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435315;
	bh=PBtXfqysPNB/jvX+i6Jryp+6wheWEsi2NlgnYKa7Ngs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gqujwzrtFeCNOVVhj8SZaMB7LXOeT9v9eKhq+wS0QOhEEm4Vb6GJR6M15cKhZhppt
	 w2G7kGdpu6T6Ve0hjkMAOUIOH75OukBGsL8t1uxJ0yt/IS6uSDdjasy/IQl91tQYhk
	 sCyh82Wy1HtyaD3rxZhTlnEExH8gKiLoZig1m4IQ=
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
Subject: [PATCH 7.3 0618/1124] drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable
Date: Wed, 16 Dec 2026 15:45:59 +0100
Message-ID: <20261216145358.106456434@linuxfoundation.org>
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
@@ -143,6 +143,10 @@ static bool optc31_disable_crtc(struct t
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
@@ -142,6 +142,10 @@ static bool optc314_disable_crtc(struct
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
@@ -162,6 +162,10 @@ static bool optc35_disable_crtc(struct t
 
 	optc1_clear_optc_underflow(optc);
 
+	/* a stale frame-lock force-vsync would cut every DRR-triggered frame short on reuse */
+	REG_UPDATE(OTG_VERT_SYNC_CONTROL,
+			OTG_AUTO_FORCE_VSYNC_MODE, 0);
+
 	return true;
 }
 


