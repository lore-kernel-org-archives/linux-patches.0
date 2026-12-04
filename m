Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389379;
	b=uTzO4Cf1t/Fecq5WPU8QclY+/Jp6fWvJL0SZOGziTR/wslkdx2GSCdb6Frq5yL3AnC9L
	 PkYBqW9BxPXklUuPfGkOlgfL5gHEvvK00STRWzym+TEOEf7gFylhqjGkwJ1bz2Fk/6rtx
	 vqiGoaZ/pRVuZ3VfKNV1Ji1+2QT06GaXq7sas+2L7kLcwNxAn1U0f11tF2LaXZwv/bFH4
	 62DcAJfc9MiBFe82gin8vyBkVd58cUwUffmdOofy60t5w9swVMac0iZZuSMTsxYZXvVYz
	 L9PAlNJDd7tC+T7pGCyZj22s6CPmRWFzbdo93r4NfypoL//Keig5oG/Y7raBxjg1+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GV9SFtycNr6geJlspmN/3nw418njbGVUUJSWaULcoHw=;
	b=0QvuSlBVCGVdo5sD1o/jozQha5aRmcVJh/GKo8HhWeUa37TrbYtbi5mMZNC6xcqX+VL9
	 IDueS65Db+fV+mFtUy7Z+ByzV9cHA1DCSaP1jF0ZPB8Kg8DJ8hlhU8/gZJaJscygj3waC
	 QlfsvsopPDNH7XVVPeEsy7L1kjKK2/oF1pw7KZOdknhwLWGahULBm3djaA/YZLZ4GOHEy
	 BBLawITE6axygMkU79CsxUiARZs/yRq4otQRW+lHym+IEeHqQwboki+/SBuX0z9WBR2Ue
	 6UyTs3c0QjINl1vtWGtMkbLg6KSMKHbBNEWBRdOwAkYyqy+tOFkGcblZL6p67V3M/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LFucAIBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA00606A322;
	Fri,  4 Dec 2026 13:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LFucAIBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968D41F00931;
	Fri,  4 Dec 2026 13:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389379;
	bh=GV9SFtycNr6geJlspmN/3nw418njbGVUUJSWaULcoHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LFucAIBKNIYXNC/gsk35vUpgdwABxst/09JJjoq5ddvoGiRCjOp5fZKmmgCzEnzgU
	 iMccpr2LJ357x3Ayle8kkIpqFUME+7yAJoLII5OyihextF3kcu4JYKrjXfxSeFd1xn
	 sZ6e/6v/Si7NjKsdD49h8Nmo3ci7pY1yFgJhZKds=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xue Haolin <xuehaolin@uniontech.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 0933/1059] fbdev: sstfb: Error out if pixclock equals zero
Date: Fri,  4 Dec 2026 19:07:44 +0900
Message-ID: <20261204100708.191091058@linuxfoundation.org>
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


