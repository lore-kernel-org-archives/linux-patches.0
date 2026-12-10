Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916608;
	b=gdH8ByMlasEZY+rouwkpWdaUPt2MB6MdqS50zpiIkyo/xb9WMuyZhfxorwf1T16cXqFS
	 MB3Wuu0OqGBipjaeOm46NsotkQ3WwwvdhKIQmeIofG0PHVYe7P/23Jzfmf8zxPI63XeD6
	 VTKpD474BefZe1IKkPgKBINofZKftVIxHKtf7SDxnIDX6ATlJmBw/L8OeA5VYSjexovjx
	 E5DZ8mjIOEKagAuNynd3v16MR6SiMnVPjVcS6WciE2do9aS/1hjegPzDFR5fo+BW+PlMm
	 R24z2XUcaQSBtK9rZEwsBRTyc7AbVMCHuMisXk4zhJAZkh+WFvI6YpowqBlZcPadXKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xa50QqcjayCD++flkfWe9aTgGVR1lKMLxtFidcgf4K0=;
	b=AmZw1eWf6r1eGRk11NGlGiaB9AFE/hPqUK0sxqT2JmYcRLPkzqAVqdJZl9bYm/esCmCg
	 KqJUd227RB+M9lNI0j7UsCWkm6B7K9VrlVXh4YYBWhDfzvQBblhLy10keLoGwqL+X/ToI
	 Jav/mEuMw/irfI+TgF+OWPFwPBVxG3eOsLyvLyZ04BKZcnddunQ1O5K2T5RVDlNx5jfJA
	 tjqFPMUClowGIXZiA+hgTzER7CiQPriEny9U0oYGQ42PPpyv18jlc/49kHkyldFwzF4TL
	 Y02mMClSj9YdyqM/NxVzB+BjHmcUkCUfJODJab3vN/ayN5I2LC/8yifbhKnA5Ry3mIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3bt3AK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81F5606A33A;
	Thu, 10 Dec 2026 15:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3bt3AK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BAAF1F00A15;
	Thu, 10 Dec 2026 15:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916608;
	bh=Xa50QqcjayCD++flkfWe9aTgGVR1lKMLxtFidcgf4K0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N3bt3AK17laD5cXB9YB572v+PXhtjLHRkIclqg5D5fhf+jdoZL3uOvkenVVUd9WyW
	 AeZa93hCBJvsgw6dtgqGEFCmvSoY3vDLALY+S6JRb62nQkEj7Os+XgjDgT+Ng3qthl
	 sCjhuJk43QNVJF7Yx4f8ecceDHAAo6ckNn1ZPZ2o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 398/502] hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take
Date: Thu, 10 Dec 2026 14:39:06 +0100
Message-ID: <20261210134033.705411370@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 69624d7d821ec7d3f9801e86acf555a8edc82f99 ]

The fan_max module parameter is used without any range check, unlike
fan_mult. dell_smm_init_hwmon() allocates the nominal speed table with

	devm_kmalloc_array(dev, data->i8k_fan_max + 1, ...)

and fan_max=4294967295 wraps the count to 0. devm_kmalloc() then
returns ZERO_SIZE_PTR, which the first successful nominal speed call
writes through.

Values above 255 are also meaningless: the fan state is passed to the
BIOS as fan | (speed << 8), so the higher bits end up in other parts of
the request. Large values that do not wrap still cost one SMM call per
state and fan while probing.

Fail probing if the maximum fan state does not fit in a byte, like the
existing check for fan_mult.

Fixes: 81474fc2fae9 ("i8k: Add support for configurable maximum fan speed value")
cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/6d3b86acf6713e9286e60ecf788582e840946238.1794633179.git.rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Moved the i8k_fan_max check from dell_smm_init_data() to dell_smm_probe(), passing &pdev->dev to dev_err(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/dell-smm-hwmon.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 39a5a7deabe46..d1ef93afb6a04 100644
--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1408,6 +1408,12 @@ static int __init dell_smm_probe(struct platform_device *pdev)
 	/* All options must not be 0 */
 	data->i8k_fan_mult = fan_mult ? : I8K_FAN_MULT;
 	data->i8k_fan_max = fan_max ? : I8K_FAN_HIGH;
+	/* The BIOS takes the fan state in a single byte */
+	if (data->i8k_fan_max > U8_MAX) {
+		dev_err(&pdev->dev, "maximum fan state %u is too large (max %u)\n",
+			data->i8k_fan_max, U8_MAX);
+		return -EINVAL;
+	}
 	data->i8k_pwm_mult = DIV_ROUND_UP(255, data->i8k_fan_max);
 
 	fan_control = dmi_first_match(i8k_whitelist_fan_control);
-- 
2.53.0



