Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383366;
	b=cacZNhfittCPXYJTRS9+zgq76tkV7ySc6FkwkA8QEohbs/IWESvhUbUI2jKxgMxSZFXY
	 apZ/tlZiWWed3f1B3Ng7rmtkvouaI4rkYeNvu0QWTJIdU0v/7lwlP4gjASQOi3ccZM1H3
	 fJJuTUVVQs8aaSKYpqqF9Kd/t3B9qR3iicIM3PsfgLdxlwM5qgquxGY/NSC74VUBFAp9K
	 7ketyoIMf3pUw+B4DqObnohr98Rabq5edPqtSLFFFUXVY2R97puqqJuzUcSxZ/tpfWhbO
	 WanAmVLbOCd3v0sIi4eARk1OzaeTzI9nvBr4DZSaIKqlidCpCLF6Qm74gehLmE1txgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1fg/6QxpXi9YPl+q3HdSU4MS5TyZ92Xr5/qKzrb1E74=;
	b=lD3THHKmXCAmo3xm6g/zUQ+n7PSHiIxSL3xHFnPtJ+3uh0bIK7K57bjTzdBOa0b3/8QY
	 FhiSJOGLx1adqBVC31AfhBoZDJYDC662jZQO2R81DVYP6KfSEKPnmNJuMDcqi3X0U865r
	 D1Wzw9YKDUnFi1s2CEbRjGWO6M9k7TvTWb40uZkAfJzIqcVq9qU6wo3EvY9gfS8S3Cfhx
	 iEd/L+0+J5zP1tG2nw5XgCtkZ6ylo7eW3mSZ/tZpp/8xNb1OvUngp4BGd8/vtLDO8hOXO
	 k/N0X33eDIiyxl53+TLqPtid4UtU/wKFq6E7dzgFlyGc9duP1e+n06gV26pzg4HyN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sA+D9CHL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68062606A322;
	Fri,  4 Dec 2026 11:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sA+D9CHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2BC41F000C2;
	Fri,  4 Dec 2026 11:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383366;
	bh=1fg/6QxpXi9YPl+q3HdSU4MS5TyZ92Xr5/qKzrb1E74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sA+D9CHLEhqMpaEnIfvQpi3Jd29MTkBKYoUgjExGFSQi60B4lX7ksEOqCDJgLw7El
	 3Wm8NSeU2dhLJs5BETljqPonDAbIWZfhQ4oWQi/9HyrQSwcaCdo54BOXJ+UYVcV7Dw
	 LpgyJG7aQVhejYTLvKrlTabq4vxd5IQlTRiEPkgE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 196/555] HID: magicmouse: disable the multitouch work on removal
Date: Fri,  4 Dec 2026 19:03:59 +0900
Message-ID: <20261204100615.662207152@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index ca711d690b6bc..3329f4589f85c 100644
--- a/drivers/hid/hid-magicmouse.c
+++ b/drivers/hid/hid-magicmouse.c
@@ -1002,7 +1002,7 @@ static void magicmouse_remove(struct hid_device *hdev)
 	struct magicmouse_sc *msc = hid_get_drvdata(hdev);
 
 	if (msc) {
-		cancel_delayed_work_sync(&msc->work);
+		disable_delayed_work_sync(&msc->work);
 		if (is_usb_magicmouse2(hdev->vendor, hdev->product) ||
 		    is_usb_magictrackpad2(hdev->vendor, hdev->product))
 			del_timer_sync(&msc->battery_timer);
-- 
2.53.0



