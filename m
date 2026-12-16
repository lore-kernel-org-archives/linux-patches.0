Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434622;
	b=BSN4gQGXhta7ad8v5zCxfwfUQTp9UuF5Vw+wZUhO3sgEeOBS2Byf9y8uxNgiN3sy6vTN
	 iWeBnGMD+OYJNus4w4Ygy8+zF+xvEIGHlb6i8NZRz1AUlGphrv+Cv2JYnHPq2qzeCGIti
	 3vJYmsspPtjMcGle1oh5hZeBdcXXxj0i8ggO1rXGhHWvhD5bz4oDYu40F2xEdzIp/l5FO
	 pnOtmR5KvvSvDMI4YSidyjjbl2h1duymfKXTuIkcJC54lvX3RtK0rJNCrKhT/hrctP/i2
	 K9q/F2i/Htf2HgSL0PwsLb3JDts8fJF+hJlG7FUoRRobqg4OY1W4QNcOXrBSEvCt9hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wypyv4r28D02kLpXZYIdTWPNWHSzaWdC9bU6U6h2EMs=;
	b=fN3JXEu5IKQPcxRNFdfnMhObPYKMvoDa0tHbzrKeaJEg1WxovfZTNjsLMddrqgbtvmpf
	 fswZqwXFFcTU86y7q9kLcLT6KdkjVd0oPSGr9MGyFRseoNqKGbgF1JCVWQEUfJJp0HDUC
	 cjJaxaDH3eI3Z8JV/L4TcHmwDblVwK51KeFUAq6kZOjksdr2oXko3wvEetP0ue4hdDxox
	 eouo25Clrj3jHGAv+tQ6wcmtxNaHRmuJKOUOv4iaXoLJb6cXQIGthX+xMayji5tIJyqPf
	 W3RTOs40L0CpU70xKgqTaV2G7s1nJESyFvndielaDcRMyk+MvF/ybLy2nV+ZAO57jiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+KEQijH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12B2606A321;
	Wed, 16 Dec 2026 15:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+KEQijH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AAA81F01565;
	Wed, 16 Dec 2026 15:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434622;
	bh=wypyv4r28D02kLpXZYIdTWPNWHSzaWdC9bU6U6h2EMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+KEQijHGL5+gopwd95X1hwIpkonUUqF7d27O6UsEvNQkEUon3/ewV3N7mjLl1rky
	 ICKwaY/z/xdWR8E3BVQ5ajh9HhYEIWMPMmTDpS8R7bLoyq+qk+xKVEFr79gKzz7g+5
	 whAErijm89lxpFkCd95laVY7AesQ9g9i8GJIP0mc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cong Nguyen <congnt264@gmail.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0372/1124] gpio: omap: do not unprepare the debounce clock twice on probe failure
Date: Wed, 16 Dec 2026 15:41:53 +0100
Message-ID: <20261216145351.729996627@linuxfoundation.org>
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

From: Cong Nguyen <congnt264@gmail.com>

[ Upstream commit f90e53a046cea6eaec0e50efb50a9f3957ba9f16 ]

The debounce clock is now obtained with devm_clk_get_prepared(), so
devres unprepares it when probe fails or the device is unbound. The error
path added for a failing pm_runtime_resume_and_get() still calls
clk_unprepare() on the same clock by hand.

When pm_runtime_resume_and_get() fails and a debounce clock is present,
the clock is unprepared twice. The second clk_unprepare() warns that the
clock is already unprepared.

Drop the manual clk_unprepare().

Fixes: 9df982f1f283 ("gpio: omap: handle debounce clock preparation failure")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Reviewed-by: Andreas Kemnade <andreas@kemnade.info>
Link: https://patch.msgid.link/20261124085231.3696739-1-congnt264@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-omap.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpio/gpio-omap.c b/drivers/gpio/gpio-omap.c
index f646b8513db50..2d50af9d10937 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1472,8 +1472,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
-- 
2.53.0



