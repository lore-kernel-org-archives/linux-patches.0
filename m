Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869546;
	b=VmfWySt1YBX99CWdg7yKZ6YQ0LA+QJ4YDUY1pzhQEY1YwexGWeJKNxtlJKWHOvIPe2EU
	 79lwwyvbRXDk7Hr+xg65K9+qUHxpuGGn3qSpZcaYQ8iS25O/G0Dy7HjoV6IjAxekbpPqv
	 2xmXJ1/QAXeKsyLR5aGi7KRctCPdLyRG6+awhX9t798K8qCfnqF0tUcu15VYU1NrZ7pbm
	 HZ5N1UR6+x0jv0TQlzOE+qHTFN33HrH0C/YGflxdcgMnqi9ybQzBeZ3g6hfff5cBz8Oof
	 fy0V+Pc339hZqYcIQgsqmHbgqEHsGZTRA2gWAyYoqjPn+Uv78EDKSvPT9GudsFLUbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZlzYJ5lfhJT4r7E8VSWbBjhOummV24+PnldOLQOlkqI=;
	b=lNEG9eo5dGMLr5R6o+VXPGCtS9fsGx9tWtbIMjSEsctu5Ta4FNaB029Wp268yZAWriSM
	 K9wPmnLNjIYKIU+F5k0HM5TyTvp6XshRetm8EcZnxRZaGB5o5pvnGDOS0RmQZk8PFzTpP
	 Ax1ZgN/49jX+LncwOpqSPgfqKwQmsTNQ35MEVsh40sg3fF0MnXSrcmxnFDsEXn916HUmv
	 X6fW/nDvnRRb9oi1iX07J+y0weU8w9dAKWYAtUk6bjQ0/pfRtpf+ALhM1GectTX75dDPT
	 8UMHa9v2vRhyl7aihQVMgeDyI4BXLMprh+Q0S28QX2lDA4oMQ8YYVA2aPNqnh8Wlb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F9lzUlkF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE510606A334;
	Mon, 21 Dec 2026 16:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F9lzUlkF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576401F000DA;
	Mon, 21 Dec 2026 16:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869545;
	bh=ZlzYJ5lfhJT4r7E8VSWbBjhOummV24+PnldOLQOlkqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F9lzUlkFyOxuhyXoZTuFZe751v8NDiBzDHVcGFwhKAMFdbsa9e0uNL8ew/TYJSRz5
	 idyhzSl+wCjEtNAN+0SlcX3hBUxWa79eRzMRk3YLYv/rHUNVdUGjjgxeHSF5m3Vzxm
	 kKYm/rLWmeho4QsZqxd0q5mtd40chg5Do7/0RU8c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 033/336] gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
Date: Mon, 21 Dec 2026 16:49:34 +0100
Message-ID: <20261221155104.091963331@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 9c028d8718fce795bfb9299bb040179a8b135af5 upstream.

IDIO_24_COS_ENABLE uses bits 0 through 3 for rising-edge IRQ enable
and bits 4 through 7 for falling-edge IRQ enable.  COS_ENABLE_RISING
was mistakenly defined as BIT(1) instead of BIT(0), shifting rising
masks onto bits 1 through 4 and colliding with bank 0's falling-edge
enable bit.

Define COS_ENABLE_RISING as BIT(0).

Fixes: 1a200a396617 ("gpio: pcie-idio-24: Migrate to the regmap API")
Closes: https://sashiko.dev/#/bug/linux-edc9fc3f-4844-4c16-94ba-28edaaa120c9
Cc: stable@vger.kernel.org
Acked-by: William Breathitt Gray <wbg@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-10-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-pcie-idio-24.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpio/gpio-pcie-idio-24.c
+++ b/drivers/gpio/gpio-pcie-idio-24.c
@@ -71,7 +71,7 @@
 
 #define CONTROL_REG_OUT_MODE BIT(1)
 
-#define COS_ENABLE_RISING BIT(1)
+#define COS_ENABLE_RISING BIT(0)
 #define COS_ENABLE_FALLING BIT(4)
 #define COS_ENABLE_BOTH (COS_ENABLE_RISING | COS_ENABLE_FALLING)
 


