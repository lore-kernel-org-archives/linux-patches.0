Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868879;
	b=bUwU5spU9/zw0GuvdlM5JbUexsOE6JhuTBvW3AfuvnDwfvxaEUtePniNQKsQGXN4z/Ur
	 tsm43BrM1aibIbffSzCIO05fXGgVedYeDlhKPMBwdkwIDG9LHQ3dgxex+MVjNsd/gxPfO
	 /SYbh2QRWSsOaVjBVxE2m8FGwipsrIDYIOnIEHYlzBRNHLHL1jimY0nQD1L4x7PYS+j2u
	 B0zxYAfhXVbkUVagaBsg5ypelYXeRRa8upGYkHK5BDf7gdr0B/7Z89KKjD60qSz44hPAU
	 Nnk+OO7HE7HDtNo7CYiRCpnWWtX7MnRmxqZProFJaCb+UIvZ7SQP0XIPh4P02sD5cBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X1vsjkzXgwkMwTtuizxoYpf8Io7xepIWGWXv0BChS6M=;
	b=BHfvAMfZL44u5ZRd6aoe4lRAE3040502ZPXzlxNlfRlbYJS86IPFyYJ4VTw9d1KWFhzn
	 Kob86aJSyUp//PQlqc7YsI27ej9Ket0SHuMq15nCeaolNulLDfssILaANfDd5YLS4zkHh
	 85MUEsqV7ZhWxWVBOsbWCeJzHuAC26nm6Q+djSmSPhhzULKua42TRxXcr6I/4TW9K9yaW
	 9fbc5ECthiHUCvqTifu7STl67MtJdNO7NAP/CysmB/6Yx4mPv+gAIg5Hjoc3FtIPXcAy9
	 pqsgu1eP5R8EoTb/Uz7snf6wnOh6h/+k2X/ZhuzzmBO9Py3Meu3kxQ5VGbqdj8V4wHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cWezGtSj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8210606A31A;
	Mon, 21 Dec 2026 16:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cWezGtSj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57BA01F000D9;
	Mon, 21 Dec 2026 16:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868878;
	bh=X1vsjkzXgwkMwTtuizxoYpf8Io7xepIWGWXv0BChS6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cWezGtSjUiC9tfXhUCNMJ3Ff7r/SxghEGuIr2mGcL3h6zJnpBpqY/QVe1H5fAnwrU
	 +dN03sYKLe+2gn0Z4OkqrZ0OEl98OZI6W8KuIpEHMnFgVqA1ZpvCSfOQeJMn+87hXG
	 3M2B3FgK4j9OpkzJi6nCoGg+KKTgxENI4tYmUJDg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 128/359] watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
Date: Mon, 21 Dec 2026 16:50:28 +0100
Message-ID: <20261221155109.049528220@linuxfoundation.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

commit 142eabff7909fa79c300e09463f4a5c696b621f3 upstream.

devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
yet available. Use dev_err_probe() so that this case is not logged as an
error and the deferral reason is recorded instead.

This is a preparation for allowing deferred probe of the driver.

Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261215125024.2253228-2-stefan.ghetu@nxp.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/imx2_wdt.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -289,10 +289,9 @@ static int __init imx2_wdt_probe(struct
 	}
 
 	wdev->clk = devm_clk_get(dev, NULL);
-	if (IS_ERR(wdev->clk)) {
-		dev_err(dev, "can't get Watchdog clock\n");
-		return PTR_ERR(wdev->clk);
-	}
+	if (IS_ERR(wdev->clk))
+		return dev_err_probe(dev, PTR_ERR(wdev->clk),
+				     "can't get Watchdog clock\n");
 
 	wdog			= &wdev->wdog;
 	wdog->info		= &imx2_wdt_info;


