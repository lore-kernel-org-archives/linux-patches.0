Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380114;
	b=Ic9zNVfnMTX4XnxEsnKymvu45Un7BCrkyo+WdRfr20LQrKS6gOKQaH8sj/mg7d0sBtm/
	 acA7Gd8XVIC2TGY0lUjP6AO6GO2rwVTjpupEj2AnGPQSknUehlI4/UtOmVqI1S1WU/Y3U
	 xqOFNZZY6pDzf8A/ov5d6sfNUjZ92eLXDIy4TQ3ST4GezteYwQ6E4mo6z6Avyb/3ZN1Hb
	 +a72qGYVh2dbAEZQeztT6J+HROknNamjq07SAhnJqNMjfM4l7xa8wCYCKXb5hq9n7iq5E
	 Mqbbnon6z04DdgDmwC4PYncyy1t/dmqrSh9KYKMOC2qiAOaTCDrjso7PHKxWO6lO/tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HHC44ErCYhde44whwqDNRzFw4BO189ra7mUwbhHcANY=;
	b=2bgCAOtDJ9JgpDCe40gukNMdDX0rDVoFppAiQ3fg6HPvPXOOuMucSdLiPlheTP2M0CL0
	 g/DzGmt8XQRFOY4HtFky6svtWn+MyCX1NzdZqLXYpPuq4NUHo2oaTdxM4q8ruGFypi5sm
	 Fq+pHm2ToAshvONjaQN4R5RLmiSBRICjtEuV/vcc/OLuDZyBMrfQr66BUY9NE195t5XVV
	 xZfzXTHPJbt1H3By6miOkUsyCHMqs2HrD/u2ihjgDL0uT4StVho3QFOuJroAzU+zQ0Lr5
	 vZQYBwrSxSzZajQgil8N21J/FQsgq8AlEm6oEXY0+zIgztTYxuD7+xVuzt2wuBxg87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+K6oocj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6EC606A322;
	Fri,  4 Dec 2026 10:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+K6oocj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9696F1F000C2;
	Fri,  4 Dec 2026 10:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380114;
	bh=HHC44ErCYhde44whwqDNRzFw4BO189ra7mUwbhHcANY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+K6oocjizpV6We7A4ICRWm8bU/ezTBSiRzMc4dfNGBpaBmfjSiVTqDNJ2rdQ5npW
	 wpNt81oDBV0msmWhASB7iFUupNSV+UHuJgCsYYrpHQvRqrq2Ua3IO7o2BYTtctVm87
	 ZFuh5JSdzBQeVkaXJIZjUVDWtTTPV+SSE6vzhOZc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 130/742] HID: magicmouse: disable the multitouch work on removal
Date: Fri,  4 Dec 2026 18:59:54 +0900
Message-ID: <20261204100638.584168038@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit 348597b22005a8f20d267cdcc503a41dcc658acf ]

During USB runtime reset-resume, usbhid can call magicmouse_reset_resume()
without serialization against HID driver unbind. The USB interface
remains bound to usbhid, so this callback can queue msc->work after
magicmouse_remove() cancels it. The delayed work can then run after
devres frees msc.

Use disable_delayed_work_sync() to drain the work and reject later
queueing. Probe initializes fresh work on rebind.

Found by a static analysis tool under development.

Fixes: 4253fe22b137 ("HID: magicmouse: re-enable multitouch after reset-resume")
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-magicmouse.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-magicmouse.c b/drivers/hid/hid-magicmouse.c
index e6d4d49305268..0448cb2d07115 100644
--- a/drivers/hid/hid-magicmouse.c
+++ b/drivers/hid/hid-magicmouse.c
@@ -1032,7 +1032,7 @@ static void magicmouse_remove(struct hid_device *hdev)
 	struct magicmouse_sc *msc = hid_get_drvdata(hdev);
 
 	if (msc) {
-		cancel_delayed_work_sync(&msc->work);
+		disable_delayed_work_sync(&msc->work);
 		if (is_usb_magicmouse2(hdev->vendor, hdev->product) ||
 		    is_usb_magictrackpad2(hdev->vendor, hdev->product))
 			timer_delete_sync(&msc->battery_timer);
-- 
2.53.0



