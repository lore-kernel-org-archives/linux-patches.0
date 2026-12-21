Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868564;
	b=4nJPNcqnloE3eTXREwEkMARFGUqSufYPFRQvhpPJbIukX6O6EPNABW76XaQMqZTA4O73
	 Di/1luuX1prm0xA3JpEjj1wNtIOkpcs75eXnYF3UTHclHg016aJ4UgWkaXZK2v8sI998O
	 Dtday4nAYz0F4y9oB93RRA5F4D6TWlOTyy/Bzc5xT1k9eI7qM9TIAkuszv3Q7x54Nji7N
	 IL45GTyW9f6ZT4Mts9IxoK9uFyzUhpIFfsGfCG16NTKeTlhB1ZGGjWbuut8JBK+2K2JuJ
	 GeBflLiTLjO8XmXlfOhsh1bV/Kbbf3IpQ5HcN1wtxh8F9JfiRbYGZ508E3m27PaVvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CUw9sGnAj2Fh8C2sNy7uWfD759zaOUBID5bffM4mkfg=;
	b=Y/nhQ0S2mUcolV/AIUxGDZa/TNjgBXXbTz3sPwWhykwydq0nGzwzz2YxdsKfGrA5WL86
	 qQMu1d3+a63rHlkXiPpgMKPQl2/ycErD/0r9ccfqigFaYnwoOlkb2CnU0Kmn5gJDo0BEI
	 tU04cG9zilYRU2wFL0cEsqdOvvronVblIp9JeUC6SU7Pflbn42BayHh7BBmjEg24ugPDB
	 MR5iMVZXkCSzDNgoivsjg38T3ApcMZck75IUPxnmJL1jPgldgVW20O6DylrLW2/7Ofh+q
	 9SI73LIsCLO9QXwRmaDpz0O1UpR1noP94lyA0RT42v/FZk2AJ+BVr9nyX1PvpBfY9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HLJGrIK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573AA606A31A;
	Mon, 21 Dec 2026 15:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HLJGrIK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CF01F000D9;
	Mon, 21 Dec 2026 15:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868563;
	bh=CUw9sGnAj2Fh8C2sNy7uWfD759zaOUBID5bffM4mkfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HLJGrIK70gJD9ad5KlhOyKsDksau6DRK/1WbJj25v4It5p9AxgIjAzCEy0QOcfqM6
	 fGA9orb5FlfucovT6IfojFufe9WQ9PYs6OsuYXYogbHxsD2I7dbgstIfzkVThMrRba
	 CEbPRPIXhiFtjmq+G3oJ2eQnK5AqW0+S6Ye95E5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 047/359] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Mon, 21 Dec 2026 16:49:07 +0100
Message-ID: <20261221155107.106407420@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

commit cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/aspeed-pwm-tacho.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -841,15 +841,15 @@ static int aspeed_create_pwm_cooling(str
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_child_cooling_device_register(dev, child,
 								    cdev->name, cdev,
 								    &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;


