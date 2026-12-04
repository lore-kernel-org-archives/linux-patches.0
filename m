Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382449;
	b=YZz5ftOmLU4hWn5U8pxxhQK5htmpbWpLtbL1DOj6Pe8j7aNxKR3q9DD4xM2M81ch2KpZ
	 8R+rQt3iw5eKk0pkaFsjsfRhztvrb+1F37zQIteOHfH3bqru4+fNfXMuYmnRZHkHq03MB
	 ZZDsSXkWncfpe+4REov1xVMrB9bsIAmQK2Dolhchd4hjW1fjvCvwA39sYHb24fuATB5DK
	 RdCzJgTn/uWHu6A7uI8qrZ8BC46tqzqSIwmNSPjzt2B+7hp/BG/hpqq3nrDF7wYzKA5GP
	 PXvpnWLu/e3gDdOzxgeF/9KnCrD/7A8ndVVP69s6iIdmBPHxsdZkgo49sj6syWylsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0LOfy+wVqdLVqLdDHMiR3b0USOdMC8O4J4kjjRD1beI=;
	b=kDp2rNmyYNGRmYCrQhV+JeU8wH32evJK5cv/m+rQRlZyD9V/ePznpdQRztdayU2dbJSF
	 HJLxnTP9LqMoPwlGO0mVB69BzgRHm6l08UX3eSRc1hsLydYvupKQsj9+5c958Ne/2URxm
	 DWQu/JnjwKCi5+mv11UVKNJYcOJ6vnKLK2WGZoUupvCrBk7KnMzyJqE12oHjJ1gPLmBG9
	 u5RxGOeOEtDWstC86BI778QFjJ5pZdzjwXhGGQnP2dJX6wiwyUkydH1wPK1C8O91wRZ75
	 /f05fJPYQ1RRQBhJXzJ7aMJgIYtDLgzrYHZJgAR9JV9jN3JJ9+BuJ0+KG0Z5HrvHdFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mCYbH/ui";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D56606A330;
	Fri,  4 Dec 2026 11:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mCYbH/ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099D11F000CE;
	Fri,  4 Dec 2026 11:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382449;
	bh=0LOfy+wVqdLVqLdDHMiR3b0USOdMC8O4J4kjjRD1beI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mCYbH/uiGLRcisweuvyhRtNEF0hDZUH/qgoh+6y65CXXazsbOXmyZI58aoSqnYR7u
	 zjgpd8iFPXpxFcANZQzyCWoqTn2xWu9rlv5tNpLV0F8sZwEK839m230GNgdqEgzmFb
	 MYGQvXlqtmy3l5gRsmTOWvJyvOnpkCKcUgisIxiU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergei Kuznetsov <kernel@phnx47.net>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 460/703] Input: xpad - add GameSir G7 Pro support
Date: Fri,  4 Dec 2026 19:05:59 +0900
Message-ID: <20261204100640.021446727@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Sergei Kuznetsov <kernel@phnx47.net>

commit d1eb0afa9140c740ff29985f9b89b1926b1b502d upstream.

Add the GameSir G7 Pro (0x3537:0x109c) in Xbox mode, connected through
its 2.4G dongle. The controller uses the GIP protocol and was already
bound through the GameSir vendor match, but showed up as "Generic X-Box
pad" and its Share button was not reported.

Set MAP_SHARE_BUTTON so the Share button is reported as KEY_RECORD.

Signed-off-by: Sergei Kuznetsov <kernel@phnx47.net>
Link: https://patch.msgid.link/20261023121314.8024-1-kernel@phnx47.net
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/joystick/xpad.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -443,6 +443,7 @@ static const struct xpad_device {
 	{ 0x3537, 0x100f, "GameSir Nova 2 Lite", 0, XTYPE_XBOX360 },
 	{ 0x3537, 0x1010, "GameSir G7 SE", 0, XTYPE_XBOXONE },
 	{ 0x3537, 0x1040, "GameSir Nova Lite", 0, XTYPE_XBOX360 },
+	{ 0x3537, 0x109c, "GameSir G7 Pro", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x3651, 0x1000, "CRKD SG", 0, XTYPE_XBOX360 },
 	{ 0x366c, 0x0005, "ByoWave Proteus Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE, FLAG_DELAY_INIT },
 	{ 0x3767, 0x0101, "Fanatec Speedster 3 Forceshock Wheel", 0, XTYPE_XBOX },


