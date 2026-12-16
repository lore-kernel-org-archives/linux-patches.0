Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441796;
	b=MMwuf/bPYzB2S0CPUl0tW0Vmcp9UvjM1+ciTXrz1QIe9g29wq6w+LGd7yoKwl4ws2Zf7
	 amf2F1RF3GforjlTwGzBVWkF0gSFpi4w9ZJSgCEb6edEKmqjEh0nyvN+SHVPIkKc9V+4+
	 K8fbZaBJJmO91YNfMmDBQKkMI28llTwWoozVtganLlV5g/4xjeesdfLxhP0kcSEcY3y4a
	 LuxlpyjRc3+g1OoA2K/fccsqDqgpy1tQg/m6N4n4/6TAUfu3YHfNtCduhn0CJpP5XOgs2
	 xhNP4rlSZOhYZjKJ8eO6gXneJ0XlOfIcq6tMctwB2JhFOxBl9ohZSpHNjTAxZxUgx7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PMOQO7VzJis1waSWu5A+F5pdC+iXPz2jMYEZldgLroA=;
	b=KhtAp6FiphTNXkd25r7AOJaBcMYvKz3CIcKGDQ+4bjEtCbg3CRujZ62TVfHzQ/PZJ+Kv
	 oeeZLxqSbA4H2b2ZMG1QX8Z0ulm1NO4LBY/Jn6umvuNXlMxAl0DHHxD9955C12hXG7zkG
	 yqtXydw+TpWTZgMI1+QrvwYVkGSfJxTciA36Q16ZM4iB1ZoPWFnb5ta+kLJQo0SIX9Rd2
	 xq9I1VISjRXHvRXghTFKJw/tyetHi1xOh6K6nzX5CoHaU5XvIcfOfRc1u79JrMjSM5pG1
	 qtYKAT47xFCTLm8g7TdcweWL5YwrOzv/f4t+G1HYoAs8CepkmRV6z4aVclMR7yn/ekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NwrGrvln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4C6606A31D;
	Wed, 16 Dec 2026 17:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NwrGrvln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6D11F01562;
	Wed, 16 Dec 2026 17:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441795;
	bh=PMOQO7VzJis1waSWu5A+F5pdC+iXPz2jMYEZldgLroA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NwrGrvlnA6s3Zo9GleQmtJram9jJe7jJs4vqUcUstF1FDJD7Ajn6Qv2Tb0qQHhoKV
	 5kSAZ7KeRCXf1ziFmmGWZWwXbSdop5MCkZzDl80n77jkorWzsQ/3QCWQc1I/j34gT3
	 T+KqHp/iTR/c51tKhJqhlMlriWHv1IlEyo4vn0ic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6.12 514/747] drm/nouveau/disp/nv50-: dont divide by zero when the DP link is not trained
Date: Wed, 16 Dec 2026 15:49:44 +0100
Message-ID: <20261216145319.765985498@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


