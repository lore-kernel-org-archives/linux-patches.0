Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868903;
	b=nnVM//B/JxBTd3XGHSg3gpcG46LNalXEuxQe/lLEfHWVCb4Jd4x9LwVnsF2Xl3pEDW2L
	 NXErPOTpcNSk3jpJe7pVR2EbKm+NlvUiUMJ1XL4RcOflb8ZgaOjQOSrrE23CBc9ufUV6r
	 3WbjeRxKr4iHQ8jRX4I4AwfDQ+ZsbmqN+CaRfui7mUxV7He1+5DM1i0J9ttQw1eDqwBe8
	 Uir1e5ZO8JH32Lk8+HE/ZlkRWztno9jZxx+nFrcDePWGiceVsTueuWOOA8no0MSy2a3+t
	 LuOtFvoKzfw9HVgzYkLQo5ayNpQLwlh9gp3fQ7Novn6Ze1dl4cTfyAMPTdF91bh+n9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AbHnwgDjt2A7rmaKIWGSl0Y8CTIKP16gxRE7iQVAA/s=;
	b=qvikw6wMBEod7fhgDoGE3XvHRXNooXMLSZeM0fEgc3uARnb4wnz7KdMpnyp4nvDLbXaH
	 cQ/BIApKk4JSnBiz+4VZx5BECzTwuYxagUhPCfaOWe3laVNlPNowO9VdLgyvh5lydamVJ
	 8I/sPUUtQBWi+rT+gmvvPmzTpJP1mTY9YSbcuJw0UrrU5FHC6DP1uUfscjsh9mihF7nO0
	 TwQcDeXA/zDQCkuiFBbyJGqI2Oe0tliDuvf4lxGZdnD/TQzOmJgVbhxzA6ih++BMu4/HH
	 Nh2OGjWG8toozdtf9Z4iPu4XmhRaIEuI+4NcJlfacpVsBRgRgLmFDGUG6quh2ABXgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BqIFKsUL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20F6606A31A;
	Mon, 21 Dec 2026 16:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BqIFKsUL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1676C1F000DA;
	Mon, 21 Dec 2026 16:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868903;
	bh=AbHnwgDjt2A7rmaKIWGSl0Y8CTIKP16gxRE7iQVAA/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BqIFKsULN1s7+PRZ1qhi7GTyG5pa2lAEyoKGWST15LK6v60GaaRCUssAeP8rzFL5B
	 KI2HH0s3kWZ0p7SXDKyItgtBdTqe8Cd0zlWLWZnOD6vZbzuqtWGH3vGirwan1KHjyh
	 brcTNcs2W0tZZuKSNlKffGJzgozrRyzBJUnjIvBY=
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
Subject: [PATCH 7.3 184/359] drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()
Date: Mon, 21 Dec 2026 16:51:24 +0100
Message-ID: <20261221155110.350396051@linuxfoundation.org>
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

commit c160f95c134d6919728229aa97a485746a6e1a19 upstream.

[why]
increase_dsc_bpp() counts the time slots in use with a truncated PBN
per slot and subtracts them from a hard-coded 63. DRM rounds against
the exact fractional divider, and a 128b/132b link has 64 slots, so on
a full or nearly full link the free count goes negative. The stream
PBN is then reduced below the policy minimum, dc_dsc_compute_config()
fails, and the stream is programmed with DSC enabled at 0 bits per
pixel.

[how]
Count the slots with the rounding drm_dp_atomic_find_time_slots() uses
and take the total from mst_state->total_avail_slots.

Found by CodeQL (CERT-C INT31-C).

Fixes: 41724ea273cd ("drm/amd/display: Add DP 2.0 MST DM Support")
Fixes: 12cdfb61b32a ("drm/amd/display: Fix pbn_div Calculation Error")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2f441a825dd0b19f8dfc3a250178074028578b21)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1085,10 +1085,12 @@ static int increase_dsc_bpp(struct drm_a
 		link_timeslots_used = 0;
 
 		for (i = 0; i < count; i++)
-			link_timeslots_used += DIV_ROUND_UP(vars[i + k].pbn, dfixed_trunc(mst_state->pbn_div));
+			link_timeslots_used += DIV_ROUND_UP(dfixed_const(vars[i + k].pbn),
+							    mst_state->pbn_div.full);
 
 		fair_pbn_alloc =
-			(63 - link_timeslots_used) / remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
+			(mst_state->total_avail_slots - link_timeslots_used) /
+			remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
 
 		if (initial_slack[next_index] > fair_pbn_alloc) {
 			vars[next_index].pbn += fair_pbn_alloc;


