Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441399;
	b=bsFKH9VI5jrUKWTexeICr1NHTaLopDAe29v3CZCrGhwriI5mWFelv2rnaa4BM4V4Xm2b
	 gjtaqicvoEC1p+9WdgHCy7LYXGjvqzEX2d0op6FLxd0ZkY5+/w7foJkSz6jvFpapIxhrs
	 kBc9lSxKtJWaahFHXD5QOG6v/9x1fK2EmnYYu7nkaFYGTsiiS25EHjCv2Bjp5GDJHA22v
	 qRIZ8PAm/XYy1Mow8tmZwUwESuyv/elZlJOxgpRxjc+kBTDqK9byCskZdSk92bAdjxIOA
	 iZGMOSq9XLQMb3U9RLrLzMTWdM0na0Icl5zQ/XJilOrWBeQsvgtY4Puab0j/O8IizNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsM2wC0K7j6sANcVBZUPXAuAKzZ9JH2Doq+ZmfmXW2Q=;
	b=r+q329G0sgoo+6ON5eTyE9t0MjUyqzJFEsHyCjgjJKPJDlITyFrqmgDNM63EsbYcwyyB
	 p4Dl7xhzyepWLxQdDIv77cU3VuxaHdQekDZjdsuziayVyYSKfp9XZlmXCzopnah0/WH3N
	 RExKkIuxnUhnFMkYH30Y70CFFBzOY3+zIQKamNr56fd3D3Rzzc9Mb+I+4wZWQH8bRG6uK
	 +lND6m2nH4ixPj6FJcj9F38jTOceCWDzAR4iNsq8j/XuXhK70/fEj3VV9CSS9pVWCpXPS
	 ENle7BrOM8y+Oi/a5JU0W0ihgYDHtbGca7kBQt//0v4UihRDxHG7yOFu4bchJ0zW+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=umm4Ua8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E5E606A31D;
	Wed, 16 Dec 2026 17:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=umm4Ua8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9E71F00936;
	Wed, 16 Dec 2026 17:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441399;
	bh=jsM2wC0K7j6sANcVBZUPXAuAKzZ9JH2Doq+ZmfmXW2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=umm4Ua8bvchuX5GtdBpafnwRwfOPKKgoQikzUpbC3Kh4hqEUodMk2qHM6/18KgrtS
	 6rhMw+FAspkBeGfDTxDlrmRVuiPh6q3YenPNC+mynAiMIivabHkHnBs0tVhscY919h
	 B+SyKEqVNrM095eBprA6yYX8vDl5rVG/v9nGZQnk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 410/747] hwmon: (lan966x) Select the MMIO regmap backend
Date: Wed, 16 Dec 2026 15:48:00 +0100
Message-ID: <20261216145317.092269659@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pengpeng Hou <hppiscas@163.com>

commit 432dccc439e82c8cde4ba5e52f820ae356564229 upstream.

lan966x-hwmon.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SENSORS_LAN966X does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: c8f55be4a1c7 ("hwmon: add driver for the Microchip LAN966x SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/20261130132053.82864-1-hppiscas@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -909,7 +909,7 @@ config SENSORS_POWR1220
 config SENSORS_LAN966X
 	tristate "Microchip LAN966x Hardware Monitoring"
 	depends on SOC_LAN966 || COMPILE_TEST
-	select REGMAP
+	select REGMAP_MMIO
 	select POLYNOMIAL
 	help
 	  If you say yes here you get support for temperature monitoring


