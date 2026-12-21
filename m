Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869805;
	b=HpRlz7hsoUrJ03+pGRrozYN5zp3HvhdsyNwQl6uRYGu+jWQfep0ozcKKuKff36+qLXob
	 RctCo0rS224JO55Q8HgV1vjCeLtBQdy07BLE48Gxx0gPsBuepQvPB69dGvTvgKF2Vl111
	 CGOvNaUItEg0t/WTtnEMCpgK/O2FMIHm2pxm9wMuZC/xGe1juSY0mp90bCc5s6r9ykcdQ
	 k4UU6EHLg8iBV4kV9hjdA0p3EUXZe7TBLZkJNLBLZRBZc9htmZ5Wg2c9GVw5Fkkf0EHTZ
	 BHd/kKlEMzU3EBk9b0Q62F36AXUcXVBNeTQjZfsdagzBsanEJykyPTiIB71hUSs8NMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=obp06YCvbldMhSZyTX3dBw4jvuQHpLTFEAPL/EhAjiU=;
	b=aKPrPtp6pxxPafq6y3t+w3n+y8Qw+rEEqMxswovIQTjt0tplaoVTcP808Abxe/EF2g9C
	 wwI3THqdpX43aXBkzUpeN0usK9HAEo1Go8ZWM802HAvjNHVMGAZ4A+bQ3g6g3wymtnWcI
	 WLhN55ZO/8uciLUGhGm+9S+tgiD3m3KUfgR/tbb5AY7okq1a7a+oEFpmfzutqGijR6enj
	 EZGkZkTypvlxNsKwHGFRldV8yVeX38/yhCjux3YJ2b+sx0e1TNYWgEmrbqNedzCpodAje
	 2YoZnzXz6uudGGfvCAAMUCnk1Cdc6GV4OvxcPfPWNuX4CYpbPpgfbL5hWVbW+P685xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="M2o/MjSg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D9B606A334;
	Mon, 21 Dec 2026 16:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M2o/MjSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0BA1F000DA;
	Mon, 21 Dec 2026 16:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869805;
	bh=obp06YCvbldMhSZyTX3dBw4jvuQHpLTFEAPL/EhAjiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M2o/MjSgLAV9/LAzamBWQX255JTQ/xsJo0VtQPa5d1DWr07MuKFBTMJx/zFMb9pAY
	 2Nap6xnf6AQlE0+gcE88Pv1s20EgVUS5fX9nPmfj8yhVaMVGimdDgH1k7CHovnRHXE
	 jensuHllSMNd2J4RHdKDjT2CJDJGXGeJCB8E7ScY=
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
Subject: [PATCH 6.18 184/336] drm/amd/display: Give an unallocated MST payload no old time slots
Date: Mon, 21 Dec 2026 16:52:05 +0100
Message-ID: <20261221155107.613467106@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Tom Chung <chiahsuan.chung@amd.com>

commit ef5aea4d0185cc8ebb36613d4f28f6f36718cbb5 upstream.

[why]
dm_helpers_construct_old_payload() stores the payload start slot in a
u8. A payload that was never added still has vc_start_slot == -1,
which becomes 255, so the rebuilt time_slots wraps to
next_start_slot + 1. drm_dp_remove_payload_part2() then subtracts that
from mgr->next_start_slot and from every other payload's start slot,
corrupting the slot accounting. This happens when a stream whose
payload was never added is removed.

[how]
Give such a payload zero time slots and zero PBN. Payloads with a
valid start slot are unchanged.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 58311a526609637379ea8818e5e427cd7121f668)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -263,6 +263,12 @@ static void dm_helpers_construct_old_pay
 
 	*old_payload = *new_payload;
 
+	if (new_payload->vc_start_slot < 0) {
+		old_payload->time_slots = 0;
+		old_payload->pbn = 0;
+		return;
+	}
+
 	/* Set correct time_slots/PBN of old payload.
 	 * other fields (delete & dsc_enabled) in
 	 * struct drm_dp_mst_atomic_payload are don't care fields


