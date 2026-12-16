Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435120;
	b=WRiSuG2tdfdcH1pD81NXdvjmOqbJ0sI6MY7ywWjnU3zXYL2inIbh6Gk6LDQA4tfbiAQe
	 GrjGYc+gwsUT0q44Z1XrwB1jXaWBUTiu+Wrf61Pd0kHdCP7PsJckIF46YXZ7ALT/bCogr
	 NZSe2GvKhj6d7lF1JF4kS1NWykBy/8++VWRB317neJXDS/DXYQhL2brr196vj9F9IvKLo
	 pNz+8JL6JFGMbddVIZDuIeK3NI95FgN0p5LUsAhZgMKo2ZBT6nc4H8G/lQdJb4tT+aVmg
	 MR0HwTorACBYm6gnTBrSgQZ0w7w27SrsQZr+go5UgSzs/+DmSdGRpg9YlZE4S27AT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ePE+KD+UTrsh4HnbDYwVUs9SOor7/HAJaknafYRMU5g=;
	b=4l3YcZzGK4O7B6G2OIC8/2zGyjFGhpBRr/RSDN6pNBdVv0BJEW5UMId1oaQ9dI2jMnSI
	 QI2T5nrGMivifCFrHw6TQpc2NtCQZKeh8/JvEHjAERi7R8MzajY6lhFvZiHD3318ShWay
	 c/SfMSn0LZ7FE2Kw/+2bQqawV87tMKP8cVgI/ZZvDUroI1/fWf0GMs8USw9S/nVIrD/HO
	 owdoZBX9LD6l6yn6dBaV4vgB1z+wIqmdKHWINplcC/groimww74/ddhALGyU/L53fIqWm
	 Z943IpLLqkgIzMvSQ1T6M4hbcctUpCBH4HvlYH+2iP7VMleAGaSFYFhm5mXBc/oa1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LSzb2FJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A9B606A31D;
	Wed, 16 Dec 2026 15:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LSzb2FJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F8A1F00936;
	Wed, 16 Dec 2026 15:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435120;
	bh=ePE+KD+UTrsh4HnbDYwVUs9SOor7/HAJaknafYRMU5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LSzb2FJztBVUD7KXexFp6c2XZCCMEd/nBuLn1llfCwmZ14jlCV0R9qHV/8CpbMumz
	 WegkvIW+mbYJG9mOvgqIr7K3lfi+/Y/9+OWRbGwqzo0Nn0SjWNk8dPtZJ7/fua77dq
	 UTo/3+vJFiRTVCBh4+DgSPuSdE38VFlQL1AjrOa8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0588/1124] gpio: sysfs: free the chip attribute group name on unexport
Date: Wed, 16 Dec 2026 15:45:29 +0100
Message-ID: <20261216145357.322228222@linuxfoundation.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

commit 5ba3a9580adaa9ad1cf7b0af497934f3d7496307 upstream.

gpiod_export() allocates chip_attr_group.name but gpiod_unexport()
never frees it, leaking it on every unexport.

Fixes: 4fa93223e03e ("gpio: sysfs: export the GPIO directory locally in the gpiochip<id> directory")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Link: https://patch.msgid.link/20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-sysfs.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpio/gpiolib-sysfs.c
+++ b/drivers/gpio/gpiolib-sysfs.c
@@ -959,6 +959,7 @@ static void gpiod_unexport_unlocked(stru
 
 	sysfs_remove_groups(desc_data->parent,
 			    desc_data->chip_attr_groups);
+	kfree(desc_data->chip_attr_group.name);
 
 	mutex_destroy(&desc_data->mutex);
 	kfree(desc_data);


