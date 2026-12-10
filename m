Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917914;
	b=5M/AQDlZ1X++JJh+hQgdN0xUf3zFVJwHSY8bysOAM7R32tYRITjNKA7W+vmaX3P22clN
	 fmaV2Eg3+x5FLLejz3+81D6u+l0M5LZSGcA21o3MBIuN9LB5oeiWPHyRHhTL9Zpot1o0u
	 jI+SzqoINV9hPE/9NKDvHSI075fk0quQx3tz6D2IYkhFJ7pVDbbgknskkKMZqEcZLW/YS
	 /9sgo98zWofxIp/H8ssK+SYSCoUFaz9IkaHDeUr8HH0BRFvAA/YNReFok+2kkp3aDm4SK
	 DvZ7zPzNmYU/M+iIORHWqyM98OCDHMPXbi3yGawf15HBH/5+S9KIHsijK44mKJK0gAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0OLBr5fO03sFy+7PuOl7zU92IP9PNX0FEwL37Cq3L4Q=;
	b=HWaZz5Zk+HbT7fPLnyWiFEeqJHFaRkIcplzZEkc5C7lqy1XwCIWtIa/V4nQDw6pCBLk6
	 tP4kywgSEuZrlkUmjR1pLfwGSZd1gwjl3VIk34i+G/EniltKS6Keew1FJWbzRi+K4r/5n
	 zoJcN3JpbYciAEa9Y71cMzOq0bHS3lEb0JiJI+ol4oag/tGFh/PcBZNvrCh6mN5z3vScH
	 oXvLHGZDXEZklKWuIo5TOahcK3wmJHkkFBtEIgRORbxtie6DslbXB6ESIQhCZRybJIIvA
	 M2HTqMCshS0JQnRslYbrcEyZ4/aePRHwjONcb/PWTQ8XaGEbvQ2i85d5fuZt5Rc3tNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxT6UouW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3E5606A31A;
	Thu, 10 Dec 2026 15:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxT6UouW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AFDB1F0092B;
	Thu, 10 Dec 2026 15:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917913;
	bh=0OLBr5fO03sFy+7PuOl7zU92IP9PNX0FEwL37Cq3L4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SxT6UouW2dNf/NQJwM5TQ8LUNs04HQG0p9HE4/+S9UdIEYHnXtR7zKSeLKamG5zGG
	 WoapuDttdvtu3/XZaUpPC58qtj6vTZ+Ow+/rgtRPhs8jeVOMx5dEbGnny2vyPavomI
	 RYYMJiaDzoetnSu/APPh1D9gtbCIz9PKUhZnJhAc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 359/443] hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take
Date: Thu, 10 Dec 2026 14:39:22 +0100
Message-ID: <20261210134029.636185297@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Moved the i8k_fan_max check from dell_smm_init_data() to dell_smm_probe(), using &pdev->dev for dev_err(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/dell-smm-hwmon.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 357aad3d009b4..4110c144e4f8a 100644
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



