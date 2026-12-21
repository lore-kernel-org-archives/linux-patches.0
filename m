Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870120;
	b=Aixia/0Y02WS3gFt68o8o5xpgXS8DqTVoLrVx2ciZwV7snBsct29ItmfqaVdgMxvaQtM
	 x6VpCLuQYuo0NED8fqC96nMN/WxWZq5AfQqkQCCtmJhdAONXMERVmj3e8g6HkM9nWiFC6
	 HbM2Uv3VU0rxKhXsj6gzI5kASjqgipilPxUkG9Z4kxkWLAncVh39y6vrBPpJ5z4N/soXl
	 6UTfj5tJaZQ0vpgZAEVDbroJaHtHEuMklsXxZ6EH/82cZ+nW03FDNYP+Verg8yRVGwXM1
	 PyQNMlDrC8h6Hp/35CW5DRUSiXMm8sblNTt2SBG0EUOMkt+MZiZIY+pmO+0t4RN58uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3OSKXhpXx6ftvdO1HNLLSS0YQs1jrQJ6YdXhfMmHz4=;
	b=JIDUgZNMlEU/K7EwlYRSJVRQXOJrK5QmovrpoOnDalalMuhREKxVGI6M38yzaKk3g+5f
	 0OyVKYEJVdxtDH/O6m9iUjbJyWc2oN1OqD6mDIldCyZwJglmLq6ok8DWl9+sdAEmOXLAv
	 Stb3nJaDVRMkiecySN37vpKB1bRMQdYAaVkrhIr+1aAlesadrA7ZIHk4ioeRwgQwPQNPj
	 5tSq9YKtC1DHmsg8hjuwe2hTGSPZozFrO/rdMU8Lo+I9xVHip844qTeADSko+jihOQzSu
	 3Z2oQxHqn7trdFPyD3JEDitkwW6cHjnR1N9XB6GOJMa/18jr+64NEZKebfb6iyokc7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LCBiKzhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25737606A31A;
	Mon, 21 Dec 2026 16:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LCBiKzhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E361F000D9;
	Mon, 21 Dec 2026 16:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870120;
	bh=a3OSKXhpXx6ftvdO1HNLLSS0YQs1jrQJ6YdXhfMmHz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LCBiKzhBDgykp+fs5Qxw1za20CUCEqEcIS7me6Siav2fMepH+o1MG9GAGhuArYfh5
	 9n8/0hL0CEQfJmbY6/xm7m0aaciwuK9a39wq7yY3L6whmHJiRA/52RPHfB/wT2HokY
	 saKUSu1RRfW5LaBMWxtQaCuamWOFX4tWgDOmbioQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 308/336] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Mon, 21 Dec 2026 16:54:09 +0100
Message-ID: <20261221155110.538679619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[ Upstream commit cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc ]

aspeed_create_pwm_cooling() publishes the cooling device to the thermal
core with devm_thermal_of_child_cooling_device_register() before assigning
cdev->priv and cdev->pwm_port.  The registration reaches
thermal_cooling_device_add() and completes device_add(), so
/sys/class/thermal/cooling_deviceN/cur_state becomes writable while
cdev->priv is still NULL: cdev is a zeroed devm allocation
(devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
dereferences cdev->priv to store the fan control value and crashes:

  BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
  Write of size 1 at addr 000000000000004e by task sh/81

  Call Trace:
   aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
   cur_state_store+0xe1/0x140
   kernfs_fop_write_iter+0x1f3/0x2b0
   vfs_write+0x5fd/0x7d0
   ksys_write+0xc9/0x160

The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
uninitialized priv pointer.

Move the two assignments ahead of the registration call.  They depend
only on the function arguments, not on the registration result, and no
failure path between them needs to undo them, so this only removes the
window without changing any other behavior.

Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Link: https://patch.msgid.link/20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Retained devm_thermal_of_cooling_device_register() instead of devm_thermal_of_child_cooling_device_register(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/aspeed-pwm-tacho.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -841,14 +841,14 @@ static int aspeed_create_pwm_cooling(str
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_cooling_device_register(dev, child,
 					cdev->name, cdev, &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;


