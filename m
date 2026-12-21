Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869292;
	b=l+GH5ElJcNfMWrHkbBJi2x8k6bfwdFCFMWBMgUcFkeTfVhJNMphOeXlatIg+Y47PNQ3H
	 i8uH2Q7XPbsNJtbTVtCmXqxLJYNH7bpOtryFtiWS+zwMHa52KN278AFXSDQVtu1hujqEq
	 9D82e9vhfw8SVdKpGqyjv1JiQlRFvklZddPZVIrDzCBgHRXB03cQEMe11vgu0QqX29Yw5
	 GnUAKTkFwRHIk97Ww1mLBWROvCIACBP8c0fr8LA6M6HXV+acJ2FP2dFt1wdgGUnTSIX5J
	 SeDexRkt6xaYLkrhAnPp/XuNIplP2N4J3ASOy/CQCI8f3zy+2SF1Q3KdlleuPG6bM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvV0TTapk9Jz+rSkNbIQa5CdKee2aTqOkUwxGKgHPaA=;
	b=h0r3yhgvXDhX4lF4CCT6WQxcYwYGPbZAQRRpKwiwNVoE6n8vbT54Vu4ivEHt9gQEjszL
	 e7U7zIj0TGXRV+35fUK/ZlH+SKpSGkaPOpXEioGC5VNyTk9LqFTO+guWeeRigGQEpDwOQ
	 qV6E+CK8FvfCs3M1vnU0ByjjWvi9ttzE0vjBRKMZfpFpkQQ3q8Z82TLI7tDLfqZb6bGHQ
	 xnCOdVmB6LpZ8LgNvz90TH4VO0Kp0deGlULM9ZgmgcGStSnU7zm7abylD6H3+keS6WQ1p
	 HMxcyuT1hjZFf1z16xd07UdNyekePYQ5F0Cs6yAkrza+xfBgFRCJM6f8kLuIoOkTufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gkXO0MZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B0C606A31A;
	Mon, 21 Dec 2026 16:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gkXO0MZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36BC1F000DA;
	Mon, 21 Dec 2026 16:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869292;
	bh=rvV0TTapk9Jz+rSkNbIQa5CdKee2aTqOkUwxGKgHPaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gkXO0MZMAgjlVQP0O4kw5X+0317LHxHSeVm4V4S1onTKEvuQLruUJHGzlNmxHnRM6
	 fGZH09+4bMGnJZewIdpDWh0lhF4WSSers8QA5F4lbRO1ozRBlWTe7sXtDxiTciXMnB
	 GpiqwKYa+P0HuCoJ2L+p88A/PW71a9T+M4Q7fRPQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 338/359] drm/xe/xe_late_bind_fw: Correct fan count parsing
Date: Mon, 21 Dec 2026 16:53:58 +0100
Message-ID: <20261221155113.873475029@linuxfoundation.org>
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

From: Karthik Poosa <karthik.poosa@intel.com>

[ Upstream commit d55db23d4785f36cbc339e6c48c2c14ceada4688 ]

FSC_READ_NUM_FANS returns a bitmask of enabled fans rather than the fan
count. Count the set bits in the mask to determine the number of fans.

Fixes: 45832bf9c10f ("drm/xe/xe_late_bind_fw: Initialize late binding firmware")
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20261203163646.2672136-1-karthik.poosa@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit ce99cb112eb6ce9d723a41b6af51c5098f4f399c)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_late_bind_fw.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
index 1bddfaf0fb9f0..53e0713fca5a7 100644
--- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
+++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
@@ -188,9 +188,17 @@ static int xe_late_bind_fw_num_fans(struct xe_late_bind *late_bind, u32 *num_fan
 {
 	struct xe_device *xe = late_bind_to_xe(late_bind);
 	struct xe_tile *root_tile = xe_device_get_root_tile(xe);
+	int ret = 0;
 
-	return xe_pcode_read(root_tile,
-			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
+	ret = xe_pcode_read(root_tile,
+			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
+	if (ret) {
+		*num_fans = 0;
+		return ret;
+	}
+	*num_fans = hweight32(*num_fans);
+
+	return 0;
 }
 
 void xe_late_bind_wait_for_worker_completion(struct xe_late_bind *late_bind)
-- 
2.53.0



