Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869169;
	b=YxvjhMk0nZgUSxaEETlOJgZpmLpiJ4MNsvE+xRrLpOcLQuCKsQsfh8ZK15Y/6ziK1ZrT
	 ePPDnAS/TJ57xpTpZhX4u3fPO3bGRWRvATrwOVB1PGxzOvbajB9AEbJs/fkjjSCQE+M02
	 DzAhXTMjqhnoknFp6IGfdQkWcxjDjxEuZmSyV+HBSkHspvtdOvCC1bBzJzGLaXS8LzK7y
	 to/x7vS2NWIqN7pxFxI6tVCxBLaV7QjkMidxTiDxK28FVnHHEQzFFNhl8xA55jaeVpAW0
	 gNz0uDS37lV2VegXWkyGliau3ExRjwNZGfOJq0aOoTIIIiHOP91qEKDMHjomdgxjGXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EsDrk6El52RSAJGYrSnZW8xnOESqF41YOx6BbmGQKgY=;
	b=rPtVntgTqAd6OKxby+FpRXtqUuC8ft2HujVEdmAxqTbyr8cCq1BlI8WUVwGYLp1aG/tV
	 1bSAx+frx+3kkttNAkLgcpzCPFHrzOQIzIXLetVvL6ELdQCv3Q6L9S/1g/Iz9rOelhPjA
	 iUnlEAMS4vfat8WNg/RkaZnyh0p0YZdPtQ6cjgX+VENRmBIuZh40cjsDxo/A6BC43GpRS
	 Y1eb46NjqwQht1+C/A71oLop52+BMHHClrsgATy+9dZEnq3NCFAROfbNDaA1CqgTWboCb
	 TZo5HEA67sIWKtpomj16/JIk7hxtmSA3NZUFbxwZbfCZQUEJ5eBRMLcXDPzL8uTmMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sk0ciKAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D1E606A31A;
	Mon, 21 Dec 2026 16:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sk0ciKAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4B31F000D9;
	Mon, 21 Dec 2026 16:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869168;
	bh=EsDrk6El52RSAJGYrSnZW8xnOESqF41YOx6BbmGQKgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sk0ciKAJ44QHsuvKYktX1lb3tfdrstQISvkL4tr8oENrZQlW/uLJAJTD3q8kp6MP3
	 gBwl92JzEDTgffYvhnz3mq+et93Vz+hDs0HS4qWYDSvxTaN4u1GJxGcJwypvSdiDWY
	 JwmVwm1OLgEpOa0kX0rs9WzXvxEehD9D5Gx5epiE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thaumy Cheng <thaumy.love@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 289/359] perf/core: Preserve the hardware index field for missing branch stacks
Date: Mon, 21 Dec 2026 16:53:09 +0100
Message-ID: <20261221155112.758857946@linuxfoundation.org>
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

From: Thaumy Cheng <thaumy.love@gmail.com>

[ Upstream commit 1220be88f8ec5a78ecc7367bbee4be82b76fa066 ]

PERF_SAMPLE_BRANCH_HW_INDEX selects a branch-stack layout containing a
hardware index after nr, including when nr is zero. The generic fallback
for a missing branch stack currently emits only nr, unlike the non-NULL
stack path and the layout expected by perf's sample parser.

Emit an unknown hardware index (-1ULL) when the field is requested and
account for it when preparing the sample. Events without HW_INDEX and
samples with a supplied branch stack retain their existing layout.

This makes the fallback consistent with the ABI; no reproducer for reaching
this fallback with HW_INDEX enabled is claimed here.

Fixes: bbfd5e4fab63 ("perf/core: Add new branch sample type for HW index of raw branch records")
Signed-off-by: Thaumy Cheng <thaumy.love@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261214030749.1724864-1-thaumy.love@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 74778b63dd465..ec3453d380f18 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8536,11 +8536,16 @@ void perf_output_sample(struct perf_output_handle *handle,
 				perf_output_copy(handle, data->br_stack_cntr, size);
 			}
 		} else {
+			u64 nr = 0;
+			u64 hw_idx = -1ULL;
+
 			/*
 			 * we always store at least the value of nr
 			 */
-			u64 nr = 0;
 			perf_output_put(handle, nr);
+
+			if (branch_sample_hw_index(event))
+				perf_output_put(handle, hw_idx);
 		}
 	}
 
@@ -8874,6 +8879,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
+		if (branch_sample_hw_index(event))
+			data->dyn_size += sizeof(u64);
 		data->sample_flags |= PERF_SAMPLE_BRANCH_STACK;
 	}
 
-- 
2.53.0



