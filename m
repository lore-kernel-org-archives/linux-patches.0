Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386269;
	b=5VZ2qK0SrTIy7q5oFaB9JSIeQDFZunfsw4jxAcv5NiUzixYUPZQxWOWxwuoN4QevggaA
	 dmxMn3emwf7Mt+KZwHUyySVQPWellDO7XxdLviM4FN3tKbpMiF9mvI/d1MX0OI0cHWI+f
	 vIw0NrlQ2QeO+5WSymUWVjfRCrNgYxqna41OVJO9fBktIuyyDj+j0PCDjY9eJIga0wSZW
	 SOiz2AhzPojv8Ha49X1rFebfiNUfKw/1AmUejPqtUZc9G2oODlzE+DQGr7z59OOmKZ9on
	 eJI9CR9P5sXmSrx7nXkSonvpR9yOTGop5WYJboaTBFYcufBniNBKlSeBXXBayhtZ/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKmZXp5t6ky//McK2FZNgUh/w3Q1LWf68yaaXId9TQM=;
	b=i8IYfO1NH9hgsQQDMt2dgpG/LaT5sWSbwoZp0umXimcIpU2V5VFWAvvRDatwxDvV45Rz
	 +GNWTPqJ/hdf60T3ZXoEpZ8924T6UOr2OyK2TbuXRQog68Vl0/CDZIf3wN05yabHOqh++
	 8myBjD+DFaTQEA9Nu8KQiWZPyYwpc2fKVdMsO8iOBLM9cTaMpdaNG8LdB4N0C/uxZg52p
	 EoZcZN09SZSOpM6n+VQtNsKLRlct5nQILqqFTdb5VJLY8MlXlrP5qXZu8kZlnR8EsBjX6
	 P7nwwtiYNidS9BTCfpzzUfgg+oemFCy1NBS7zsLPnR66iRg7r5P3+X5TRXncYrMksjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwZ0emEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C7E606A6AA;
	Fri,  4 Dec 2026 12:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwZ0emEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1BB1F00937;
	Fri,  4 Dec 2026 12:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386269;
	bh=AKmZXp5t6ky//McK2FZNgUh/w3Q1LWf68yaaXId9TQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DwZ0emEwft84UqJ5jrAKcAZl40S04YpkTDUfQ+Yn+a9l2V9NHe6fZA/cHCtOiTjNN
	 2lQiNpLoXm9Zo3lGTWEFXElRljD09FOlD2sKF+QT6dSL4J+MJXSoADVr4MZrhtT6o2
	 MTZRLjT44r2AODdVm3UVZKwPgsA1NnBvA8VaO4DA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Semyon Maryasin <simeon@maryasin.name>,
	Joshua Crofts <crofts@kernel.org>,
	Zhang Lixu <lixu.zhang@intel.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0891/1167] HID: sensor: custom: Set owner for misc device
Date: Fri,  4 Dec 2026 19:05:18 +0900
Message-ID: <20261204100725.402969700@linuxfoundation.org>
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

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit 452a24b2c2ed95aa246fcb3fcaf74a97a95c02a4 ]

Set .owner in the misc-device file operations so open file descriptors
keep the module loaded until their release callbacks have completed.

Fixes: 4a7de0519df5 ("HID: sensor: Custom and Generic sensor support")
Reported-by: Semyon Maryasin <simeon@maryasin.name>
Closes: https://lore.kernel.org/all/CAM2dg7ewfVJSP4rFyhkCB1Rmd1+X56sAg=eUdbPthG2xrLqwQQ@mail.gmail.com/
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Tested-by: Semyon Maryasin <simeon@maryasin.name>
Tested-by: Zhang Lixu <lixu.zhang@intel.com>
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-sensor-custom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-sensor-custom.c b/drivers/hid/hid-sensor-custom.c
index 635ab761dcb0e..d993e0b2bb65d 100644
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -720,6 +720,7 @@ static __poll_t hid_sensor_custom_poll(struct file *file,
 }
 
 static const struct file_operations hid_sensor_custom_fops = {
+	.owner = THIS_MODULE,
 	.open =  hid_sensor_custom_open,
 	.read =  hid_sensor_custom_read,
 	.release = hid_sensor_custom_release,
-- 
2.53.0



