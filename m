Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380902;
	b=QlSfEKrKsi5vS8Mzjj0HqYNu/FvuCqMP5AvrpUB6UfAB7Oupl0GTdL1c4qU2s30tbgCO
	 nszJ6E+0JxCDcmKodujITxw1Z2eI0UFQo1JhZc3nPANgd03tvT5dnlOaiqThKB9d5PMto
	 FtGdclwuZSN/9lnVFunCx8XyJLueuUIsUGfbvXsYUF7w2QsLh/oKNmjfxYH9wH2fT6UEk
	 VF2z2GEBvpcKgGR8+RhXD9iLpE59iacyBjXpZS4kCVqyYtmodbQ+KH3rp1VzGjLyV3Rau
	 BuMWiNncbk6tDeMDpKy2XA3ZXjOOFmUuubf2IOTPXPOF7w7boDdXTlYLCxGPLUq06mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qS6CCPgGB6AXrMNirTeGPgXOlR5XFsEBaLq1dUFB7f0=;
	b=Qc/zJFO3cl1L4ndoL648T3tIusky4IjZscRvBezPi8EWBzVzm+0STkHY7Zuu6I4Tcqhx
	 +iRo0lbNozftnrED46nnKVKkav+w8roVhJ7Je4UwU+AVnozcINFLGHrN2qs4Aa67AkGey
	 n3mU2RgwrTLLLAXyMxMXpfG0bhSDB+LKrY8MR+DHz5ZBc4wu4Yuz44vl/EIP22Vs4nENk
	 htO9coVNCpRhkAylaNpulab8jyiygbCqG70wXYMZ0/i7/h5b1SfOmCD4nUr3C24WXhnc9
	 2DRjVJQdK8CNB1O5ISPr/AuK0WodHewDwuqSqfsElrzf/4APBKW9gMRCfOXkW1UkkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="S5R/A8+i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B2C606A322;
	Fri,  4 Dec 2026 10:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S5R/A8+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF77D1F000C2;
	Fri,  4 Dec 2026 10:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380902;
	bh=qS6CCPgGB6AXrMNirTeGPgXOlR5XFsEBaLq1dUFB7f0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S5R/A8+iUArWJNdTIyGmvaX3ph1NIG1aya0SYY3DeQCJT1xO7QFkSgj+D6/dU0D2e
	 vC5gMqHLbAoyIPzUV8czusIqA1wlSDFY6QDerwJijoYSpc+fuP+tEbV6eH8LaWEoUQ
	 S7kqmt6UHpwZaqG1T0HC/ggkyeAatmGf6GtXtD3g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xue Haolin <xuehaolin@uniontech.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 472/742] fbdev: sstfb: Error out if pixclock equals zero
Date: Fri,  4 Dec 2026 19:05:36 +0900
Message-ID: <20261204100647.691657064@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Xue Haolin <xuehaolin@uniontech.com>

commit f37d206e145d25607c6a8e920d7bb643d203a1f7 upstream.

The userspace program could pass any values to the driver through
ioctl() interface. If the driver doesn't check the value of pixclock,
it may cause divide-by-zero error.

sstfb_check_var() calls PICOS2KHZ(var->pixclock) which expands to
1000000000UL / var->pixclock. If var->pixclock is zero, this causes
a divide-by-zero exception.

Fix this by checking whether pixclock is zero at the beginning of
sstfb_check_var(), before it is used as a divisor.

This is similar to CVE-2022-3061 in i740fb which was fixed by
commit 15cf0b82271b ("video: fbdev: i740fb: Error out if
'pixclock' equals zero"), and the fix in savagefb by
commit 04e5eac8f3ab ("fbdev: savage: Error out if pixclock equals zero").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Xue Haolin <xuehaolin@uniontech.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/sstfb.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/video/fbdev/sstfb.c
+++ b/drivers/video/fbdev/sstfb.c
@@ -359,6 +359,9 @@ static int sstfb_check_var(struct fb_var
 	int tiles_in_X, real_length;
 	unsigned int freq;
 
+	if (!var->pixclock)
+		return -EINVAL;
+
 	if (sst_calc_pll(PICOS2KHZ(var->pixclock), &freq, &par->pll)) {
 		printk(KERN_ERR "sstfb: Pixclock at %ld KHZ out of range\n",
 				PICOS2KHZ(var->pixclock));


