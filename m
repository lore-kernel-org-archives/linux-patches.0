Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435017;
	b=xq9e0OnrQMt003wTBhMwQtTPo7EhwdQxQhvSzf1nEk8iMddSODOOM/2blI2e8cVaaJlm
	 w5MpPdxb3hTP2xwiJxnneKjNOlnixVOtCRZL07gmGR3qroMXp+uVawdo16uA9vlc9ilpM
	 GZ+eHv96utCvsFiHfVv7l19hLi+d6bzH2QIQrfVeKlh8Uzl/H54aZLVhMDjmPTU5EG+te
	 BmK7TVKY7IgF/jJbAn8lw/0AkmyXWUljcIDpPm+PRP6Npo7Xzh9MMlbCUzWPPEnHGTY3m
	 yXJO3JmN1o/O2hlA+qIiJQaYgZv/VUwHJvWUDckDwLI9ilyi12dmDXHrtq6Nlz0g2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yC2DykPH4kzmdf8gXaUxddNziKphLMbG1mKCxauRKME=;
	b=zR3dLObkBwTNaQOXAu+EujCLRa+57DBR01b7urx9UdhEgt1U8fpPhjaoCMoCXYlFeaIa
	 fvXiN6GMpO7mY+mwGFvPBvqPCz+26LB086q+ZNq416sruFwg8dw2/m1FyRV1VZ8aUEnRu
	 hQ+HPIxGiU1nzrtmmw3hrpQNFBLnzbVeMZc2S+jzWLILOCx67LnFL92BlMWjwwzseIteF
	 mWLUAXhRmPNtio++E2TgwucmRoEM8CjnQN/81Tkb3xMPh8PeDXkrccmvzAWq/75bKpOqd
	 bCIhg6WM6wdbuHYw5FKXe7N/QJ8FD+AHfbJckgVywr/Xta+FoqXOo//mjiTjmiqS1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zcp4rige;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977A9606A31D;
	Wed, 16 Dec 2026 15:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zcp4rige
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45D41F00936;
	Wed, 16 Dec 2026 15:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435017;
	bh=yC2DykPH4kzmdf8gXaUxddNziKphLMbG1mKCxauRKME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zcp4rigeXcZxi0PGwYUkrSfZ38CInGNUzQh9zuS9BUUaAn2AXMBbVSaAGt93i9WPm
	 L5veqgN+RN6lhXjjMEN7RUw9NIwM7RzbYL/DiFm/j09eM5NFLD4hy5U/vxTHGJkqym
	 B/V6N2cgbJweGIhtAo2zBamUmJCaywjvyA89s4ZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0533/1124] hwmon: (xdp710) export the OF module alias
Date: Wed, 16 Dec 2026 15:44:34 +0100
Message-ID: <20261216145355.847607232@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

commit be2074755704c46160a9962b0c1a187e02f52808 upstream.

xdp710 exports its I2C ID table but not its OF match table. Export the
latter so the OF modalias generated for a device tree client can load
the driver.

Fixes: 35fe06d94e39 ("hwmon: (pmbus) Add support for Infineon XDP710")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/20261203034406.62675-1-hppiscas@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/pmbus/xdp710.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/hwmon/pmbus/xdp710.c
+++ b/drivers/hwmon/pmbus/xdp710.c
@@ -108,6 +108,7 @@ static const struct of_device_id xdp710_
 	{ .compatible = "infineon,xdp710" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, xdp710_of_match);
 
 static const struct i2c_device_id xdp710_id[] = {
 	{ .name = "xdp710" },


