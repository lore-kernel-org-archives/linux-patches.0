Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387824;
	b=KkALZ8q9YNDieO8QYMog+5cN8Wdwco/0Zjz7rbBHE6mHAgovcwycj8Mg9HC2aYc7jCnB
	 uRR/B4fmBfbAImzWNqjfrhPM3C7wFh5GnQ59XbSOFsP5ii7AdP2chjc/VXhb/oyVgFP3X
	 dIn2TGlCWD1EQILQwFtJ3tn2Ng4u0gko7mD2h4lpirjsSvUNRToIVnPnn15iTrppUxewo
	 wf/INRkWbjkG+H/EsIrHhh3qdJtVkpRmyj4g/h5Ivt7Fg0W6FFsAUxY9OSqRQ4ABs5cCS
	 1I8swfwl/9FlmfoknG8ZiFU+WVLcHEQSYLas/rHXlBdtkhdldq6VRNm6FuRdaCUUOHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4bmVWyAlJYoixPKOoBwGoBePH2u7pcFe5UkE3bw31hg=;
	b=c9LuYAU0UG8Mlz4k8iZAinmSzvKlcbaD5Ky1E2be+HiBXZNmQ4ZlkHFH64siZuf1FNZO
	 bSaivvNHnlncUqEa5SZNf0JHKXHyjmYidAXlI9vkskBy7yx78dekndAunk3qE3LdtkmaN
	 Dh4hEH1LwoHKTyZMbNC4M+R+ZWmkqnDqE0bMu62uVqY0BJ/uxjKoz4llBkiXkcBx8uwNn
	 RvB/1W1E7EEOx5uVm7PJ5B1HimOm41vzcfF36FPdVrthqMh+wAZSab25BjQ507iV1TKD7
	 Nkve5CMeedQsi1jNuHovUeA3dJy8LAZoJW8PB36SdWcsyhLOMNPj70hXHS0OEFeGruQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v9YcA9+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C4D606A32C;
	Fri,  4 Dec 2026 12:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v9YcA9+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622151F000C2;
	Fri,  4 Dec 2026 12:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387823;
	bh=4bmVWyAlJYoixPKOoBwGoBePH2u7pcFe5UkE3bw31hg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v9YcA9+rnC0mQ7MduJVmCkxKOtOH4hA5H9p5xOTnRiNiWW0V2gCVp8HAEXWST+IO2
	 Aiy25hTqkSPwFihFH7gxwJwXGjjiXGyhkuXHcuWYmX56xtZXjz50w+2hhaFYdkHJJ5
	 RLQ8mvNWqGwj+EGshHVzGmYD1ySAq71lslWRtm5U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0373/1059] mailbox: arm_mhu_db: Remove redundant mbox_controller_unregister() on probe failure
Date: Fri,  4 Dec 2026 18:58:24 +0900
Message-ID: <20261204100653.947910863@linuxfoundation.org>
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

From: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>

[ Upstream commit 8228ed61b6cbd6e79531c9ebfcad233c35eae562 ]

mhu_db_probe() registers the mailbox controller via
devm_mbox_controller_register(), which automatically calls
mbox_controller_unregister() through devres when the device is removed
or probe fails. If devm_request_threaded_irq() subsequently fails in
the channel setup loop, the error path also manually calls
mbox_controller_unregister(), resulting in a double call that corrupts
the global mailbox controller list and causes a kernel panic.

Remove the redundant manual call and rely on devres for cleanup.

Fixes: 7002ca237b21 ("mailbox: arm_mhu: Add ARM MHU doorbell driver")
Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
[ sashal: Dropped the manual mbox_controller_unregister() call but kept the braces and dev_err() in the error block, since the dev_err() cleanup it depends on isn't present here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mailbox/arm_mhu_db.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mailbox/arm_mhu_db.c b/drivers/mailbox/arm_mhu_db.c
index 27a510d469082..b6eeef867cbfc 100644
--- a/drivers/mailbox/arm_mhu_db.c
+++ b/drivers/mailbox/arm_mhu_db.c
@@ -319,7 +319,6 @@ static int mhu_db_probe(struct amba_device *adev, const struct amba_id *id)
 						IRQF_ONESHOT, "mhu_db_link", mhu);
 		if (err) {
 			dev_err(dev, "Can't claim IRQ %d\n", irq);
-			mbox_controller_unregister(&mhu->mbox);
 			return err;
 		}
 	}
-- 
2.53.0



