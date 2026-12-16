Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436523;
	b=3V/6VJYn3JZH4kD41SNznclTjVD0ClHIXKkFakqD1PKjlcdGgeHY3BeSDgSnxAz4EG+T
	 /MEj7zla8bv17N6cUyR8h0M0tZDdbz3jrgSD8HL8JHgFmp4otABGSjMoi0ryKokhLp3jk
	 egw5ai8YHm9iHLJJr4GbjS/CxiH15UdMKvx5Pox8xIhPJ+pOQmqF960G7SG6E2PCqJbOj
	 bnI+H7JxVlS9+7DSwFnpe51sZc8Z6eC/Q8rin2td6mt7tfgMNBH85hd4Qj/QD7qAmv6+w
	 YX+RbcPDydVSm8sVkhLLCuKmA7OPVDTNX2v2Vw4vb+EMz7xUiG9e+jM9Jrfq2+XNgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YaM0QtqlBvuU6zWYCaVnpakY3hiy6we/yqGChqCqk0g=;
	b=OUgpUR2QPHhXAWASye7pnfxX2DEE+SDWfy++5HvnBMZ30i92p2pYsUcavgxu9gZ1hC9M
	 aZy+2bxFciseg0N7/xrJiCrHkWe1SjoVcup36F24v6k2pgrXuKlLbvgIzM0yFDA5zk8JQ
	 Ho6qpSX9OFCRwLkb9BiHv92DLTkKA3IFXzFDTodc606xmmSqDFXpgoPXvWo9eY4qRDCU1
	 Tnto2PZ/NzOoAt48D8jUdrFQkU+6T9UFiW6Cur6fkP1RexfNRMtChEjJakwkcQVIbd+MO
	 okqQJ0FaJVkhrojEB3snvh/mYXBSIyY2o2VCai2WxNF6pPMUS0WKXkvPuC40WZYLKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bsYg/ZMq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B36606A326;
	Wed, 16 Dec 2026 15:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bsYg/ZMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B981F00936;
	Wed, 16 Dec 2026 15:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436523;
	bh=YaM0QtqlBvuU6zWYCaVnpakY3hiy6we/yqGChqCqk0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bsYg/ZMqxZnD3BXVb966RPNGMOXdMMw0u43HVRoZejcn/o/6/8g6xTesBOwXPpb0g
	 4hKgXfzWxFq3vQXigFx5xGj1WL1ccb3wXJqTiNMLPDycLSWKASXzBmXrrRIZYTRaRl
	 rh1HOo0jN6QcoUKi6OeyJ3uTJAAPO0h98oasCT4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Leon Huang <leon.huang1@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Harry VanZyllDeJong <hvanzyll@amd.com>,
	James Lin <pinglei.lin@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1086/1124] drm/amd/display: Honor the Replay stream regeneration wait event
Date: Wed, 16 Dec 2026 15:53:47 +0100
Message-ID: <20261216145410.023992752@linuxfoundation.org>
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

From: Harry VanZyllDeJong <hvanzyll@amd.com>

[ Upstream commit bdad2ec8a2cec24dd4c5ece8257c0bfcbb67f8b2 ]

[Why]
The shared FreeSync Replay inactive mask omits the stream regeneration
wait event. Replay can become eligible before the regeneration wait
period expires after stream enable.

[How]
Include the regeneration wait in the inactive mask. Exercise the
public event API to verify nominal coasting while waiting and
restoration of static-screen coasting after the event clears.

Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Leon Huang <leon.huang1@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Harry VanZyllDeJong <hvanzyll@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit db4fc9cdb52e678dea1c07676f16e3b6fa8a865a)
Cc: stable@vger.kernel.org
[ sashal: Added the missing replay_event_waiting_stream_regen enum entry with value 0x10000000. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/modules/inc/mod_power.h      |    1 +
 drivers/gpu/drm/amd/display/modules/power/power_replay.c |    1 +
 2 files changed, 2 insertions(+)

--- a/drivers/gpu/drm/amd/display/modules/inc/mod_power.h
+++ b/drivers/gpu/drm/amd/display/modules/inc/mod_power.h
@@ -174,6 +174,7 @@ enum replay_event {
 	replay_event_os_request_force_ffu = 0x2000000,
 	replay_event_os_override_hold = 0x4000000,
 	replay_event_crc_window_active = 0x8000000,
+	replay_event_waiting_stream_regen = 0x10000000,
 };
 
 enum replay_enable_option {
--- a/drivers/gpu/drm/amd/display/modules/power/power_replay.c
+++ b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
@@ -232,6 +232,7 @@ static bool mod_power_update_replay_acti
 			replay_event_sleep_resume |
 			replay_event_disable_in_AC |
 			replay_event_disable_replay_while_detect_display |
+			replay_event_waiting_stream_regen |
 			replay_event_infopacket |
 			replay_event_crc_window_active))
 		return false;


