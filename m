Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380815;
	b=w+8ZP5XLltscGbCo0X74BcYRguav/61ls0poUXpIImvWA5MHRdL2RCMSvhxcKQAuwbEg
	 w/ze43NlkwhpIhSTR6qFjOiN5BmOYUl/nxbIpE3EDU+pBqANvD8gaSegLqBtcbx/rTEXh
	 KePJPeKDZfcg8jTjQVau6O57lwNU/aF6gVlI8ufydjctXkuRUre/TNV+89JJTCOJKYRSN
	 oYWQMcie1y+vBdlvcyuZPjJeee5X4hHkW84xjVNUS2v3RIEA5KVGkLDgV+6Jz9/oeZ/5H
	 0fiuQHQ4NeienTO+kx2PhBTUEtqq5UE9MJaA68EHounN4eLMxyNhlMddSidZvmmttFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=50x5gdlE4t+0uXxsjl/qLemISdEGMTCAlO/DVLaYHg8=;
	b=ql6xvlfN2ZUnXpVPZB4oCTeiaq/uyBbn6A6TlxHk+lPcPBi+06E+V7Yf+r+4yMkvqJZp
	 9GoNcl9uJVRPqADzXlDoxM0oyeJWZPQYXqvtgN2IM6y/bkCa8HowxqaigNhhWt5LO741O
	 4ILe9B16HoLAfDlEn2hBSVS36aflSClhftw0Zq+xPCIgFdmRG0qF6DzmQbAsVdNHZzgk1
	 aEMNtSHjbFhqzRoN3ksqclPnp3MVPzFPyep/gax/jULlHi/SrbD6Zibl4fr4XyjGtYV0o
	 OpX2cSpBQr/000W3JOy2Xxc+PapkMQJsw7pwTbqkqfHzNKaVeeF1KLBUUYIrQcJCGYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jm4o4JAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDC8606A32D;
	Fri,  4 Dec 2026 10:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jm4o4JAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0C51F00897;
	Fri,  4 Dec 2026 10:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380815;
	bh=50x5gdlE4t+0uXxsjl/qLemISdEGMTCAlO/DVLaYHg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jm4o4JAsm09w1+hBNBM15mtp7oFnJd3vKP8gUa3LlwugcgjO3ShUUDEmwST8Rzdsa
	 NP8SkD3j4VuW+IlqODRQHBMcnrv3lacInJaY5LbI20NTn2XweDNFfkkj6dfJirjaxk
	 1xS/eMqbn6y2z089ND1BO7SEUgFqJl7+1eg0hzy4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH 7.3 399/742] drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
Date: Fri,  4 Dec 2026 19:04:23 +0900
Message-ID: <20261204100645.693969909@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Wentao Liang <vulab@iscas.ac.cn>

commit af200e91c7b996177aa90981b2f0e794b085d43a upstream.

The firmware reference taken via rpi_firmware_get() is leaked when
either of the devm_clk_get() calls for the core or display clocks
fails, as both error paths return without releasing it.

Fix it by moving the firmware lookup below the clock lookups, so that
the reference is taken right before the firmware property is read and
released immediately afterwards.  The rpi_firmware_find_node() call
moves with it: the device node reference it returns would otherwise be
leaked by those same error paths.

The candidate was found by our static analysis tooling, and this change
was prepared with assistance from DeepSeek-V4.1-Flash and GPT-6.1-Sol.

Fixes: 2a001ca00ad5 ("drm/vc4: hdmi: Rework hdmi_enable_4kp60 detection code")
Cc: stable@vger.kernel.org
Suggested-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106092016.2282805-1-vulab@iscas.ac.cn
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vc4/vc4_hvs.c |   18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

--- a/drivers/gpu/drm/vc4/vc4_hvs.c
+++ b/drivers/gpu/drm/vc4/vc4_hvs.c
@@ -1677,15 +1677,6 @@ static int vc4_hvs_bind(struct device *d
 		struct device_node *node;
 		unsigned int max_rate;
 
-		node = rpi_firmware_find_node();
-		if (!node)
-			return -EINVAL;
-
-		firmware = rpi_firmware_get(node);
-		of_node_put(node);
-		if (!firmware)
-			return -EPROBE_DEFER;
-
 		hvs->core_clk = devm_clk_get(&pdev->dev,
 					     (vc4->gen >= VC4_GEN_6_C) ? "core" : NULL);
 		if (IS_ERR(hvs->core_clk)) {
@@ -1700,6 +1691,15 @@ static int vc4_hvs_bind(struct device *d
 			return PTR_ERR(hvs->disp_clk);
 		}
 
+		node = rpi_firmware_find_node();
+		if (!node)
+			return -EINVAL;
+
+		firmware = rpi_firmware_get(node);
+		of_node_put(node);
+		if (!firmware)
+			return -EPROBE_DEFER;
+
 		max_rate = rpi_firmware_clk_get_max_rate(firmware,
 							 RPI_FIRMWARE_CORE_CLK_ID);
 		rpi_firmware_put(firmware);


