Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443284;
	b=s8wDnMihUW3+b5vW3/rVZN30SHT5udk2Rh3ewdoQ88mXB6iOcdu4S9NZa0av311YvcZF
	 Gawut2Xohw6cqghjE6Hz5cTyoG6s2OjiX5+uEYhntsTgBJ3nMkUu7DvnTrPrpNTwkN3+v
	 MSCbetlZFe6rQujmXMBCHTyNRR25aPjYc2owVQcJvkbVuDDehtCc7IApx4U3rXgviDYAT
	 gqCNwjuEk8tBMgpO3f3DOxyaH8Vbt3+5zhBNt1rlgfPp1gA1ZU/wzkbPoasfhi6qNBFwK
	 utDWrRqvT2x1aBccKuTokJfYxGh5k45G8RB1dOlRCMmeSElYocmQorvFaX5Syc+eyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lcj8bK7WejugbkcPL/tVVd/LqFQp0hpzbFUPxgTmPGw=;
	b=Va5KUX1UagQRXsQvWHj5l0tfECtQPIGkeH2PMZN4AI4ZeQ5puWOuRsU+HkaQmLn50pcj
	 qv4bV8Es7SjJiBeRvHShIj+rUYcEYtqXOs32F90v3fjmrKoe/8xmCE7IpMXS4jAAxFjZF
	 py9l44eDa4AB6iskhGaqR/egbY6jJlB0KK6K5N++7ZAAiV8CAZQhDOzi64AAJR4bJciZy
	 Ja8sTsGUQ/ZySa9AM+HmZDGNDpjjKhbecUbTt1Bd9TDAEgMfqW2xSAAr7h7ZG/r4xNtkx
	 QfuxkXTl7Utf96kawEpfhVuiRgRe5/wBl138AbIHcJ6Q7WixBtki7mb2Msqyh3ZrR0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=djWlegeD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E545606A31D;
	Wed, 16 Dec 2026 17:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=djWlegeD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B441F00936;
	Wed, 16 Dec 2026 17:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443284;
	bh=Lcj8bK7WejugbkcPL/tVVd/LqFQp0hpzbFUPxgTmPGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=djWlegeDWICgZpPKmiLfs23Vcm4z20MWLhGDpBETotNLKluQhlo1KzIPfIbUOjWuS
	 4l2iU4V5ZpE4OShgZ5uwjWBksbNnzVpW4y2a+21+VT6+8twGovtOiV4uKKLnkRvEIp
	 y9BbnApvTfDsOGfYGuKhG1+QhA5esk/uKNFSn06A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 332/631] hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes
Date: Wed, 16 Dec 2026 15:48:28 +0100
Message-ID: <20261216145302.924136310@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

commit 36b9745b10b71dd94ca5fc856f4ab49e5ce0439f upstream.

The automatic fan control attributes of pwm4 to pwm6 have two bugs:

- The auto_point1_temp_hyst and auto_point{1,2,3}_temp attributes all
  pass channel index 2, so they read and write the trip points of pwm3
  instead of their own. Writing pwm4_auto_point2_temp changes the fan
  curve of pwm3, and the pwm4 to pwm6 curves can't be read or changed.

- pwm4 to pwm6 have no auto_point4_temp attribute, but
  it87_auto_pwm_is_visible() maps their attributes as if they had one.
  pwmN_auto_start ends up on the auto_point4_temp slot, which is hidden
  on chips with the newer automatic fan control, so pwm4_auto_start to
  pwm6_auto_start never show up there.

Use the right channel index, and skip the missing auto_point4_temp
slot when mapping the pwm4 to pwm6 attributes.

Fixes: 2cbb9c370fe3 ("hwmon: (it87) Support automatic pwm control on newer chips")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211042431.787217-3-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/it87.c |   27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -2018,13 +2018,13 @@ static SENSOR_DEVICE_ATTR(pwm4_freq, S_I
 static SENSOR_DEVICE_ATTR(pwm4_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 3);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 3, 1);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 3, 0);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 3, 2);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 3, 3);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 3, 0);
 static SENSOR_DEVICE_ATTR(pwm4_auto_slope, S_IRUGO | S_IWUSR,
@@ -2037,13 +2037,13 @@ static SENSOR_DEVICE_ATTR(pwm5_freq, S_I
 static SENSOR_DEVICE_ATTR(pwm5_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 4);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 4, 1);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 4, 0);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 4, 2);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 4, 3);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 4, 0);
 static SENSOR_DEVICE_ATTR(pwm5_auto_slope, S_IRUGO | S_IWUSR,
@@ -2056,13 +2056,13 @@ static SENSOR_DEVICE_ATTR(pwm6_freq, S_I
 static SENSOR_DEVICE_ATTR(pwm6_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 5);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 5, 1);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 5, 0);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 5, 2);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 5, 3);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 5, 0);
 static SENSOR_DEVICE_ATTR(pwm6_auto_slope, S_IRUGO | S_IWUSR,
@@ -2594,6 +2594,9 @@ static umode_t it87_auto_pwm_is_visible(
 	if (index >= 33) {	/* pwm 4..6 */
 		i = (index - 33) / 6 + 3;
 		a = (index - 33) % 6 + 4;
+		/* No auto_point4_temp, so auto_start and auto_slope move up */
+		if (a >= 8)
+			a++;
 	}
 
 	if (!(data->has_pwm & BIT(i)))


