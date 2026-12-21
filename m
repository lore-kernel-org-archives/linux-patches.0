Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868906;
	b=pNcrhaaVVuDYruKIpkM95M0ZxWi2bgWByC+G8SulE9E75EXi2V9lVDqWYFXz7h4oSLfh
	 6e9Hi5dRulKC/fRL2W7JHtrPu+vgNtpVgJqygwujdtqJEKvJlDfKEVrHRb2GIBYhqeyHK
	 4c2rtUAUvZGoahEgRBUiUGGjSJIidgg28KY55/ItYyWLAIXbn/x9EvBiqLOljmXe97Ka+
	 dGuq4k0EQuxdhJvXC0NcNDfWJoB3qQY6yDU2ITa+bSUIE4NqEc+4/fRUa2LiV6Lf7iogV
	 R/MAehv5UOMc2nbw4VyotsK+IZmSp+0YEvRz+ow9nlboFi2xO2SJ5jLLGo+l7DJ2wLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vcOwdkIlIfRkw3G5Tf7rhHQNZALiatfcHBy2FmI+8Qg=;
	b=F9ATIbacJBpVmmhhbBg/7Nv2obnzxvunELr8+F5mDoJOpatPOB6iPT9N9dIR9yhc7Ce3
	 m+ymByx+GVwARN4FFeZJDwb7GBiMkcs/Kk9SkZfV2QESzxRYcKFvjqOvwqn/gJYOYXPC2
	 m0UcMHmbzWsLG5H/QnUGGIUicJeojPg3zvdMlY2ee9mseSX6bhqUuZv4CyYmvqiHgyWff
	 rwG9Syx+ftK6XfcHxEDQF/2Tvcp8LVo5oqEZR/5mEaywid5epnufdYnAND05PhDqo9d5t
	 nkpaUj+B9BlsMfp2y5Zn06JQrxdxPs+qsplqoTmVbT7QL6QL9Z9G7Gv8RylmbZ+zYHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCCu2ssD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3241D606A339;
	Mon, 21 Dec 2026 16:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCCu2ssD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972EA1F000DB;
	Mon, 21 Dec 2026 16:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868906;
	bh=vcOwdkIlIfRkw3G5Tf7rhHQNZALiatfcHBy2FmI+8Qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sCCu2ssD7gmZZvlLDmF3PDqwIadaPQaO57y3aOUtDw6nklQpK73ybpCDfbeX5hgOP
	 CT+c4G/1UBeF090q/DHdsIu64Eho42aj6JZYz+/5AzAcKLA+Z4viiZtwfwAEK87O2h
	 Kh3TVjVDM7+uRArLt4WWJ8uMJfLH7v/D+guWf6IU=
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
Subject: [PATCH 7.3 185/359] drm/amd/display: Give an unallocated MST payload no old time slots
Date: Mon, 21 Dec 2026 16:51:25 +0100
Message-ID: <20261221155110.373510094@linuxfoundation.org>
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
@@ -341,6 +341,12 @@ STATIC_IFN_KUNIT void dm_helpers_constru
 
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


