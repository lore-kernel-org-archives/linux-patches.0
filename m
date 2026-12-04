Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388468;
	b=LsuEhR6IpIhQSEO7j/3+m+DAS8in/B7p9HnaAjqwqGcd5sCvvjjnObxgOimSsELWxl/O
	 UuQZm45H+IZujeFTC/6qdGW/V3GPEm3PRe1Pr0CdtU7oyCgtU6oPqzV0VXZ40Igr27KYj
	 OBskUcnNevEzGHoWogDD3a3MtlB5I0X/6/JEvPT6hfwiLSQP1Ihqmqhpe1/qqYTSlumUM
	 75hZ6DDPyAeq7RacTTT59vNE5ZsaNoH2t67u+vPik66/jJMR9rzqiHbZ+ryzPPcyW+wF9
	 eiwaGmKUWlnUoPIlWFSan+e2Hin7gxJnaQilWIsgLj39cdGVehJs1hXezeK5yVMcA2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8Ulc5+HfmbxuBkGOnMK6o/TtqFbBXvkM/KXjg22Gd8=;
	b=kFJrxjwpGJbfVTgcDcikAG6aMgtyzrX4EtMl/5dk+1TsyIUtZo2YjtFBVs2XUqTEZx/T
	 qBTEWYMpweLq3GwbTJgqmjkxN4VUut41Lt6j6CBo+pLknffCSaBMHubt2v8OCKYt+7ZEl
	 UtUldyNhkqyOvKrDpLNRBh4ABKP2KUnCxvE2evzP1uzlg7Gx2jOsKAxFbenI1OcCUP7QP
	 Vf3YYjTpkOSf9e1G8JAJWj5uDD2R2LdPWHy8ro9ayF7NzbKZhNlU4y/sQqr/3X+N+ZHJO
	 ekx0RpYvbCtRFHHg95bH/JCCVRnmatB8OOojyWrhLsQ4WHfMYYZLq7LUtxle+5vaSAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=idn9jy9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9040E606A322;
	Fri,  4 Dec 2026 12:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=idn9jy9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0021F000C2;
	Fri,  4 Dec 2026 12:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388468;
	bh=H8Ulc5+HfmbxuBkGOnMK6o/TtqFbBXvkM/KXjg22Gd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=idn9jy9NBfsBmgepEV4TMU9oXbS+qK69hqMqntWwUm60MdKPdfOohbuh1OFVAIlaL
	 kVSJb/WTVWyEqGksNuKB8tVvbMeNj7zTlPzHM/CB7FRx/m1lzzgYRQl/luZga0EsIa
	 4uxaAw6A1v5GB8BFpOXoqgDnE15xRQAnLhEfaugA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.1 0585/1059] iio: hid-sensors: fix a division by zero
Date: Fri,  4 Dec 2026 19:01:56 +0900
Message-ID: <20261204100659.306242126@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit fd4c92bbd3a64556e81042ff8d30545b15a3b93a upstream.

convert_to_vtf_format() divides the micro part of a value by
10^(6 + exp).  The unit exponent of a HID field is a nibble and goes
down to -8.  For -7 and -8 the argument of int_pow() is negative, which
the unsigned parameter turns into a huge power of ten: 0 modulo 2^64.
The division by it is a divide error.  The exponent comes from the report
descriptor of the sensor hub, the value from a write to the hysteresis
attribute of the IIO device.

Multiply by 10^(-exp - 6) in these two cases.

Fixes: 73c6768b710a ("iio: hid-sensors: Common attribute and trigger")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/common/hid-sensors/hid-sensor-attributes.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-attributes.c
@@ -137,7 +137,10 @@ static u32 convert_to_vtf_format(int siz
 	if (val1 < 0 || val2 < 0)
 		sign = -1;
 	exp = hid_sensor_convert_exponent(exp);
-	if (exp < 0) {
+	if (exp < -6) {
+		value = abs(val1) * int_pow(10, -exp);
+		value += abs(val2) * int_pow(10, -exp - 6);
+	} else if (exp < 0) {
 		divisor = int_pow(10, 6 + exp);
 		value = abs(val1) * int_pow(10, -exp);
 		value += abs(val2) / divisor;


