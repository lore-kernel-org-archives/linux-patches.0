Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386558;
	b=xgKn59BviXCZ8BBY0t/+87nCXQxIsNPrKAwreib9tCXSYfAaeXijOJSQpdfd/s5oUva+
	 EhqrEc1AEfSAONdvq7hxNXeIZa5zo+SJJ3zA0DqGfuf490azpvcHDUb2RGVLa3ADo7SNN
	 1qjxk9kbaAkE91dMYtV/cKSk5ubwaqmKqTpH8Xbjnq5+otcivO8VWOVtVRDgDd6YxYXpP
	 I9/pqmWdKiuGYVeJWTrbxa0QR1ASXuYOF0QRrdv76NxLHq1b3niLlhXpASpqhJP1hGAAA
	 CDDWfi/HC3LFBz9vHHTSY2NGyaLd9xGIHk3sZL813LmI7NSCYAYCLwe9U0nSVdDScXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8xJJQSmZNjQzBclqLvp+e96DHz791qKDe+YJPkjqgVQ=;
	b=WDtr7HgzrWCz0jaY49X5sesIleqpjHkERxHqsr6JOWo5yOgSE4zEmlkndnytcg3kycjj
	 uPGu6MqWzjUHCMsmkUui2JJ6oz982mH6MOYrKLH0Epb0qmK+d1FaRsrLxvfLiYicpQkAN
	 0C3KqXPcc5S7dC5qws0ACoHcwAyDNg/4QIA+QjI+U7Xa8e9tV8OAAO2QrTaFu8rjp913D
	 Q+Ibwkp02RrhUZA7VXxJcbNPruQWIbR/1u8nBj3iJytkc4mHdWcxpkCpgqOTB5WIxDwM/
	 B8KK7RuLgsFShX86biHyRFr1nyDGJWPVQZKw0+kE+d5VbuJd0AspvEClK3+OzJNuzxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WvtQ4alV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FAB606A32D;
	Fri,  4 Dec 2026 12:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WvtQ4alV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205541F00931;
	Fri,  4 Dec 2026 12:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386558;
	bh=8xJJQSmZNjQzBclqLvp+e96DHz791qKDe+YJPkjqgVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WvtQ4alVnjpB4klZFM9jCqhSzx/SpKL4u0lzwdC/h3r+kNQOwMFupRLE+F3gCPL8R
	 CZxtKzBIKa1vBt9YLhLYujJXxvfnsZsvxSFvEVz2smSPGaRKpqK6iGBFzwJpAqqPXC
	 utEKrFTbqoVCxur1UxYJ/0mj14NCwq6Kow7IG8r4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	yzddMr6 <yzddmr6@gmail.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.6 1013/1167] ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks
Date: Fri,  4 Dec 2026 19:07:20 +0900
Message-ID: <20261204100728.591476014@linuxfoundation.org>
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

From: yzddMr6 <yzddmr6@gmail.com>

commit bd6e011c8121c909daf51c78b56bb3bf7f467889 upstream.

The clk ops of the q6dsp clock controller look up struct q6dsp_cc with
dev_get_drvdata(), but q6dsp_clock_dev_probe() sets the driver data only
after it has registered the clocks and added the OF clock provider. A
consumer that gets and prepares one of the clocks in between
dereferences a NULL pointer.

fw_devlink does not keep consumers out of that window. The q6prm and
q6afe clock controllers are described below the ADSP remoteproc node,
and their devices are only created once the ADSP has booted and its
GPR/APR services have come up, long after the remoteproc device has
bound. fw_devlink therefore makes the remoteproc device the supplier of
their consumers. A consumer such as the LPASS LPI pinctrl then just
defers until of_clk_get() succeeds, and its retry from the deferred
probe worker can run while the clock controller is still in its probe.

That happened once on a Xiaomi Pad 8 Pro (SM8750). While the LPI pinctrl
probe registered its GPIO chip, gpiolib read a GPIO direction, which
runtime resumed the device and prepared its q6prm vote clocks through
pm_clk. The prepare op then faulted with a NULL pointer dereference at
virtual address 0x350 (trimmed):

  pc : clk_vote_q6dsp_block+0x24/0x58 [snd_q6dsp_common]
  lr : clk_core_prepare+0x7c/0x298
  Call trace:
   clk_vote_q6dsp_block+0x24/0x58 [snd_q6dsp_common] (P)
   clk_core_prepare+0x7c/0x298
   clk_prepare+0x28/0x44
   pm_clk_resume+0x10c/0x188
   pm_generic_runtime_resume+0x2c/0x44
   ...
   __pm_runtime_resume+0x50/0x94
   ...
   lpi_gpio_get_direction+0x4c/0x8c [pinctrl_lpass_lpi]
   gpiochip_add_data_with_key+0x7b0/0x10dc
   devm_gpiochip_add_data_with_key+0x38/0x8c
   lpi_pinctrl_probe+0x2b8/0x320 [pinctrl_lpass_lpi]
   ...
   deferred_probe_work_func+0x88/0xc0

0x350 is the offset of desc in struct q6dsp_cc; the driver data pointer
it was loaded from was NULL. The oops left the clk prepare_lock held,
which blocks every later clk_prepare(), and the system did not finish
booting.

On mainline the window is short, but it includes a wait for prepare_lock
in clk_core_reparent_orphans(), which of_clk_add_hw_provider() calls
right after listing the provider. The kernel that hit this had
out-of-tree changes to drivers/clk/clk.c that do more work at that
point, which makes the window wider.

Both q6afe-clocks and q6prm-clocks use q6dsp_clock_dev_probe(). Set the
driver data before the first clock is registered.

The oops was analysed and the fix written with the help of an AI coding
assistant.

Fixes: 9ab71ac37240 ("ASoC: qdsp6: q6afe-clocks: move audio-clocks to common file")
Cc: stable@vger.kernel.org
Signed-off-by: yzddMr6 <yzddmr6@gmail.com>
Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Link: https://patch.msgid.link/20261115-upstream-q6dsp-clk-drvdata-v1-1-4d7dbea52e52@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
@@ -147,6 +147,12 @@ int q6dsp_clock_dev_probe(struct platfor
 	cc->dev = dev;
 	q6dsp_clks = desc->clks;
 
+	/*
+	 * The clk ops look up cc through the driver data, so set it before
+	 * any of the clocks can be prepared.
+	 */
+	dev_set_drvdata(dev, cc);
+
 	for (i = 0; i < desc->num_clks; i++) {
 		unsigned int id = q6dsp_clks[i].clk_id;
 		struct clk_init_data init = {
@@ -175,12 +181,6 @@ int q6dsp_clock_dev_probe(struct platfor
 			return ret;
 	}
 
-	ret = devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
-	if (ret)
-		return ret;
-
-	dev_set_drvdata(dev, cc);
-
-	return 0;
+	return devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
 }
 EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);


