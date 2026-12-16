Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436154;
	b=B4NMcgCp6hLOQLFmhl9Xncikhuel8QEsZMhdP3b7UrI1PTu7A0Xz1oR75jXjZqv9gzKy
	 SxJM8oeTJzpXkXFiXN7yXrFCSajmaBqLg1f6g2S7RtC9bBZX3/PTla1PW2u3+lqYDbWKN
	 YD4bzZfe5XhaTsEvjnHU/eT9OB0LOfO7pvGoP7TjE5ZChAoy23DGFmdRLGM5J+/NAwGcz
	 jnd5WhjWRMlzr9khcE0+20+vlxE3aSRU4SpLB+M86POl/J+8F/eGh0ql0/J2R4nypGJtd
	 NcCrbSNthFWfZ1hf8/eIv+EoZg+yguxXdGZHdb7Mshngmi5FajhgsIYXpQ/QxCjRQCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/JYbU70HlmT9/+eS+8RrLXan2Y+ZAV+yPqdk/+j+0r8=;
	b=0PG/7j1RvX6fCNHKLA9Wf5H7qlGNCmIUbvBBDEYJfh5HRRyFEksgNIiXQ7wUUi+pmhQV
	 C2oHbcBJdEZiNbIK1znCCWucr5w+7M6TiLSNBpmo6L3GUKG4dvaELSGm4bEubMDzivHp5
	 i9xNy0Pxbzy2UBic2CizRwippyqLaafx/mVpvCR6eOzwRprycMORNHiEitGNxcN1H96jA
	 XPryiexmcxiRSTmybBJhWVEeUOTaX0b7/ZzlZD7lnRMtGDVPGgyMbRhhIUBBa2+38OKJn
	 BKuWcuTwN+DBEsr1jAWfPMeg+UZbrAbvwv3nrmwaRzUxg091sKVDA6heOw9OnJH6B8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N01Y0LAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F30606A68B;
	Wed, 16 Dec 2026 15:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N01Y0LAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A691F01567;
	Wed, 16 Dec 2026 15:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436153;
	bh=/JYbU70HlmT9/+eS+8RrLXan2Y+ZAV+yPqdk/+j+0r8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N01Y0LAZPb8hryVfnlY2CGbOKc7sL/lzLH320MnPY6djZxLSTS/vHP9Dodn7nrCBP
	 ImbHY1wAPHilz9QZHxpsMO+NzRF1ca4NPX7Ek7d+wIi02P54khjMgROe6IR25BX742
	 Y2csPYaqviheDNBfBLzxxgHiIdQ8q/tVpzta7j+Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0955/1124] watchdog: aspeed: bound the pretimeout before scaling it
Date: Wed, 16 Dec 2026 15:51:36 +0100
Message-ID: <20261216145406.735401484@linuxfoundation.org>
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

From: Liu Chao <liuc63@xiaopeng.com>

commit 62d7bde5363b4b7c0b4a1284662e3a4324c453f6 upstream.

The driver stores the pretimeout of the watchdog in a 32 bit register
field as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;

The pretimeout comes from user space, and the core only checks that it
stays below the timeout of the watchdog. The timeout itself may be as
large as UINT_MAX / 1000 seconds, because the driver advertises
max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
bit type, and the truncated value is programmed into the hardware.

Bound the pretimeout by the maximum that can be scaled without
overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.

Fixes: efa859f7d786 ("watchdog: Add Aspeed watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://patch.msgid.link/20261211101656.1859897-1-zhugl3@xiaopeng.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/aspeed_wdt.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -228,10 +228,14 @@ static int aspeed_wdt_set_pretimeout(str
 				     unsigned int pretimeout)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
-	u32 actual = pretimeout * WDT_RATE_1MHZ;
+	u32 actual;
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
+	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
+		pretimeout = wdd->max_hw_heartbeat_ms / 1000;
+
+	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;
 	wdt->ctrl &= ~m;
 	if (pretimeout)


