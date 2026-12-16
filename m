Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435396;
	b=DulZ+bL/A9fSWL9BLMPev9RpXvx2GIWMQMg35A+ruGcmKQnU5ont7k+PHcwzZ7kDPmnP
	 YrjH974Q0FiDheOh7HBIN6/VblOXBwf6LCBbR5bS7ia4eZUM8cY8ygCPprRpuIiVF6fCa
	 a0aPf+VU95zTBHiUFtXtfnwDuQRG0nu2ozA+NzsNZ9umbYo7zYpLPMIqfgSZNEXhR179V
	 6sYGMd7GgcFQXKzpQhAtn2njMO7Lv5IxuIQw1wRQ6CcRa38gQLhf32AZf9ZH3kQ7cLbTS
	 L7cpj4S/l5bzRk49kOOFdHLk8AmYSeCMRG4K0spJUtjZtUP8Ml5zFnU8mDJFobf7ICw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XJ/EloWrf7BI0mgj1Yy48C98ytqKPtbhz5rsp2M7CIM=;
	b=O1crxc5pel4b2W00UqtGj0DMxy2N99bKenYqj+cIih2bx0u8TvhPNywdf+17sPEAxi9q
	 GGi1ZkL69Nz8PqJA7aE1AQAljzuj7nHGJzukVEIkVQU1HSzUhn+AcAl5psd7dT/WUDrap
	 YkzXK1+z1iDcY+kMaf2vLpi6Xw7VOXj8yv5WbkmVObwkms4LVtAudqsYWstX3oAJ98pXX
	 rhT+YONCPshVxFMJaEFdK0ViJNHWWKRr4/+eIRnNKOA/e9+mc1DTmeLTYmUTQH2JU+aBw
	 pDzlAYEFAMp+KKKSsNnh3zaB0CKadJHxZBg8IjSVTTjdOWmQt0koaSWXkT4kFTbOD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QLD/QaDD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31893606A322;
	Wed, 16 Dec 2026 15:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QLD/QaDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7C21F01565;
	Wed, 16 Dec 2026 15:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435395;
	bh=XJ/EloWrf7BI0mgj1Yy48C98ytqKPtbhz5rsp2M7CIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLD/QaDDEd7RgEAYNrXps0ndZH+25RuqVHoqjD/Otr46sFubUs3KN+oN3pYSRn5gU
	 iklqIgSXHSdC8Jp6Vqr9wxFVUgSkeX2d3CFQ9yf8CiffxtuZjX1B8aX0JP3OsiYvOI
	 Oo246X6T3jZNJ925opsW3oLqgMhigHH44jU7bpX4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 7.3 0684/1124] drm/nouveau/disp/nv50-: dont divide by zero when the DP link is not trained
Date: Wed, 16 Dec 2026 15:47:05 +0100
Message-ID: <20261216145359.868563390@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


