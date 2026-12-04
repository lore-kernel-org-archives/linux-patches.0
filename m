Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388220;
	b=YFVZI/epLaXs/s5XYZEFJGPvr29zmGplBq4oKm/Gib79mKDyK7uL7vhWCbX46Z/XT0L6
	 ICy/ZrJY9dUESHc35Ef9L+Ft9uMtgpPghGtKjcs/9f6PBQZLzjyMAaVcKEWUhpZAScKLu
	 Zfpq4UA5UWNF4zLwvUO7tjCjE7l808WvDPeiBje5gneMDrDR9M+8VSzIhX21JTUPsX9Ld
	 85P649vpBDfVW1hHjEy66JP9pKBnBNPJKWqYIZGMRMnnkQeGuSA5+BOgWFhN3EaH5tncm
	 dkS2KUhdy4mqprk5kwzLR6secdpBPgdqbaq/V4IrTke+fpm1Vd7CKs4hfWY0BBE+TVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V2WcNZkGUOCB/eeIePw/Zcmn2rJBq9P2437ERG/VVJ8=;
	b=KAMnPFto+1gC+2KyRkzMJOYQX+ok4g4NpnzcfRI3SfABB/aI0LW0WruX+Nngl3nhXmNb
	 glRqs6ICb3QsHgFUH1LdM6I9L4yhw27irCBOIqPIEornu9MJkGxuNh0tEUVKGPMxLHdli
	 dPUxUpRBMiIQo1/lRfeSc8pxmWhZD7qO5C/NI1CcBQMq5rlKQ229I5oW/gx6m+bBg0Yr0
	 TD2qGA7LaiZmvaB4qW5ywz96ysxVyGKWVkxeyYUS3jp7Evbjnemo0zJJuwKJP1FdXUxfw
	 3590ld7SvrKdWyIW10zAhVhY5XxjWg6ES0YxHmiAik1leb9V+0ee1M/PfXL+OGmwVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DS/LQfDj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B40F606A322;
	Fri,  4 Dec 2026 12:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DS/LQfDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BCF61F000C2;
	Fri,  4 Dec 2026 12:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388220;
	bh=V2WcNZkGUOCB/eeIePw/Zcmn2rJBq9P2437ERG/VVJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DS/LQfDjRJ0lfK7qMt5ZnMbGBg2i573Z/+dgEf1zYgaf29uIJwOssQjj5L8x+dZRt
	 bqfwRog0x5Q1D6Gmw2GGetYyNuF+UcOCXjuEGGB9FA1qedn9upr7bZY8tm+rz+ysEC
	 MuwoE2+hqkE0xXJVMem89fwTDOfOOgjlDvBHAs+s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pablo Mazzini <pmazzini@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0529/1059] hwmon: (sy7636a) fix negative temperatures
Date: Fri,  4 Dec 2026 19:01:00 +0900
Message-ID: <20261204100657.923076277@linuxfoundation.org>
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

From: Pablo Mazzini <pmazzini@gmail.com>

commit fc8519fab34e162b0c29dacccf73031820878917 upstream.

The thermistor readout is a signed 8-bit value in degrees Celsius.

Fixes: de34a4053250 ("hwmon: sy7636a: Add temperature driver for sy7636a")
Cc: stable@vger.kernel.org
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Link: https://patch.msgid.link/20261108093602.329554-3-pmazzini@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/sy7636a-hwmon.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/sy7636a-hwmon.c
+++ b/drivers/hwmon/sy7636a-hwmon.c
@@ -29,7 +29,7 @@ static int sy7636a_read(struct device *d
 	if (ret)
 		return ret;
 
-	*temp = reg_val * 1000;
+	*temp = (s8)reg_val * 1000;
 
 	return 0;
 }


