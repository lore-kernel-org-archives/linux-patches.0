Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384550;
	b=bHAEYg0xofnCmuos1P6IkJXET0RcIdfr3vzGI3zJCi05w7spenpO9zSiuIYj5LBXotcP
	 pOOP+amEgZ8CgmRPtZ4QTi6+3+Jy1mFctpw3DRu/ddSQ1ErBIw3fTuoiIAFrZ8u853Ntz
	 LNU/CDGK6DTFD5/B7j59PEDu98JVo7H3w3oxsL6rVQv89XejRkdVIOlK4/H9qxEVpK33v
	 5U3uSeohfwZ3ld9oh8ZX+h0Mfgr1nCH6QhVR9HYesYZmRrt/er5shGafEB6oR8LiJx18m
	 I2m9ZzMfD9sN3CZ4c2HKo0QIlL4HlBohLenNRJ+0gtu7bYgvH/RbASd89rrZbrXgr3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GcbUD9vn/zcks+oORaOlIU6ubSwv+q7G8wKVrU6WhlY=;
	b=07xmvVvlOLolBqv7+ZmxYbhA/zSIfmrputkxhZ8RF+97aD8ieXDhoigiuWs9ekF1iOdg
	 cvb3CAN4ynhMyDZ+mGkP8j/dFj9NDlgVx/LpmiVX55NP+K0gvlrDv9JuTxaScRBpRH5dI
	 B7LgXP7GL72aFc1D1HK+ik+KFIWcAUR1oRWgXJcNpkOWeECk0OTfjdRjIlZt8a7LV3AH/
	 HSt6q3A+FcQ40QXBYo9WJLOwg8L6ZR7txOQrdv+uAkkzIw1o2FCgdW0nXmdQLPyOuI4Va
	 mzh+dKdrShIkuVPHyM5tava8nISLTVDKAG6SHmXq6lsQalsdJu45kZjb4tptZzqzhzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R6GPPnrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F64A606A32C;
	Fri,  4 Dec 2026 11:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R6GPPnrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA98F1F000C2;
	Fri,  4 Dec 2026 11:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384550;
	bh=GcbUD9vn/zcks+oORaOlIU6ubSwv+q7G8wKVrU6WhlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R6GPPnrIOoT4qpQfjEdHRXz+YL80Zipzpg38jWVeD+//t5ZlTOgJDXiDjefgwhMLc
	 RkXBFYAeTQd0qjoKy+iMO7XVhioJQWxmS5Mdvsfulk4y/7t2+IMJ3gGkXHsF0c7nr6
	 nhBW/0Q27bai2FodTYLwJIdxqU98Nz/X92VN1ZnE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0156/1167] firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
Date: Fri,  4 Dec 2026 18:53:03 +0900
Message-ID: <20261204100706.146954013@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Richard Fitzgerald <rf@opensource.cirrus.com>

[ Upstream commit 39d31f76ad1b12f1b5e6ef4c15f89e6b3c3f603a ]

If cs_dsp_power_up() fails on or after cs_dsp_load() mark the controls
disabled and free the alg regions.

Fixes: f6bc909e7673c ("firmware: cs_dsp: add driver to support firmware loading on Cirrus Logic DSPs")
Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
Link: https://patch.msgid.link/20261104152402.1153795-1-rf@opensource.cirrus.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/cirrus/cs_dsp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/firmware/cirrus/cs_dsp.c b/drivers/firmware/cirrus/cs_dsp.c
index 575b2f509f726..76bd39949a2d6 100644
--- a/drivers/firmware/cirrus/cs_dsp.c
+++ b/drivers/firmware/cirrus/cs_dsp.c
@@ -2668,6 +2668,7 @@ int cs_dsp_power_up(struct cs_dsp *dsp,
 		    const struct firmware *coeff_firmware, char *coeff_filename,
 		    const char *fw_name)
 {
+	struct cs_dsp_coeff_ctl *ctl;
 	int ret;
 
 	mutex_lock(&dsp->pwr_lock);
@@ -2712,6 +2713,11 @@ int cs_dsp_power_up(struct cs_dsp *dsp,
 
 	return 0;
 err_ena:
+	list_for_each_entry(ctl, &dsp->ctl_list, list)
+		ctl->enabled = 0;
+
+	cs_dsp_free_alg_regions(dsp);
+
 	if (dsp->ops->disable_core)
 		dsp->ops->disable_core(dsp);
 err_mem:
-- 
2.53.0



