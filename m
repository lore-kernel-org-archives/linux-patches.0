Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435096;
	b=kmwMZs/29p6KEjhdhX0LqpR/7sK52JDUJKuV1lmdWhMjdxmJx8ohiu6w4+KSk1VwLEaP
	 l/3/lWtqYTS70Iv3uSKdMhfZzBQ5zy4E7YE0dieZmRXUgq1ZVec6ZOVXSJNwwS/DcDgxh
	 tAYpEvODPqOosFKQjWabzTrsbJ1vG2qeB/g86yn3f/5+mBe7bW+Vi+W4cj2D669FzIen+
	 HRungNzwPEztFm3liGyUeg9CaX51D809aSgGEP4pTAx5dc7mUR8rHLdX1fGeqyK50dOLo
	 W8jWGegonHBwu1fzvDw9S5CfchKoWUqjeBBG6+pTNRSRwE1fgtJOe9ibZyjYzNOOc/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/B0ZioMhSpTDD9WFmh/JtX0KDMEHDbQjwE/SykLd8E4=;
	b=BF+Lo2MzEr4Fdqm+S+MGlJTdGg6DnAAGF0mTq4J8t2xuXvBmxMfI4hKa1RjWDdawVHZT
	 Yo9Hiz7HHera9Yn1VEAauOWwL9T1u3uTuZdsSRrnOujkmdxu5xbFG2WotDFtQyotvC+yJ
	 iXQKoQdTuX8XRsJw4Tessa2iRNfpI/E7uAqTLBJ37kSb/9THmiAIGsdeL4/vTaAVQQAPv
	 jnbN7uymlxnlXSwWDeEMgoBaSpTs5YIGhVIwAO6vx4vyIcCX1DoPDi3gUp8sbpObtks2V
	 xbtqXgJdn2PJlB9elmrt0MgBLljtxbNVkw+bAXn74PSpFLixOXYjaq71WqZ25HUc8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="o0G95H/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B8D606A32E;
	Wed, 16 Dec 2026 15:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o0G95H/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CB81F01566;
	Wed, 16 Dec 2026 15:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435095;
	bh=/B0ZioMhSpTDD9WFmh/JtX0KDMEHDbQjwE/SykLd8E4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o0G95H/l6t85oDqlIaM6nyBQBggL2+NtbSMnFFD2Bzi1FEK7lNCDlALsGvAS0qzkZ
	 VaNnHmoGkqZNWRRipP6uLsTERg8WE5RxMIMX1SB5zEDbLjUIkbXD6ZutmC4Y3TCLss
	 j6PgKuG1yJ1oG1ChaXiEx4/xKjttddEEpLaRzAeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0540/1124] hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes
Date: Wed, 16 Dec 2026 15:44:41 +0100
Message-ID: <20261216145356.036657480@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2030,13 +2030,13 @@ static SENSOR_DEVICE_ATTR(pwm4_freq, S_I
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
@@ -2049,13 +2049,13 @@ static SENSOR_DEVICE_ATTR(pwm5_freq, S_I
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
@@ -2068,13 +2068,13 @@ static SENSOR_DEVICE_ATTR(pwm6_freq, S_I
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
@@ -2606,6 +2606,9 @@ static umode_t it87_auto_pwm_is_visible(
 	if (index >= 33) {	/* pwm 4..6 */
 		i = (index - 33) / 6 + 3;
 		a = (index - 33) % 6 + 4;
+		/* No auto_point4_temp, so auto_start and auto_slope move up */
+		if (a >= 8)
+			a++;
 	}
 
 	if (!(data->has_pwm & BIT(i)))


