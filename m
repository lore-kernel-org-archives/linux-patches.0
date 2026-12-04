Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389030;
	b=MFH2eJcadfrrCYzSQ8USmtvW/25FzZdsVx/pG+MNpGWlT32Kk0JB4+HOWhRu4z8re/KO
	 dFRxlCwVCoHnTCvlO81L3UlouQTMKk30lBGs4kKenQr1bGy7t6Qn86Ga9abP0GArz2pFx
	 p6LJPr7LPeUEqO+6nLG+CVzZZ5Mw6pZgS19YKsLiH0pLHU0Qp9Chj46tWaUGz/im1BjhR
	 Zgsp/Zh1gAoECoL7og1+xpFtuS8poEetaVoPm8UFqusQe+cOzap3EVsepG9URwv1z6uTA
	 RWfebrqfVZXdN1F6C9h07I6LwgJwZqQmDAZjVxrNvVnur0KsjkzCehAHBK+h+uT/qWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xxW39PIYxydjtxrA2pU37II6vHJCDnUXlGXpnw8g5c4=;
	b=TsWyLib5met2rs1NkyTDasxehejduwkh8oGCwcrG9Uz0ASF7up1Tl+ZsCIc++KjglgoT
	 UgMEtuqTktX2j6usDBMTQwHwu4LqZ1sPyFAjZ2G39PjD24swLs8Oii7rgqm09gcXFDv6b
	 IvF4q29PHNuC/HfRAzU6rWh1Ou0l/lJVKh56sxNpSZ0v/mj6aDL7wSmuMC77XF3Auyz+X
	 fQAGqPTH9Z3y4DtyX33kkhkPznzZ4JHfvZ+RbQRqzbE9wHL0m27Rtp/MmGVfhs1bTsCj8
	 Voqsb4MWzn0MKFYMwDMhrMi8epqQYN9O6gO7UfSrvigORDkIXHSsqRTCwufk78UzfSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OaM8tDkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18AC606A322;
	Fri,  4 Dec 2026 12:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OaM8tDkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FDEA1F000C2;
	Fri,  4 Dec 2026 12:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389029;
	bh=xxW39PIYxydjtxrA2pU37II6vHJCDnUXlGXpnw8g5c4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OaM8tDkh9MZpYFduN8RAGTpZTSPAYFnIj0d0TKah4CcpTccRpsHbBX0gtvsVb/TYC
	 Rp4A8b3OF1o+hKsvO0RSWTcx5K1Y3VwVF93y2/nH8qEfyCErLNqoHB0CurTLXpELAr
	 9ZrfYKYfYwdD3hdqzSGIGm8Kup+nkEqQq2Ob3+l0=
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
Subject: [PATCH 6.1 0803/1059] HID: sensor: custom: Set owner for misc device
Date: Fri,  4 Dec 2026 19:05:34 +0900
Message-ID: <20261204100704.828385199@linuxfoundation.org>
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
index 6202a1ac20a2b..23f99a76077eb 100644
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -719,6 +719,7 @@ static __poll_t hid_sensor_custom_poll(struct file *file,
 }
 
 static const struct file_operations hid_sensor_custom_fops = {
+	.owner = THIS_MODULE,
 	.open =  hid_sensor_custom_open,
 	.read =  hid_sensor_custom_read,
 	.release = hid_sensor_custom_release,
-- 
2.53.0



