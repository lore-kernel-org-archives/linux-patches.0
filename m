Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382373;
	b=Gm1Tgw3QYsLYtYo9to3iulIYcKhI5J3cIZbsTfWSpqbZH8nIOlQlgU2QEH+N7uIlwMKl
	 yQREufy2wwKV4ES6C1SAZPTnK7xBvZhBqdDiKgFXREhAbrW4LNwbmw4NEGNWsuT/hIgeL
	 rfHmA3JaARbYeHmzLxs/n+1yKOoPr3oEHq54KGTjmtOqqJbhlqNOePd3gebwtQy0hF/JG
	 7mzq3jzyMWLGBdJlfh6B3GFOdqhEv8yUQFVOb/escpUEjJzJ1ssjsCbfbKY6i2jHnAyL5
	 Or2KF17iqSIR555ueCrpdTUoZU8/47lLrPPYDbDV6T1ELBI358HL0K3O7SwPm0i328w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z0V3FkCJxPRSHPkZYpgQT5ZB708YQWq++PlmiCu4sEA=;
	b=qi+44a1WkZw6+iTmWptBeCWIVItSKcl+rUwYb8bO1S1XB1OWQusLqVv/inWL8Ijw9XWQ
	 Ipxh3OGpjAjo/A4vWDxJ9Xju1nOxZ7N9BD6K0aBrtbytuhKpgJEePwxepd77pkk13OWGH
	 rQNio4yTzPfKhnFv6x3EqzQ818To1beQ4yVngAYA67foktb7XGLg8LJcgscDnQnVwDcOt
	 wVh8LwPAVDKwiIystC8F7WsZoWJ8yqXxPBb6Iblr7arZFnRXXfF5326HLYYwYXHLIEqFx
	 46Jo2JXW+VKzsq2lls9/lMfH6G90f8koHpT2aWzTrPJ5kQF6Fv1Ke4OtL9BAHetlpVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p03pCfIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AFF606A322;
	Fri,  4 Dec 2026 11:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p03pCfIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6C41F000CE;
	Fri,  4 Dec 2026 11:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382372;
	bh=z0V3FkCJxPRSHPkZYpgQT5ZB708YQWq++PlmiCu4sEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p03pCfIG0YHnpAowHtsALC1kaPkO6IBC3C2SreFWHAggNBQXDKo2e9hzTWeKLOoel
	 TVvAH58RIiQT2FC8Euu9IRyEfRTEq0ds/zqRHrpnWud3oPL7h+zyMVy8UKexwUVcR0
	 FBws5PlB7eeffHW4oak6ZuEDRVOW/hi4leC/5tVY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xue Haolin <xuehaolin@uniontech.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 425/703] fbdev: sstfb: Error out if pixclock equals zero
Date: Fri,  4 Dec 2026 19:05:24 +0900
Message-ID: <20261204100639.128583779@linuxfoundation.org>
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


