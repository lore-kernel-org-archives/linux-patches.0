Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870077;
	b=4nGglurivjJ1TMMB+pzfUwXblE6fMaECD2vDjDvOdLMAEVdjx0kmE6691vqdgyJGYzCh
	 Loa+DAd4Aezi9aKPmegynD0AoACDQyvnYGVhjT4UGHc7ZcTWViS8KyK+9JL1KvZ9CKBCz
	 HLPdhnzRFG0cVsLfOu8z3VrNp4DlT1emmAsO6g3wYIFJDGgSrUzLeiYeZi4KPnDropK19
	 52Z1pAx+GmpFgFLdFsJg26USVjHTA+1/VT0GOZzAVuzMeZognN3pdFzSLpOJsDzp/1r/U
	 im+sMl3DxjL5SdTXUpaXlZ5CmD7b77FDdZfHxAJnBpbplNiVr/g6t/Ked1IjHZ+H0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+oWMOz9fwhivcJDnOTCkIipA6SbwEo9s0sak7C7WJf8=;
	b=QTaKd8p3mp7WBvZ1MAhBa4deecK1yL6Bpa75nQskVMoIjDdJyZajOorSD7eQDYd7ivp9
	 fQZd1crkn13164iJflGCqXnoQLBq3sBVjcFwr/DvwvRLQ/B/a+GFe8zDqCUUMC+MvZyvE
	 EJ/nuRy7prG/yRGKj6rKrPXrdn6+0WIRA/lj2WmGa00RX42roaCWG/dNE7gN8PX1MF5BS
	 uZxO/NltOPUMNTVaTFcbKvpfpqcPjPGNLVraN5pyS6A7y3lw3dcLqr//ePAzPSEFN3zwm
	 tGQT+e6NgtGl/+2zxN2mDKhv37bDpslM/xm8e7KgHcqiaJuuRG1jkCdTaFt4lro6xpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xSjDvF7J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D728606A31A;
	Mon, 21 Dec 2026 16:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xSjDvF7J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA381F000D9;
	Mon, 21 Dec 2026 16:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870077;
	bh=+oWMOz9fwhivcJDnOTCkIipA6SbwEo9s0sak7C7WJf8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xSjDvF7Joi9t5eC2y4ntN648PqN6bbC8hyvjo1C3IHNKLDGFvq9kGb3i8SkXASk0d
	 P24ZDtE/WNp2qFBKOE88OSRSzdSawOOe/Gao3tZRe0PVvWgZejA8pKr5BXabiwz/4b
	 fs01EyJqw1Yl0PX/ioFKKDoVN5WUfUGIsUoqcWbY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 292/336] drm/xe/xe_late_bind_fw: Correct fan count parsing
Date: Mon, 21 Dec 2026 16:53:53 +0100
Message-ID: <20261221155110.163786505@linuxfoundation.org>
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



