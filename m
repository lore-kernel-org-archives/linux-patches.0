Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383061;
	b=KAq/eH1bYDfI1LzAUIWZtfBKZcAfMdLHNgdC3R220HGhZG0B/6vgPueJPnuHv1NvVrwx
	 6mHLj5UXYutBXK6zUURwfUkU9m122TI3Q1XiRtdW74/47wxpLbJMJAlvJ575wCSkckorP
	 0phXN36Ro4qRVGFq6+tri9Kjn2WRb1J9w/3KujYE0oHWDMTJkReOKdX/aYJZ6CRJX9VsN
	 f+aMPWup7dHwpUt2DDQSYCRzWTlzgXuffBLwy0z7ViHxvL559xTfZXkFS1T9aA6R887m3
	 C8R8Rj9Fl0ae+jd67bGH0uqa5Vm/yq31vp63kqAVaU3OZ4L9hOYKjwCQMJgl0aJRKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c5rxO+r9T6gJzkNZKFvH+zZ96hg9WDzuYil92hkV/2s=;
	b=K2DqDCwSH5GKsKMkPFnbz3KMJd0TaV/p07b+XkJ7ceSaFM+D7QiZKEDkc2m6uDegA2kY
	 ufO4wutSiNr698ctsUmxEhojtl8bG2NGwlOlvqvMmrWU7L9pqK4eqYFGCyi9C2bIQeXc/
	 k4Hbhrx35Otdd1XXQo4Ib8mLoou9czeo4q4xRoXGPL+hjlqY2tMl2r6Vd/02nqWDobjX0
	 3PYyiOEI+rD7rIrtqZuPlQguq9G6UCb0u6PJjy2vHcKUQKmmvscfjGLa5+oatwYmmauzb
	 1sqALIco04YHwVZDQB4erEBNzt2HNlXf2SB0Auro/uvmf+HRSFP4VwLBBeIoRj9rixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5PBYE0a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0FC606A695;
	Fri,  4 Dec 2026 11:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5PBYE0a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B8E1F00A07;
	Fri,  4 Dec 2026 11:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383061;
	bh=c5rxO+r9T6gJzkNZKFvH+zZ96hg9WDzuYil92hkV/2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I5PBYE0aYPUq3XBXjrsnsEgt6JiThIeihb7CEwFTXAirnnWJu59B+qHSjtECFKpzs
	 CPNYWfZfnJ9WcJ9osZdsTKRYBQkoYutZJUwfbEpwEJBI0dKpc2omVEjkRPcOguE9AD
	 i5XBOo8vGovi58jp1ZSMORdvl8IVCgct2wAmCRYs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 676/703] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Fri,  4 Dec 2026 19:09:35 +0900
Message-ID: <20261204100645.791423970@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit 73d857b33cdfaf35f8d3f833b36745d91c18db13 ]

In nct6775_probe(), the nct6106, nct6116, and nct6126 chip cases leave
target_temp_mask, tolerance_mask, and speed_tolerance_limit
zero-initialized.

As a result, reading pwm*_target_temp from sysfs always returns 0,
writing to pwm*_target_temp, pwm*_temp_tolerance,
pwm*_crit_temp_tolerance, or fan*_tolerance clamps user-supplied values
to 0, and pwm_update_registers() fails to clear existing tolerance bits
in REG_FAN_MODE when updating fan control modes.

Initialize target_temp_mask to 0xff, tolerance_mask to 0x07, and
speed_tolerance_limit to 63 for NCT6106, NCT6116, and NCT6126, matching
the hardware register layout shared with NCT5525 and NCT6776+.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-76f191d0-4c79-4982-887e-e5c9a2ed7136
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Dropped the extra copy of the fan_from_reg13 case hunk (target/tolerance init) that the upstream patch applied to a second chip case, since that context doesn't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/nct6775-core.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -3531,6 +3531,9 @@ int nct6775_probe(struct device *dev, st
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
@@ -3607,6 +3610,9 @@ int nct6775_probe(struct device *dev, st
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;


