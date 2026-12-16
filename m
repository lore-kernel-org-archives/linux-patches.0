Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436526;
	b=NirrMBim2RMottYqjZ83UZqeQu8dGRIsnnxlmd2KDrgb4dfntIDcN8Rmw4h9E8/mWano
	 w87HP6+KyTNnKfKijOMCTyjqYwVUp3BOTNPfuLC0eUcvz7Qu8CejyE+rRH17VUdGAlAa2
	 3ULpM4/GoHd1hgGYW/SKYJQ2O9YpsA5ObcQfCSWogAh9qQk/7s/GPBk6kXjp7Nwnn9mUc
	 6U7difGmrTfPQdwIt/WM08BcVvomBQXBZpUy/B7p/3Xu9d2rDd82n45NIYJV37BeyqZ4j
	 lr5wkzZkM0NQ+zRW4HwZfTqTsqK2dCXyo4QroFd1vweiY0aOtTvWy0XSLqhDtY5a0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cWret6iwudS130979uXCUNi+nd2sc47gqOQ6XnX3yNQ=;
	b=vuqCige6Q9s03a6KPXY8nV5bbr9LldKyjbE/tzXBoJhwOyf1zKo7ni8hJNsAqEU/4g0c
	 23LaGEDvphsI/3NSuHx0gLNMHCtOYR7o5iCohIdl47Cjt7tTF0ZaZ1sSQ9MLHCGdiybx8
	 NEQB439HixX9kqaCysBPp5bX31NgSULdD1GxxkhByCHPfvvqM7lx26z45TAZVDL80BJCe
	 MYcgiTjrvLFdBlL0zbpFugNV5+41YO8YoaHnHYV1/XWRYOSvpVutly7N1OdClAtxFVNx6
	 6h7BpL1RF8EuR0rIGK81f0bPQpMQ6pCfVR4X4pb3dP127qxaly8OeoCnsCwDEKbAV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HbekRNva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AC8606A324;
	Wed, 16 Dec 2026 15:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HbekRNva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97ED1F00936;
	Wed, 16 Dec 2026 15:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436526;
	bh=cWret6iwudS130979uXCUNi+nd2sc47gqOQ6XnX3yNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HbekRNva7N/VwPTh1+QKWaKqGLGBVmbsQ4oFtCB8vd0DpFQLiHSo0dD/HnvKQTD89
	 nNV0Q2mQG3BBlizeXLdbcLYRdTCNSL6I9Wwqtj420tC69gCPsfdlpOBvemvu7lkLNw
	 bAwEUvL7VXlaYemCII7W6uo5HwOrhbH+Yzm7jHt0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Forain <claudioforain@gmail.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1087/1124] drm/amd/display: Disallow idle on cursor update during ISM hysteresis
Date: Wed, 16 Dec 2026 15:53:48 +0100
Message-ID: <20261216145410.051297055@linuxfoundation.org>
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

From: Claudio Forain <claudioforain@gmail.com>

[ Upstream commit 7b7139e470ec9e4d9901ba252c2e2bee22f5dbcb ]

[Why]
Idle optimizations are HW-wide, but the Idle State Manager (ISM) runs per
CRTC. With two displays, a static CRTC's ISM reaches OPTIMIZED_IDLE and
allows idle optimizations while another CRTC is receiving legacy cursor
updates, which hold no vblank reference. The cursor CRTC's ISM then sits in
HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only moves it to
HYSTERESIS_BUSY without touching idle.

Every cursor update then calls dc_stream_program_cursor_attributes(),
which exits and re-enters idle through synchronous DMUB commands. On DCNs
that set debug.exit_idle_opt_for_cursor_updates,
dc_stream_program_cursor_position() does the same, for up to four DMUB
commands per cursor update under dc_lock. On Xorg with an RX 9070 XT
(DCN401) the cursor visibly speeds up and slows down.

ISM tracing on v7.3.3 while moving the cursor: of 12675 cursor updates that
started in HYSTERESIS_WAITING, 9172 ran with idle allowed; none of the 866
that started in FULL_POWER_RUNNING did, as vblank was enabled there.

[How]
When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERESIS_WAITING to
HYSTERESIS_BUSY, disallow idle. The CRTC's hysteresis timer, re-armed on
END_CURSOR_UPDATE, allows idle again once the cursor stops. Only idle is
touched; static screen optimizations are left alone. FULL_POWER states
are not changed: no timer is pending there that would allow idle again.
The change is not DCN specific, as the cursor attributes path exits idle
on every DCN.

With this change, the same trace shows none of 22732 cursor updates
running with idle allowed, and idle is allowed again once the cursor
stops. Static desktop GPU power is unchanged (25.9 W average over 40 s,
with and without the change).

Add KUnit tests for the veto and for FULL_POWER_RUNNING leaving idle
untouched.

Fixes: 754003486c3c ("drm/amd/display: Add Idle state manager(ISM)")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6115
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/4906
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Claudio Forain <claudioforain@gmail.com>
Reviewed-by: Leo Li <sunpeng.li@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 712a9f853a44510de019e784e8ef272fabe9a46a)
Cc: stable@vger.kernel.org
[ sashal: Omitted KUnit tests because the required test infrastructure is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |   17 +++++++++++++++++
 1 file changed, 17 insertions(+)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
@@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_event dm_ism_d
 			mod_delayed_work(system_dfl_wq, &ism->delayed_work,
 					 nsecs_to_jiffies(delay_ns));
 		break;
+	case DM_ISM_STATE_HYSTERESIS_BUSY:
+		/*
+		 * Idle optimizations are HW-wide, so another CRTC's ISM may have
+		 * allowed them while this CRTC was still in hysteresis. Every
+		 * cursor update would then exit and re-enter idle through DMUB.
+		 * Disallow idle when a cursor update starts here; this CRTC's
+		 * hysteresis timer, re-armed on END_CURSOR_UPDATE, allows it
+		 * again once the cursor stops. Only idle is touched, not static
+		 * screen optimizations.
+		 */
+		if (ism->previous_state == DM_ISM_STATE_HYSTERESIS_WAITING) {
+			struct amdgpu_crtc *acrtc = ism_to_amdgpu_crtc(ism);
+			struct dc *dc = drm_to_adev(acrtc->base.dev)->dm.dc;
+
+			dc_allow_idle_optimizations(dc, false);
+		}
+		break;
 	case DM_ISM_STATE_OPTIMIZED_IDLE:
 		sso_delay_ns = dm_ism_get_sso_delay(ism, acrtc_state->stream);
 		if (sso_delay_ns > 0) {


