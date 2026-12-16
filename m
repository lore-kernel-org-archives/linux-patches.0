Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439102;
	b=owSwpTgesAMwWBDSiIPWs2oVkGB2PkvuVvGpwggszKIqm69Ash0l+Yd9ao37MDRqYAZB
	 2tNb40FD0ZL8dBfn5m3oHoqCBh+Yj8pKsmzPrJZQ7zDgd5o+UUoRlGH+3tc3f3z8wJE9E
	 SC/HGwxf+4Svm2dZMpMk1W/ylNavH3WFqTyFOMGNcOerOPm+OoJKd5qy6sDkfVkGDwRyq
	 SZHqfHhgUkwQfwDBwR34qx6+oXVqNuU5rB4greW6SgPBDMHy12jrrOuPFqVP76JLubtsJ
	 Eco8j08SUwR25eXN/6UEVCr7BZThLAB+K7aCQfpUk81Xr7eFKHn7/ODX5q74x3LlYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U8BF2Qzu3m29I0wBK68E7gNqnkYyFwWkPS86POxvQa4=;
	b=YfF8uX9hXP6yqt2ZuyrXWrUx3AiiSF6VML4rXv+G4WqdH7Sp3FklmuCjsbf24jN96Do/
	 +fEjmRkVeQn4Wk+JgUVJju3C9uudwO0W3KZGTxv2jyb11wo7mCyAKmy70RrNN92eQ6s8k
	 I225H1A8zt1qHaw53Cudy0JGcRcMgQf33sadsWyprJcXjvr08SYLWoEFK8sgMY7N0mEX9
	 CCTJj0voEVj5dFzfDUkMqv0i4qwisA73qZoi4T+RWPkCUicJFfUkNjcnWeXQJQ0z/bIML
	 5pK88jXP1vVZrmnhxCcGR+zPKVFxPY/gzu92v1ZrW71J6MgvkN2DZQcyjy0dxvrX6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDtwG9SJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303D7606A31D;
	Wed, 16 Dec 2026 16:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDtwG9SJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37A011F00936;
	Wed, 16 Dec 2026 16:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439101;
	bh=U8BF2Qzu3m29I0wBK68E7gNqnkYyFwWkPS86POxvQa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lDtwG9SJpoK2NFXU7xJb13rvoQjbwzivu0+H1xcWpYEyb9dljmZ5e/qVXcwQpEouQ
	 kqH+FQ05EdBSrEaZJmZzBnr9k/WZBz7aEkJTak74jvtyS31NLPhs73fDAffmYBcqFn
	 NlKlfUOffrcGqIavmkYjrjzfjzL5/AV4MHNBtfgw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.18 578/986] drm/nouveau/disp/nv50-: dont divide by zero when the DP link is not trained
Date: Wed, 16 Dec 2026 15:47:17 +0100
Message-ID: <20261216145342.755560650@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Frédéric Mahé <frederic.mahe@cirad.fr>

commit 449c2357bad7868654a987423f2d73ceb5f809a7 upstream.

Since link training moved out of the supervisor, ior->dp.nr is copied
from the lane count chosen by the DRM side, and it stays 0 when training
fails: no lane/rate combination fits the mode, or the sink does not
answer on AUX.  nouveau_dp_train()'s result is ignored by
nv50_sor_atomic_enable(), so the modeset goes on, and supervisor 2.2
divides by ior->dp.nr in nv50_disp_super_2_2_dp():

  Oops: divide error: 0000 [#1] SMP PTI
  Workqueue: nvkm-disp nv50_disp_super [nouveau]
  RIP: 0010:nv50_disp_super_2_2_dp+0xa4/0x340 [nouveau]
   nv50_disp_super_2_2+0xcc/0x140 [nouveau]
   nv50_disp_super+0x137/0x250 [nouveau]

Seen on a Quadro 600 (GF108) when Xorg set 3840x2160@60 (533 MHz) on a
DP 1.1 output, and when setting 1024x768 on a forced-on DP connector
whose monitor was asleep.

Skip the transfer unit and watermark setup with a warning when the link
has no lanes.  Before the change below, the training loop never left
ior->dp.nr at 0.

Fixes: 3147ce0d07aa ("drm/nouveau/disp: move link training out of supervisor")
Cc: stable@vger.kernel.org
Signed-off-by: Frédéric Mahé <frederic.mahe@cirad.fr>
Link: https://patch.msgid.link/20261123101659.600247-2-frederic.mahe@cirad.fr
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
@@ -1166,6 +1166,16 @@ nv50_disp_super_2_2_dp(struct nvkm_head
 	u32 best_diff = 64 * symbol;
 	u64 h, v;
 
+	/* Link training failed or was never done (e.g. mode too fast for the
+	 * link, or no sink answering): there is no link to configure, and
+	 * the calculations below would divide by zero.
+	 */
+	if (!ior->dp.nr || !ior->dp.bw) {
+		nvkm_warn(subdev, "head-%d: DP link not trained (nr %d bw %d)\n",
+			  head->id, ior->dp.nr, ior->dp.bw);
+		return;
+	}
+
 	/* symbols/hblank - algorithm taken from comments in tegra driver */
 	h = head->asy.hblanke + head->asy.htotal - head->asy.hblanks - 7;
 	h = h * linkKBps;


