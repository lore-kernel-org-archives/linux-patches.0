Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380710;
	b=XEFb6kjaltoPcNTVOYU2Pte6za62250ScV+JAQpc7o9kk6fTyDVSVUzjKqu3uRrZpNlY
	 5ep+oyNzcNdgj/59DaYpxSSJCXhIkPiCEdbTxkyf1oYSDSC50u+a8lEgoVnkJ9TiA04r3
	 k+juwDcJsXryCFbHnlJuXPGJC3NpggFE9cc3pmVshOR4MvEneaNSSkuU+xWBnuH4EDfqX
	 P9aAtsmIs7OUgk8vlEmv8y4jd9iO3atv8zgOy85OyKZ/EsgDJybLkH3l/yJ+dUV49SH7g
	 +r+GF1Vgc2cbcC1eBcRxNTWBXXYrpxxGZ0HyLTKlBW4/RJ6CheEvB5OC3Y6K9HHEf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b8jgU6t3ojkohHgpoyxW0/kw/hvrpKDHLVDao/5xri4=;
	b=p9zY7tHh0QoJXob0wv0bHmsHhJSKnBvaDR0M9Ukv5fwRYy78DEVa+cBlmsontpU+mFHM
	 N5bTbs8HXEsFybV24x1qjDRSfkGdOFWZfWcfPmh9voxbQoMsD0UiDL5PM6RYmSdOi9yJ8
	 csb6ZS07np4WSe5Dw01Ehn6b623anid0XpPR1RV8/Ssu9reScMcRRyT1G4vn6yFb/61kB
	 39hWXNvQKpziUpqbKDL3A8ByrbTy+p1uj0cRCjd2JpwE9f+ZbCcY12M+rmkJwccnHxsp/
	 py7s2UGZ9unlv3XKjgtkTOGXcmpMyr6T4MKcN61xG8H6sFm1x49ypJgAoPiNYrKoPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gVSFGCCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A4E606A32D;
	Fri,  4 Dec 2026 10:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gVSFGCCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06571F00897;
	Fri,  4 Dec 2026 10:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380710;
	bh=b8jgU6t3ojkohHgpoyxW0/kw/hvrpKDHLVDao/5xri4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gVSFGCCiYAY6vGh/zk/aC3erH9wJKXYEAgGvjVyzeFG6hIYJUuXwHcrfzcTVXq8cS
	 Nrv2DTJVxf1+jOasDYIYhwhWp7tg21jUBdml2rv16/iRhtiYV5Q5tnpXgqMyITi+XX
	 Inz6QcJPqdub2E67ZSN/EI4qsLTaHSAJT0DxSmWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kanala Ramalingeswara Reddy <Kanala.RamalingeswaraReddy@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 390/742] drm/amdgpu: use supported SMU clock messages on SMU 15.0.0
Date: Fri,  4 Dec 2026 19:04:14 +0900
Message-ID: <20261204100645.449645633@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Kanala Ramalingeswara Reddy <Kanala.RamalingeswaraReddy@amd.com>

commit 6c9ad0fc63930830f12a4ccc9555121cc7db0aee upstream.

SMU 15.0.0 no longer implements SMU_MSG_SetHardMinGfxClk, or the
SMU_MSG_SetHardMin and SMU_MSG_SetHardMax messages. Sending them
makes the clock request fail.

Program the GFX hard-min clock with SMU_MSG_SetSoftMinGfxclk, which
this SMU firmware still supports.

Fixes: c7fc0f372374 ("drm/amd: Enable SMU 15_0_0 support")
Signed-off-by: Kanala Ramalingeswara Reddy <Kanala.RamalingeswaraReddy@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit a6ae245cea297fae613145d5e4c74145f81f2ee1)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
@@ -1459,7 +1459,7 @@ int smu_v15_0_od_edit_dpm_table(struct s
 			return -EINVAL;
 		}
 
-		ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetHardMinGfxClk,
+		ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetSoftMinGfxclk,
 						      smu->gfx_actual_hard_min_freq,
 						      NULL);
 		if (ret) {


